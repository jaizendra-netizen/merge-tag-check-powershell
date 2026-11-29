# MergeTagCheck

PowerShell module. Give it a text template with {{ merge_tags }} and the CSV you plan to merge it with, and it tells you which tags have no matching column, how many rows leave each tag blank, and how many rows are ready to send. Tags with a fallback syntax such as {{ name | there }} are not supported: that text is not recognised as a tag. It reads two files you give it and never sends anything.

Part of the [OneGTMLab](https://www.onegtmlab.dev) free GTM tools. Background on the idea: [hyper-personalization](https://www.onegtmlab.dev/glossary/hyper-personalization).

## Install

```
Install-Module MergeTagCheck
```

## Use

The template writes tags as {{ field_name }}: optional spaces inside the braces, then letters, digits and underscore. Tags are listed once each, in order of first use, and compared to the CSV header case-insensitively. A cell is blank when it is empty or only whitespace. A row is ready when every tag has a non-blank value, and a row is never ready if a tag has no column. The function also returns an object with Tags, UnknownTags, RowsTotal, RowsReady and Report.

```
$ pwsh -NoProfile -Command "Import-Module ./MergeTagCheck; (Test-MergeTag -TemplatePath template.txt -CsvPath sample.csv).Report"
Tags in template: 3
Tag         Column  Blank rows
first_name  yes     1
company     yes     1
role        yes     1
Unknown tags (no such column): none
Rows total: 5
Rows ready: 2
```

## Test

```
pwsh -NoProfile -File tests/Test-MergeTagCheck.ps1
```

Offline, no network calls, no dependencies beyond the language runtime. MIT licensed.
