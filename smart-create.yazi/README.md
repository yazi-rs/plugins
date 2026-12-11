# smart-create.yazi

Create a file or directory inside the hovered directory without entering it. When hovering over a file, or when the current directory is empty, create in the current directory instead.

The normal Yazi create rules still apply: add a trailing `/` to create a directory, and existing destinations require confirmation. The current directory stays unchanged.

## Installation

```sh
ya pkg add yazi-rs/plugins:smart-create
```

## Usage

Add this to `~/.config/yazi/keymap.toml`:

```toml
[[mgr.prepend_keymap]]
on   = "a"
run  = "plugin smart-create"
desc = "Create in hovered directory or current directory"
```

Requires Yazi 26.9.1 or later.

## License

MIT. See [LICENSE](LICENSE).
