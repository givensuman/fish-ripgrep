![fish-ripgrep logo](./assets/logo.png)

# fish-ripgrep

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install givensuman/fish-ripgrep
```

## Usage

In interactive shells, `grep` is replaced with `rg`. Use `rgrep` to run the original `grep`. Scripts and other non-interactive shells are not affected. Note that `rg` does not accept the same options as `grep`. For example, `-E` selects a text encoding.

| Command | Runs | Description |
| --- | --- | --- |
| `rga` | `rg --no-ignore` | Search all files |
| `rgc` | `rg --count` | Count matching lines per file |
| `rgf` | `rg --files` | List the files that would be searched |
| `rgi` | `rg --ignore-case` | Search without regard to case |
| `rgl` | `rg --files-with-matches` | List only the files with matches |

## Configuration

| Variable | Description | Default |
| --- | --- | --- |
| `ripgrep_params` | Options for every `rg` call | `--smart-case --hidden --follow --no-heading` |

## Requirements

Just requires [ripgrep](https://github.com/BurntSushi/ripgrep)!

## License

[MIT](./LICENSE)
