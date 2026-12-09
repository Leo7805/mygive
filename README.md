# MyGive

MyGive is a command-line assignment submission and testing system implemented
with shell scripts. Assignment definitions, tests, and student submissions are
stored in a `.mygive/` directory alongside the command scripts.

## Features

- Create and remove assignments and their associated test archives.
- Run ordinary tests against a local executable script.
- Accept and list student submissions, and retrieve a selected submission.
- Run marking tests against each student's latest submission and report marks.
- Compare standard output, standard error, and exit status.

## Requirements

- A Linux environment with `/bin/dash`.
- Standard command-line utilities used by the scripts, including `tar`,
  `grep`, `sed`, `find`, `mktemp`, `date`, `wc`, `tr`, `cp`, `chmod`, `sort`,
  `tail`, `basename`, `dirname`, `cat`, `mkdir`, and `rm`.
- No third-party packages are required.

The scripts are intended for a Unix-like command-line environment. Run them in
the course-compatible environment if behavior differs on another operating
system.

## Setup

Keep the repository private unless sharing is explicitly permitted. From the
repository directory, run the commands directly; the primary command scripts
are executable:

```sh
cd /path/to/mygive
```

No installation step is needed. Use the examples below with test archives and
submission files that you are permitted to use, and follow the applicable UNSW
academic integrity requirements.

## Commands

Run commands from the repository directory. Assignment names must start with a
lowercase letter and contain only letters, digits, or underscores. Student
identifiers use the form `z` followed by seven digits.

| Command | Purpose |
| --- | --- |
| `mygive-add <assignment> <tests-file>` | Create an assignment and store its test archive. |
| `mygive-test <assignment> <filename>` | Run the assignment's non-marking tests on a local executable file. |
| `mygive-submit <assignment> <zid> <filename>` | Store a submission for a student as the next numbered submission. |
| `mygive-status <zid>` | List the submissions recorded for a student across assignments. |
| `mygive-fetch <assignment> <zid> [n]` | Print a student's selected submission; the default is the latest. |
| `mygive-summary` | Show each assignment and the number of students with submissions. |
| `mygive-mark <assignment>` | Run marking tests on each student's latest submission and report marks. |
| `mygive-rm <assignment>` | Remove an assignment and all data stored for it. |

Example workflow (replace the archive and program paths with your own):

```sh
./mygive-add lab1 ./tests.tar
./mygive-test lab1 ./program.sh
./mygive-submit lab1 z1234567 ./program.sh
./mygive-status z1234567
./mygive-fetch lab1 z1234567       # latest submission
./mygive-fetch lab1 z1234567 1     # first submission
./mygive-summary
./mygive-mark lab1
./mygive-rm lab1                   # permanently removes lab1's stored data
```

For `mygive-fetch`, a positive `n` selects a submission by its number; `0`
selects the latest, `-1` the previous one, and so on. The submission file used
with `mygive-submit` or `mygive-test` must exist locally; `mygive-test` also
requires it to be executable.

### Test archive format

`mygive-add` accepts a tar archive containing test directories. A test
directory can provide parameter files named `arguments`, `stdin`, `options`,
`stdout`, `stderr`, `exit_status`, and `marks`. `mygive-test` runs tests that
do not include `marks`; `mygive-mark` runs tests that do. The helper implements
output comparison options for ignoring non-digits (`d`), spaces and tabs (`w`),
blank lines (`b`), and letter case (`c`).

## Shell and Linux concepts

The project demonstrates:

- POSIX-style shell scripts executed by Dash, with positional parameters,
  quoting, command substitution, functions, and shared functions loaded with
  the shell `.` (source) command.
- Argument and filename validation, regular expressions, conditional tests,
  loops, arithmetic, and exit statuses.
- Unix pipelines and redirection to capture and compare standard output and
  standard error separately.
- Filesystem-based state: directories represent assignments, students, and
  numbered submissions; files store test archives and submission metadata.
- `tar` archives for test definitions, plus temporary directories and files
  for running and comparing tests.

## Repository layout

```text
mygive-add, mygive-test, mygive-submit, ...  Main command-line utilities
mygive-helper                                Shared validation and test logic
samples/                                      Test archives and local fixture data
  sample_tests_dir/                           Additional test archives/fixtures
  hello/, hello.tests                         Example tests and archive
  assignment.tests                            Fixture test archive
  1.txt, 2.txt, leo.txt                       Input samples used by local scripts
  ten_test_scripts/                           Empty local test-script placeholders
test0.sh, test1.sh                            Small local test helper and check
.mygive/                                      Runtime assignment/submission data
backup/, mygive-helper2, mygive-helper3       Retained alternate/backup files
```

Other practice scripts and local materials are retained at the repository root;
they are not required by the main utilities. The `.mygive/` directory is
runtime state and should not be treated as source code. The `.gitignore` rule
does not untrack files that Git already tracks; review the repository's tracked
files before sharing it.

## Validation

The current `test1.sh` check exercises `mygive-add` usage and duplicate
assignment handling. It removes and recreates `.mygive/` in its own directory,
so run it only from a disposable copy of the repository. Shell syntax can be
checked with `dash -n` on the command scripts.
