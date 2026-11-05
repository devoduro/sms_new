<?php

namespace App\Services;

use App\Models\ContactGroup;
use App\Support\Phone;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Throwable;

/**
 * Pulls phone numbers out of the old school portal's database (the "school" connection) so they
 * can be imported as contacts. The school database is only ever read.
 */
class SchoolImporter
{
    public const SOURCES = [
        'parents' => ['label' => 'Parents / guardians', 'hint' => "Guardian phone of each active pupil (falls back to the pupil's own phone)"],
        'pupils' => ['label' => 'Pupils', 'hint' => "Each pupil's own phone number"],
        'teachers' => ['label' => 'Teachers', 'hint' => 'Teachers with a phone number'],
        'staff' => ['label' => 'Staff accounts', 'hint' => 'Portal staff users with a phone number'],
    ];

    public function useDatabase(?string $database): void
    {
        if ($database) {
            config(['database.connections.school.database' => $database]);
            DB::purge('school');
        }
    }

    /** @return string|null error message when the school database can't be used */
    public function check(): ?string
    {
        try {
            $db = DB::connection('school');
            $db->getPdo();
            foreach (['students', 'teachers', 'users', 'class_groups'] as $table) {
                if (!$db->getSchemaBuilder()->hasTable($table)) {
                    return "That database has no '{$table}' table, so it doesn't look like the school portal.";
                }
            }

            return null;
        } catch (Throwable $e) {
            return 'Cannot open the school database: ' . Str::limit($e->getMessage(), 160);
        }
    }

    /** @return string[] databases on this server that contain a students table */
    public function candidateDatabases(): array
    {
        try {
            return collect(DB::connection('school')->select(
                "SELECT table_schema AS db FROM information_schema.tables WHERE table_name = 'students'
                 AND table_schema NOT IN ('mysql','sys','performance_schema','information_schema') ORDER BY table_schema"
            ))->pluck('db')->all();
        } catch (Throwable) {
            return [];
        }
    }

    /**
     * Preview counts per source: rows available, and how many have a usable phone number.
     *
     * @return array<string, array{rows: int, with_phone: int}>
     */
    public function preview(array $sources): array
    {
        $out = [];
        foreach ($sources as $source) {
            $records = collect($this->records($source, false));
            $out[$source] = ['rows' => $this->rowCount($source), 'with_phone' => $records->filter(fn ($r) => Phone::normalize($r['phone']))->count()];
        }

        return $out;
    }

    private function rowCount(string $source): int
    {
        $db = DB::connection('school');

        return match ($source) {
            'parents', 'pupils' => $db->table('students')->where('status', 'active')->count(),
            'teachers' => $db->table('teachers')->count(),
            'staff' => $db->table('users')->whereNotIn('role', ['student'])->count(),
            default => 0,
        };
    }

    /**
     * @return \Generator<array{phone: ?string, name: ?string, custom1: ?string, custom2: ?string, group: string}>
     */
    public function records(string $source, bool $splitByClass): \Generator
    {
        $db = DB::connection('school');

        if ($source === 'parents' || $source === 'pupils') {
            $rows = $db->table('students')
                ->leftJoin('class_groups', 'class_groups.id', '=', 'students.class_group_id')
                ->where('students.status', 'active')
                ->orderBy('students.full_name')
                ->get(['students.full_name', 'students.phone', 'students.emergency_contact_name', 'students.emergency_contact_phone', 'class_groups.name as class_name']);

            $base = $source === 'parents' ? 'Parents' : 'Pupils';
            foreach ($rows as $s) {
                $group = $splitByClass && $s->class_name ? "{$base} - {$s->class_name}" : $base;

                if ($source === 'pupils') {
                    yield ['phone' => $s->phone, 'name' => $s->full_name, 'custom1' => $s->class_name, 'custom2' => null, 'group' => $group];
                    continue;
                }

                $raw = trim((string) $s->emergency_contact_phone) !== '' ? $s->emergency_contact_phone : $s->phone;
                $numbers = preg_split('/[\/,;&]|\bor\b/i', (string) $raw) ?: [];
                if (!$numbers) {
                    yield ['phone' => null, 'name' => $s->emergency_contact_name, 'custom1' => $s->full_name, 'custom2' => $s->class_name, 'group' => $group];
                }
                foreach ($numbers as $number) {
                    yield [
                        'phone' => $number,
                        'name' => $s->emergency_contact_name ?: 'Parent of ' . $s->full_name,
                        'custom1' => $s->full_name,
                        'custom2' => $s->class_name,
                        'group' => $group,
                    ];
                }
            }

            return;
        }

        if ($source === 'teachers') {
            foreach ($db->table('teachers')->orderBy('name')->get(['name', 'phone', 'email', 'staff_id']) as $t) {
                yield ['phone' => $t->phone, 'name' => $t->name, 'email' => $t->email, 'custom1' => $t->staff_id, 'custom2' => null, 'group' => 'Teachers'];
            }

            return;
        }

        if ($source === 'staff') {
            foreach ($db->table('users')->whereNotIn('role', ['student'])->orderBy('name')->get(['name', 'phone', 'email']) as $u) {
                yield ['phone' => $u->phone, 'name' => $u->name, 'email' => $u->email, 'custom1' => null, 'custom2' => null, 'group' => 'Staff'];
            }
        }
    }

    /**
     * Import the chosen sources into contacts + groups.
     *
     * @return array{created: int, updated: int, invalid: int, total: int, groups: string[]}
     */
    public function import(array $sources, bool $splitByClass, ContactImporter $importer): array
    {
        $groupIds = [];
        $records = (function () use ($sources, $splitByClass, &$groupIds) {
            foreach ($sources as $source) {
                foreach ($this->records($source, $splitByClass) as $rec) {
                    $groupIds[$rec['group']] ??= ContactGroup::firstOrCreate(['name' => $rec['group']], ['description' => 'Imported from school data'])->id;
                    yield $rec + ['groups' => [$groupIds[$rec['group']]]];
                }
            }
        })();

        $stats = $importer->import($records, [], 'school');
        $stats['groups'] = array_keys($groupIds);

        return $stats;
    }
}
