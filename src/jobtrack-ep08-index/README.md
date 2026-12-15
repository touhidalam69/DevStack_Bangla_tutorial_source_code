<!-- Written by tutorial-factory (npm run render) from the video's demo/ and script.json; changes made here are overwritten. -->

# SQL Server Index and Execution Plan: Fix a Slow Query | Full Stack Ep 8 (Bangla)

[![Watch on YouTube](https://img.shields.io/badge/Watch%20on%20YouTube-FF0000?logo=youtube&logoColor=white)](https://youtu.be/55OsvSXACIs) [![Download source.zip](https://img.shields.io/badge/Download%20source.zip-2EA44F?logo=github&logoColor=white)](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/raw/main/src/jobtrack-ep08-index/source.zip) ![.NET 10](https://img.shields.io/badge/.NET-10-512BD4?logo=dotnet&logoColor=white) ![EF Core 10](https://img.shields.io/badge/EF%20Core-10-512BD4?logo=dotnet&logoColor=white) ![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927) ![Angular 22](https://img.shields.io/badge/Angular-22-DD0031?logo=angular&logoColor=white)

> Source code for **SQL Server Index Bangla: Slow Query Fast, Execution Plan সহ | Ep 8** on [DevStack Bangla](https://www.youtube.com/@devstackbangla), narrated in Bangla with English subtitles.

[← Ep 7: ASP.NET Core Identity + Angular Login: JWT or Cookie?](../jobtrack-ep07-login) · [All videos](../../README.md#videos)

SQL Server indexes on real data, in Bangla: find a slow query in a table of a million rows, read its execution plan, and make it fast with an index. From 12,350 pages to 22.

## JobTrack, Episode 8: SQL Server index and execution plan

DevStack Bangla's full-stack series: ASP.NET Core Web API (.NET 10) + Angular 22.
Episode 8 puts a million test rows into the Jobs table, finds the slow query in EF Core's log, reads its actual
execution plan, and makes the jobs page fast with two indexes made by EF Core migrations:

- `IX_Jobs_AppliedOn`, for the page sorted by date. It only helped after the query's tie-breaker (`Id`) sorted in
  the same direction as the date (`ThenByDescending` when `desc`).
- `IX_Jobs_Status_AppliedOn`, for the status filter and its COUNT: the column compared with `=` goes first.

Measured on the video's PC (SQL Server 2025 LocalDB, warm cache), page 1 of the jobs list:

| | logical reads | request |
| --- | --- | --- |
| no index | 12,350 | 1.26–1.36 s |
| index on AppliedOn only | 12,350 | 1.27–1.35 s |
| + tie-breaker in the same direction | 22 | 0.09–0.13 s |
| status=Offer, + (Status, AppliedOn) | COUNT 171, page 22 | 0.01–0.02 s |

Needs the .NET 10 SDK, SQL Server LocalDB 2022 or newer (the test-data script uses `GENERATE_SERIES`; installed with
Visual Studio, or with SQL Server Express), `sqlcmd`, and Node.js 24 LTS for the Angular app.

### Create the database and run the API

```
dotnet tool restore
cd JobTrack.Api
dotnet user-secrets set "Seed:AdminPassword" "<a password of your own>"
dotnet ef database update
dotnet run
```

The API listens on `http://localhost:5032`. In Development it logs every SQL command with its time
(`Microsoft.EntityFrameworkCore.Database.Command` at `Information` in `appsettings.Development.json`). Keep that for
development only.

LocalDB is Windows only. On another machine, point `ConnectionStrings:JobTrack` in
`JobTrack.Api/appsettings.json` at your own SQL Server (2022 or newer).

### A million test rows

Run these from this folder (Git Bash on Windows, or any bash), with the API's database already created:

```
db='(localdb)\MSSQLLocalDB'
sqlcmd -S "$db" -d JobTrack -i sql/add-test-jobs.sql -W     # adds 1,000,000 jobs
sqlcmd -S "$db" -d JobTrack -i sql/list-page.sql -W         # the page query, with STATISTICS IO and TIME
sqlcmd -S "$db" -d JobTrack -i sql/list-plan.sql -W         # its actual plan (STATISTICS PROFILE)
sqlcmd -S "$db" -d JobTrack -i sql/offer-page.sql -W        # the status filter: COUNT and the page
sqlcmd -S "$db" -d JobTrack -i sql/index-sizes.sql -W       # MB per index
sqlcmd -S "$db" -d JobTrack -i sql/write-cost.sql -W        # inserts 200,000 rows, times it, rolls back
```

The test rows are `Company 1` to `Company 1000000`. To remove them later:
`DELETE FROM Jobs WHERE Company LIKE 'Company %'`.

Time the API (log in first, as in Episode 7, so `cookies.txt` has the cookie):

```
api=localhost:5032/api
curl -c cookies.txt "$api/auth/login?useCookies=true" \
  --json '{"email": "user@jobtrack.test", "password": "Jobs-2026"}'
./time-page.sh "$api/jobs?sort=appliedOn&desc=true"
./time-page.sh "$api/jobs?status=Offer&sort=appliedOn&desc=true"
```

To see the "before" numbers, go back to Episode 7's schema with `dotnet ef database update AddIdentity` (it drops
the two indexes) and change the tie-breaker back to `.ThenBy(j => j.Id)`.

### Run the Angular app

Unchanged since Episode 7:

```
cd jobtrack-web
npm install
npx ng serve
```

Open http://localhost:4200.

### What changed in this episode

| File | Change |
| --- | --- |
| `JobTrack.Api/Data/JobApplication.cs` | `[Index(nameof(AppliedOn))]` and `[Index(nameof(Status), nameof(AppliedOn))]` |
| `JobTrack.Api/Migrations/*_AddAppliedOnIndex.cs`, `*_AddStatusIndex.cs` | `CREATE INDEX` for both |
| `JobTrack.Api/Program.cs` | the jobs list's tie-breaker follows the sort: `ThenByDescending(j => j.Id)` when `desc` |
| `JobTrack.Api/appsettings.Development.json` | EF Core's SQL log |
| `JobTrack.Api/JobTrack.Api.csproj`, `dotnet-tools.json` | EF Core, Identity and OpenApi 10.0.16; the Pkcs pin from Episode 6 is no longer needed |
| `sql/*.sql`, `time-page.sh` | the test data, the measurements and the timing script |

Your turn: `GET /api/jobs/exists?company=` (Episode 5's duplicate check) still scans the table, 12,350 logical
reads for a company that is not there. A unique index on `Company` makes it a seek, and makes the database itself
refuse a duplicate.

`controller-version/` is from Episode 3: the same API written as a controller, for comparison. It is not part of
the build.

## Project structure

Browse the files above, or download them all as [source.zip](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/raw/main/src/jobtrack-ep08-index/source.zip) (71 files).

```
jobtrack-ep08-index/
├── controller-version/
│   ├── JobsController.cs
│   └── Program.cs
├── jobtrack-web/
│   ├── .vscode/ (3 files)
│   ├── public/ (1 file)
│   ├── src/ (23 files)
│   ├── .editorconfig
│   ├── .gitignore
│   ├── .prettierrc
│   ├── angular.json
│   ├── package-lock.json
│   ├── package.json
│   ├── proxy.conf.json
│   ├── README.md
│   ├── tsconfig.app.json
│   ├── tsconfig.json
│   └── tsconfig.spec.json
├── JobTrack.Api/
│   ├── Data/ (4 files)
│   ├── Migrations/ (11 files)
│   ├── Properties/ (1 file)
│   ├── appsettings.Development.json
│   ├── appsettings.json
│   ├── JobTrack.Api.csproj
│   ├── JobTrack.Api.http
│   └── Program.cs
├── sql/
│   ├── add-test-jobs.sql
│   ├── index-sizes.sql
│   ├── list-page.sql
│   ├── list-plan.sql
│   ├── offer-page.sql
│   └── write-cost.sql
├── dotnet-tools.json
├── JobTrack.slnx
├── README.md
└── time-page.sh
```

## Questions

Ask in the comments of [the video](https://youtu.be/55OsvSXACIs), in Bangla or English, or [open an issue](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/issues/new/choose).

More in the playlists on [DevStack Bangla](https://www.youtube.com/@devstackbangla): ASP.NET Core Web API + Angular Full Stack Project | Bangla; SQL Server & PostgreSQL Tutorial | Bangla.
