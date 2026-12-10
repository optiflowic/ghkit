# ghkit

[![Go Reference](https://pkg.go.dev/badge/github.com/optiflowic/ghkit.svg)](https://pkg.go.dev/github.com/optiflowic/ghkit)
[![Go Version](https://img.shields.io/github/go-mod/go-version/optiflowic/ghkit)](./go.mod)
[![Release](https://img.shields.io/github/v/release/optiflowic/ghkit?sort=semver)](https://github.com/optiflowic/ghkit/releases)
[![CI](https://github.com/optiflowic/ghkit/actions/workflows/ci.yml/badge.svg)](https://github.com/optiflowic/ghkit/actions/workflows/ci.yml)
[![CD](https://github.com/optiflowic/ghkit/actions/workflows/cd.yml/badge.svg)](https://github.com/optiflowic/ghkit/actions/workflows/cd.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](./LICENSE)

**ghkit** is a CLI tool for installing GitHub repository templates such as issue templates, pull request templates, and meta files like CODEOWNERS and CONTRIBUTING.md.

## 📦 Installation

You can install `ghkit` via `go install` or Homebrew.

### With Go

Requires Go 1.27 or later.

```bash
go install github.com/optiflowic/ghkit@latest
```

### With Homebrew

```bash
brew install optiflowic/tap/ghkit
```

## 🚀 Usage

Add all templates:

```bash
ghkit add all --path ./your-repo
```

Add a specific issue template (e.g., `bug`):

```bash
ghkit add issue bug --path ./your-repo
```

Add a pull request template:

```bash
ghkit add pr --path ./your-repo
```

Add meta templates like `CODEOWNERS`, `CONTRIBUTING.md`, etc.:

```bash
ghkit add meta codeowners --path ./your-repo
```

List available templates:

```bash
ghkit list
```

Show the installed version:

```bash
ghkit version
```

## 🧾 Available Issue Templates

- `bug`
- `feature`
- `question`
- `task`
- `docs`
- `feedback`
- `config`

## 🗂️ Available Meta Templates

- `codeowners` (`CODEOWNERS`)
- `contributing` (`CONTRIBUTING.md`)
- `funding` (`FUNDING.yml`)
- `security` (`SECURITY.md`)
- `support` (`SUPPORT.md`)

## 🛠️ Options

Most subcommands support the following flags:

- `--format`, `-f`: Format of the **issue** template. Options: `yml`, `md`. Default: `yml`
- `--lang`, `-l`: Language for the templates. Options: `en`, `ja`. Default: `en`
- `--path`: Root path of your repository (e.g., `./your-repo`). Default: `.`
- `--force`: Overwrite existing files. Without it, existing files are skipped.
- `--verbose`: Outputs log information.
- `--debug`: Outputs debug logs.

## 💡 Examples

Add a Japanese markdown template for feature requests:

```bash
ghkit add issue feature --format md --lang ja --path ./your-repo
```

Add all templates to a repository root and overwrite if needed:

```bash
ghkit add all --format yml --lang en --path ./your-repo --force
```

## 📁 Output Structure

Files are generated under `.github/` in the specified repository path:

```bash
your-repo/
└── .github/
    ├── ISSUE_TEMPLATE/
    │   ├── bug.yml
    │   ├── feature.yml
    │   └── ...
    ├── PULL_REQUEST_TEMPLATE.md
    ├── CODEOWNERS
    ├── CONTRIBUTING.md
    └── ...
```

## ⚖️ License

This project is licensed under the [MIT License](./LICENSE).
