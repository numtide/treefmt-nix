# Hello, world!

A short dummy README used to test doctoc.

It contains several sections so that the generated table of contents has more
than one level.

<!-- START doctoc -->
<!-- END doctoc -->

## Overview

This document exercises:

- top-level and nested headings
- paragraphs with **bold** and _italic_ text
- inline `code` and fenced code blocks
- lists and blockquotes

> Note: the table of contents is generated between the doctoc pragmas.

## Installation

Install the tool with your package manager:

```sh
example-tool --install
```

Then confirm the version:

```sh
example-tool --version
```

## Usage

Run the tool on a file:

```sh
example-tool README.md
```

### Options

| Option | Description |
| --- | --- |
| `--check` | Do not write files |
| `--verbose` | Print more output |

### Examples

1. Format one file.
2. Format a directory.
3. Check the result in CI.

## API

```js
const example = require("example-tool");

example.run("README.md");
```

### Functions

- `run(path)` - format a file.
- `check(path)` - report formatting differences.

## License

This dummy content is released under some cool license.
