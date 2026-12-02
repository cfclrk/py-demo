![Release](https://github.com/cfclrk/py-demo/actions/workflows/release.yaml/badge.svg)

# py-demo

A minimal python project to demonstrate what I think are best practices for
python project structure, deployment, testing, etc. I am trying to document
design decisions in the [wiki](https://github.com/cfclrk/py-demo/wiki).

Features include:

- Create a binary using [Pyinstaller](https://pyinstaller.org)
- Correctly handle data files
- GitHub Actions to test and [release](https://github.com/cfclrk/py-demo/releases)

## Installation

Here are three options for installation.

1. **From source** (requires Python 3.15+). Clone this project from GitHub and build it.

      ```shell
      git clone git@github.com:cfclrk/py-demo.git
      cd py-demo
      uv sync
      ```

2. **From PyPI** (requires Python 3.15+). Use `pip` to install the latest [release](https://pypi.org/project/py-demo/)  from PyPI:

      ```shell
      uv tool install py-demo
      ```

3. **Standalone binary**. No local Python installation is needed. Download a binary from the [releases](https://github.com/cfclrk/py-demo/releases) page.

## Example

```shell
$ uv run py-demo --foo bar
{
  "cli_opts": {
    "version": false,
    "foo": "bar"
  },
  "python_version": "3.15",
  "data_from_file": "This is some text"
}
```

## Testing

```shell
make test
```
