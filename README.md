# Canadian Labour Market Analytics

**Industry Growth and Provincial Employment Trends, 2019–2025**

BSMM.8730 — Data Acquisition and Management  
University of Windsor | Fall 2026 | Group 3

## Team Members

- Nguyen Van Sa
- Raviranjan Rajput
- Mujeeb Ahmed Sayed

## Project Overview

This project examines employment growth, decline, and recovery
across Canada's ten provinces and major industries between
January 2019 and December 2025.

The central research question is:

> Which industries are growing in which Canadian provinces,
> and where has employment strengthened or recovered over time?

The completed project combines public employment data, JSON metadata,
and scraped labour-market commentary. Python prepares and validates the
datasets. The prepared employment and dimension CSVs are loaded into
MySQL and independently imported into Power BI; the delivered report does
not use a live MySQL connection. The seven-page report is available as a
native PBIX and through the team's Power BI Service deployment.

The report is intended for students, job seekers, career advisors,
employers, researchers, educational institutions, and other readers
interested in Canadian labour-market trends.

Employment growth will not be interpreted as a direct measure
of current job vacancies or an individual's employment prospects.

## Project Scope

- Study period: January 2019 to December 2025.
- Geography: Ten Canadian provinces.
- Frequency: Monthly.
- Industry coverage: Selected classifications available in the source.
- Numerical series: Seasonally adjusted employment estimates.
- Employment unit: Thousands of persons.
- Recovery baseline: February 2020.

Territories, city-level analysis, individual job advertisements,
salary analysis, and employment forecasting are outside the scope.

## Data Sources

| Format | Source | Purpose |
|---|---|---|
| CSV — structured | Statistics Canada Table 14-10-0355-01 | Monthly employment estimates by province and industry |
| JSON — semi-structured | Statistics Canada Web Data Service, product 14100355 | Geography and industry metadata |
| Text — unstructured | Selected Labour Force Survey releases from The Daily | Narrative context for employment trends |

The full CSV is filtered to the study period, ten provinces, employment
estimates, and seasonally adjusted series. All 21 source industry labels
are retained in the fact table; the analytical view selects 17
non-overlapping industries.

Article publication dates are stored separately from their reference
months. Source URLs, retrieval dates, and preparation steps are retained
with the raw sources and prepared outputs.

## Start here — for graders

| To do this | Open |
|---|---|
| Run the native Power BI report | [Download the updated seven-page PBIX](powerbi/Group3_PowerBI_Updated.pbix), updated November 29, 2026, and open it in Power BI Desktop on Windows. [Report pages and opening instructions](powerbi/README.md). The team confirms the submitted PBIX works and instructor access to Power BI Service is available; [delivery tracker](https://github.com/Ethannguye/BSMM8730-canadian-labour-market-analytics/issues/3). |
| Read D.4.3 — Project Full Application | [Final application PDF](docs/D4_3_Project_Full_Application_Group3.pdf) |
| Read D.4.4 — Deployment Document | [Deployment PDF](docs/D4_4_Deployment_Document_Group3.pdf) |
| Read D.4.5 — User Guide | [User guide PDF](docs/D4_5_User_Guide_Group3.pdf) |
| Read D.5 — Final Report | [Final report PDF](docs/D5_Final_Report_Group3.pdf) |
| Review project management and responsibilities | [D.4.3 task tracker on GitHub Issues](https://github.com/Ethannguye/BSMM8730-canadian-labour-market-analytics/issues/3) |
| Connect to MySQL or recreate the database | [Connection, load order and validation instructions](docs/D4_3_database_access.md) |
| Inspect source code and datasets | [Python](scripts/) · [SQL schema and checks](sql/) · [raw sources and provenance](data/raw/README.md) · [full prepared CSVs](data/prepared/full/) |
| View final dashboard screenshots | [All seven completed dashboard pages](evidence/powerbi_final/README.md) |
| Check application evidence | [Power BI pages and screenshots](powerbi/README.md) · [SQL and article validation](evidence/article_links/) |

**Try it:** Start with **Executive Overview.**, the recommended starting page. Select a reference month, province and industry, then open **Industry Size & Recovery** to compare the five largest industries and their recovery relative to February 2020. The original trend, matrix and drill-through pages remain available. Employment levels are expressed in thousands of employed persons.

## Final dashboard previews

Seven completed dashboard pages captured during the November 28–29, 2026 team session. These are static screenshots of the completed designs, not independent execution of the downloaded PBIX. Individual pages may show different filter selections.

### Executive Overview — December 2025

![Executive Overview — December 2025](evidence/powerbi_final/09_Executive_Overview_Final_Dashboard.png)

### Labour Market Overview — monthly employment and YoY trends

![Labour Market Overview — monthly employment and YoY trends](evidence/powerbi_final/08_Labour_Market_Overview_Final_Dashboard.png)

### Industry Deep Dive — manufacturing

![Industry Deep Dive — manufacturing](evidence/powerbi_final/07_Industry_Deep_Dive_Final_Dashboard.png)

### Province Industry Matrix — employment and YoY comparison

![Province Industry Matrix — employment and YoY comparison](evidence/powerbi_final/03_Employment_Matrix_KPI_Cards.png)

### Employment Recovery — Ontario manufacturing

![Employment Recovery — Ontario manufacturing](evidence/powerbi_final/06_Employment_Recovery_Final_Dashboard.png)

### Industry Size & Recovery — December 2025

![Industry Size & Recovery — December 2025](evidence/powerbi_final/10_Industry_Size_Recovery_Final_Dashboard.png)

### Data Quality & Validation — 17,640 records and 99.95% completeness

![Data Quality & Validation — 17,640 records and 99.95% completeness](evidence/powerbi_final/11_Data_Validation_Final_Dashboard.png)

*Source: Statistics Canada Labour Force Survey; calculations and visuals by Group 3. Employment values are in thousands of persons.*

[Final validation record](evidence/final_validation/README.md) · [Screenshot gallery](evidence/powerbi_final/README.md)

### Source Links

- [Statistics Canada employment table](https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410035501)
- [Statistics Canada Web Data Service guide](https://www.statcan.gc.ca/en/developers/wds/user-guide)

The three selected articles' URLs, original HTML, extracted text and
scrape records are retained under [data/raw/articles](data/raw/articles/).

## Implemented Workflow

1. Acquire the Statistics Canada employment CSV ZIP and JSON metadata.
2. Scrape three selected Labour Force Survey releases and retain source evidence.
3. Parse, clean and validate the inputs with Python; preserve missing measurements.
4. Generate employment and dimension CSVs, flattened metadata, and reviewed article tags.
5. Load the employment tables and separate article context model into MySQL.
6. Validate the monthly grain, foreign keys, missing values and 17-industry analytical view.
7. Independently import the same prepared employment and dimension CSVs into Power BI.
8. Use Power Query, the dimensional model and DAX to support the seven-page report.
9. Deliver the native PBIX, Power BI Service report, documentation and validation evidence.

JSON-derived metadata remains in a provenance CSV rather than a separate
MySQL table. Article records and their contextual links are stored separately
from employment facts so that narrative joins do not inflate employment totals.
The delivered report uses a fixed data snapshot with no scheduled refresh.

## Tools and Their Roles

| Tool | Implemented role |
|---|---|
| Python | Acquisition, JSON parsing, web scraping, preparation, validation and SQL seed generation |
| MySQL | Relational storage, keys and constraints, analytical view and contextual queries |
| Power Query and DAX | CSV import and transformation, analytical calculations in Power BI |
| Power BI | Native seven-page report and browser access through Power BI Service |
| GitHub | Project portal, version control, task tracking and delivery evidence |

## Delivered Analytical Features

- Employment levels for a selected reference month.
- Percentage month-over-month and year-over-year changes.
- Monthly employment trends and a trailing 12-month average.
- Recovery comparisons relative to February 2020.
- Province–industry matrix and recovery drill-through.
- Comparison of the five largest industries by employment size and their recovery.
- Data-quality and record-coverage reporting.

The [application document](docs/D4_3_Project_Full_Application_Group3.pdf)
records implemented and partially met requirements. An interactive article
viewer, a bookmark-based measure toggle, and automatic sustained-recovery
classification remain future enhancements. Initial rolling-average windows
still require a consistent display policy.

Missing or suppressed estimates remain unavailable rather than being replaced
with zero. Employment levels are compared for individual months, not summed
across months to represent a count of distinct employed persons.

## Repository Structure

| Location | Intended contents |
|---|---|
| [docs](docs/) | Proposal, requirements, design documents, and reports |
| [data](data/) | Source information, metadata, and sample datasets |
| [scripts](scripts/) | Acquisition, scraping, preparation, and loading scripts |
| [sql](sql/) | Database schema and validation queries |
| [powerbi](powerbi/) | Power BI report files and DAX documentation |
| [evidence](evidence/) | Screenshots, validation results, and demonstration evidence |

## Current repository status — December 2, 2026

The four final PDF documents (D.4.3, D.4.4, D.4.5 and D.5) were added on
December 2, 2026. See the [document register](docs/README.md) for direct links.
This repository update does not change the application or establish a new
Brightspace submission.

The final seven-page Power BI design was completed in Power BI Service and the updated PBIX was uploaded in [commit 3609ea4](https://github.com/Ethannguye/BSMM8730-canadian-labour-market-analytics/commit/3609ea423a1f259ee24e5e359daf9ad129c521bd). The full prepared dataset, article records, MySQL schema, source and prior evidence remain available. The independent CSV reconciliation matches the team's dashboard screenshots: 17,640 records, 84 months, 9 missing values, zero duplicate keys and 99.95% employment measurement completeness. The non-overlapping reporting view contains 14,280 records across 17 industries.

- [Final validation record and limitations](evidence/final_validation/README.md)
- [Read-only reconciliation SQL](sql/04_final_reconciliation.sql)
- [Final delivery tracker](https://github.com/Ethannguye/BSMM8730-canadian-labour-market-analytics/issues/3)

The team confirms that the submitted PBIX works and the instructor can access the hosted Power BI report (29 November 2026). Fresh MySQL execution and the rolling-average start-of-series policy remain separate verification items. D4.1 and D4.2 have been submitted and graded and remain the requirements and design baseline; they are not revised for this handover. Implementation limitations are documented in [D4.3](docs/D4_3_Project_Full_Application_Group3.pdf).

## Team Collaboration and Version Control

Each team member will use their own GitHub account to contribute
work and maintain a traceable development history.

Commits should describe a meaningful change, for example:

- `Add employment data source documentation`
- `Implement JSON metadata retrieval`
- `Create employment fact and dimension tables`
- `Add year-over-year employment measures`
- `Document database validation results`

Branches and pull requests will support review when members
work on shared components.

Each contribution should be linked to the relevant task,
file, commit, or pull request. Completion claims must match
the implementation and evidence available in the repository.


## Data Attribution

Statistics Canada is the source of the employment data,
metadata, and selected Labour Force Survey commentary.

The team will retain source attribution and document any
differences between historical article figures and the
retrieved employment estimates.


---

## Environment Setup and GitHub Contribution Guide

This guide explains how team members can install Python and Git,
download a local copy of the shared repository, and upload their work.

### 1. Install Python

Download a supported Python 3 version from:
[Python Downloads](https://www.python.org/downloads/).

The team will document the exact tested Python version and package
dependencies when the implementation is available.

#### macOS

Download the macOS installer, open the `.pkg` file, and follow
the installation instructions.

Open Terminal and verify the installation:

```bash
python3 --version
python3 -m pip --version
```

#### Windows

Install the Python install manager from the official Python website
and follow its setup instructions.

Open a new PowerShell window and verify the installation:

```powershell
py --version
py -m pip --version
```

A Python version number should appear. If the command is not found,
restart the terminal and check the installation instructions for
your operating system.

### 2. Create or Sign In to a GitHub Account

Go to [GitHub](https://github.com/) and create an account,
or sign in to your existing account.

Each team member must use their own account and accept the
repository owner's collaborator invitation.

GitHub can be used through a web browser. Installing GitHub Desktop
is optional.

### 3. Install Git

Git records changes on your computer and synchronizes them
with the shared GitHub repository.

#### macOS

First, check whether Git is already installed:

```bash
git --version
```

If Git is unavailable, install Apple's Command Line Tools:

```bash
xcode-select --install
```

Complete the installation, reopen Terminal, and check again:

```bash
git --version
```

#### Windows

Download and install Git from:
[Git for Windows](https://git-scm.com/install/windows).

After installation, open Git Bash and run:

```bash
git --version
```

The Git commands in the following sections can be run in
Terminal on macOS or Git Bash on Windows.

### 4. Clone the Shared Repository

Cloning creates a local copy of the existing repository.

1. Open the group's repository on GitHub.
2. Click the green **Code** button.
3. Select **HTTPS** and copy the repository URL.
4. Open Terminal or Git Bash in the location where you want
   to store the project.

Replace `REPOSITORY_HTTPS_URL` in the following command with
the URL you copied:

```bash
git clone REPOSITORY_HTTPS_URL canadian-labour-market-analytics
cd canadian-labour-market-analytics
```

This creates a local folder named `canadian-labour-market-analytics`.

The team will collaborate in the existing shared repository.
A separate repository or fork is not required for this workflow.

#### Authentication

Private repositories require authentication to clone.
Pushing changes also requires authentication and write access.

If Git asks for an HTTPS username and password, enter your GitHub
username and use a personal access token authorized for the
repository instead of your GitHub account password.

Follow the official
[GitHub authentication guide](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/about-authentication-to-github)
if authentication has not been configured.

Keep access tokens out of files, screenshots, and repository URLs.

### 5. Configure Your Commit Identity

Run these commands inside the cloned project folder.
Replace the example values with your own details:

```bash
git config user.name "Your Full Name"
git config user.email "your-verified-github-email@example.com"
```

Use an email associated with your GitHub account, or your GitHub
no-reply email from **Settings → Emails**, so commits can be linked
to your account.

Check the configuration:

```bash
git config user.name
git config user.email
```

These settings identify your commits in this repository.
They do not sign you in to GitHub.

### 6. Start a New Task

Before making changes, check the current state:

```bash
git status
```

If you have unfinished changes, save and commit them on their
current task branch before switching branches.

With a clean working directory, update `main` and create a task branch:

```bash
git switch main
git pull --ff-only origin main
git switch -c docs/add-project-proposal
```

Use a descriptive, unique branch name for each new task.

Examples include:

- `docs/update-design`
- `scripts/add-metadata-retrieval`
- `sql/create-employment-schema`

### 7. Add Your File and Commit the Change

Copy or save your work into the appropriate local folder:

| File type | Folder |
|---|---|
| Proposal, requirements, or design documents | `docs/` |
| Data source information or sample data | `data/` |
| Python scripts | `scripts/` |
| SQL scripts | `sql/` |
| Power BI files and DAX documentation | `powerbi/` |
| Screenshots and validation results | `evidence/` |

For example, save a proposal document as `docs/proposal.pdf`.

Check the changes:

```bash
git status
```

Stage the file you intend to include:

```bash
git add "docs/proposal.pdf"
```

Replace the example path with the actual path of your file.

Review the staged files, then create the commit:

```bash
git diff --cached --stat
git commit -m "Add project proposal document"
```

A commit saves a version locally. It does not upload the file
to GitHub until you push.

### 8. Push Your Branch to GitHub

For the example branch created above, run:

```bash
git push -u origin docs/add-project-proposal
```

Replace the branch name if you used a different one.

After the first successful push, additional commits on the
same branch can be uploaded with:

```bash
git push
```

Open the repository on GitHub and select your branch to confirm
that the uploaded files appear.

### 9. Create and Review a Pull Request

A pull request lets the team review changes before adding them
to the shared `main` branch.

1. Open the repository on GitHub.
2. Click **Compare & pull request**, or open **Pull requests**
   and select **New pull request**.
3. Set the base branch to `main` and compare it with your task branch.
4. Describe what changed and any checks you performed.
5. Ask another team member to review the changes.
6. Merge the pull request after review and resolution of any issues.

After the merge, update your local copy:

```bash
git switch main
git pull --ff-only origin main
```

### 10. Maintain Contribution Evidence

Commit meaningful changes as work progresses.

Examples:

```text
Add CSV source information and retrieval notes
Implement Labour Force Survey article scraping
Create province and industry dimension tables
Fix duplicate employment records
Document MySQL validation results
```

For the midterm report, retain links to relevant commits and
pull requests, together with a short explanation of each
member's contribution.

If an existing document is uploaded for the first time,
describe it as an initial import. The commit date records
when that version entered GitHub.

### Troubleshooting

| Message or issue | What to check |
|---|---|
| `git: command not found` | Install Git and reopen the terminal |
| `not a git repository` | Use `cd` to enter the cloned project folder |
| `nothing to commit` | Save your changes and check `git status` |
| `pathspec ... did not match any files` | Check the file path, filename, and capitalization |
| `Repository not found` | Check the URL, account, and collaborator access |
| Authentication failed | Check your Git authentication and token permissions |
| Push rejected | Check whether the remote branch changed or has restrictions; coordinate with the team before retrying |

Do not use a force push to bypass a rejected push.

For large datasets or Power BI files, check GitHub's file limits
before uploading. Store source download instructions when files
are managed outside the repository.

### Official Documentation

- [Python on macOS](https://docs.python.org/3/using/mac.html)
- [Python on Windows](https://docs.python.org/3/using/windows.html)
- [Install Git on macOS](https://git-scm.com/install/mac)
- [Set up Git](https://docs.github.com/en/get-started/git-basics/set-up-git)
- [Clone a repository](https://docs.github.com/en/repositories/creating-and-managing-repositories/cloning-a-repository)
