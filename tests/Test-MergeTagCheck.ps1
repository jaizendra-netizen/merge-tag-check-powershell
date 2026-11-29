$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..' 'MergeTagCheck' 'MergeTagCheck.psd1') -Force
$script:fail = 0
function Check([string]$name, [bool]$ok) { if ($ok) { "ok   $name" } else { "FAIL $name"; $script:fail++ } }
function Throws([scriptblock]$b) { try { & $b | Out-Null; $false } catch { $true } }
$tpl = Join-Path $PSScriptRoot '..' 'template.txt'
$csv = Join-Path $PSScriptRoot '..' 'sample.csv'

$r = Test-MergeTag -TemplatePath $tpl -CsvPath $csv
Check 'three distinct tags in order of first use' (($r.Tags.Tag -join ',') -eq 'first_name,company,role')
Check 'all three columns found (case-insensitive headers)' (@($r.Tags | Where-Object ColumnFound).Count -eq 3)
# first_name blank: Cy (1); company blank: Dee, whitespace only (1); role blank: Ben (1)
Check 'first_name has 1 blank row' (($r.Tags | Where-Object Tag -eq 'first_name').BlankRows -eq 1)
Check 'company has 1 blank row (whitespace counts)' (($r.Tags | Where-Object Tag -eq 'company').BlankRows -eq 1)
Check 'role has 1 blank row' (($r.Tags | Where-Object Tag -eq 'role').BlankRows -eq 1)
Check 'no unknown tags' ($r.UnknownTags.Count -eq 0)
# 5 rows, rows 2 3 4 each miss one value, so 2 are ready
Check '5 rows, 2 ready' ($r.RowsTotal -eq 5 -and $r.RowsReady -eq 2)
Check 'report mentions rows ready' ($r.Report -match 'Rows ready: 2')

$tmp = [System.IO.Path]::GetTempPath()
$t2 = Join-Path $tmp 'mtc_t.txt'
$c2 = Join-Path $tmp 'mtc_c.csv'
"Hello {{first_name}} from {{ city }}, {{FIRST_NAME}} again" | Set-Content $t2
"first_name,company`nAna,Org A`nBen,Org B" | Set-Content $c2
$u = Test-MergeTag -TemplatePath $t2 -CsvPath $c2
Check 'tag repeated in another case counts once' ($u.Tags.Count -eq 2)
Check 'city is unknown' (($u.UnknownTags -join ',') -eq 'city')
Check 'unknown tag: no blank count' ($null -eq ($u.Tags | Where-Object Tag -eq 'city').BlankRows)
Check 'unknown tag means no row is ready' ($u.RowsReady -eq 0 -and $u.RowsTotal -eq 2)

"Hi {{ name | there }}, plain {name} and {{ bad-tag }}" | Set-Content $t2
Check 'fallback syntax is not recognised as a tag' (Throws { Test-MergeTag -TemplatePath $t2 -CsvPath $c2 })
"" | Set-Content $t2
Check 'empty template rejected' (Throws { Test-MergeTag -TemplatePath $t2 -CsvPath $c2 })
"Hi {{first_name}}" | Set-Content $t2
"first_name,company" | Set-Content $c2
Check 'CSV with header only rejected' (Throws { Test-MergeTag -TemplatePath $t2 -CsvPath $c2 })
"" | Set-Content $c2
Check 'empty CSV rejected' (Throws { Test-MergeTag -TemplatePath $t2 -CsvPath $c2 })
Check 'missing template rejected' (Throws { Test-MergeTag -TemplatePath (Join-Path $tmp 'mtc_nope.txt') -CsvPath $csv })
Check 'missing CSV rejected' (Throws { Test-MergeTag -TemplatePath $tpl -CsvPath (Join-Path $tmp 'mtc_nope.csv') })
Remove-Item $t2, $c2
if ($script:fail) { exit 1 }
