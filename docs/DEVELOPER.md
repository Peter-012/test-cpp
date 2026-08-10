# Developer Notes To Self

Ignore this markdown file, this is just random notes for the owner of this repo.

## Table Of Contents

- [Getting Started](#getting-started)
    - [GitHub Setup](#github-setup)
        - [No Merge or Squash PR](#no-merge-or-squash-pr)
        - [Force Linear History](#force-linear-history)
    - [CMake Setup](#cmake-setup)
    - [Repository Initialization](#repository-initialization)

## Getting Started

### GitHub Setup

Run `script/gh/setup.sh` to restrict to PR only (cannot directly push to main and dev branches). This rule also forces rebase only and maintain linear history.

#### No Merge or Squash PR

This change forces developers to to use rebase and manage clean git history with interactive rebase.

- Go to the repo on GitHub
- Go to Settings / General / Pull Requests
- Uncheck `Allow merge commits` and `Allow squash merging`

#### Force Linear History

> [!NOTE]
> Rulesets only work if repo is set to public.

This change makes sure history is linear for the `main` and `dev` branches

- Go to the repo on GitHub
- Go to Settings / Branches
- Add a branch ruleset
- Set branch pattern to `main` and `dev`
- Check `Require linear history`
- Enable the rule and give the rule a name

### CMake Setup

Change the following values in `CMakeLists.txt`:

- Project Name
- `BINARY_NAME` - Keep name similar to project name

Also change the directory name in the `include` directory and any paths that your files in `src` and `tests` may need for linking.

### Repository Initialization

If you are initializing a new repo for this project, use the `./script/run/setup.sh` to update config values to match your project name. Specifically your docker config.

```
./script/run/setup.sh
```
