# My Vim Config

A `.vimrc` for competitive programming in C++, with Python and JavaScript run keys. Leader is `,`.

## Setup

```bash
sudo apt install vim-gtk3 g++ gdb python3 nodejs
cp .vimrc ~/.vimrc
```

`:Cpp` needs a template at `~/tem.cpp`.

## Run code

| Key | Action |
|---|---|
| `,r` | Compile and run C++ |
| `,f` | Run C++ with `input.txt` |
| `,t` | Same, with timing |
| `,o` | Run with `input.txt`, save to `output.txt` |
| `,d` | Debug in gdb |
| `,q` / `,e` | Run Python (without / with `input.txt`) |
| `,j` | Run JavaScript |
| `:Cpp name` | New `name.cpp` from template (**overwrites existing**) |

## Editing

| Key | Action |
|---|---|
| `,c` | Copy whole file |
| `,y` (visual) | Copy selection |
| `,p` | Paste from clipboard |
| `,m` | Save, then re-indent file |
| `J` / `K` (visual) | Move lines down / up |
| `H` / `L` | Start / end of line |
| `Enter` | Clear search highlight |

## Windows and files

| Key | Action |
|---|---|
| `,v` / `,h` | Vertical / horizontal split |
| `Ctrl+h/j/k/l` | Move between splits |
| `Ctrl+s` / `Ctrl+q` | Save / close window |
| `,ev` / `,sv` | Edit / reload `.vimrc` |

**Note:** if `Ctrl+s` freezes the terminal, press `Ctrl+q`, then add `stty -ixon` to `~/.bashrc`.