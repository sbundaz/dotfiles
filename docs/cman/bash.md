# Bash shortcuts

In `less`: `/text` search, `n` / `N` next / previous match, `q` quit.

`Alt` on macOS: enable "Use Option as Meta key" in the terminal, or press `Esc` then the key.

## Move the cursor

| Command          | Description                             |
|------------------|-----------------------------------------|
| `Ctrl+A`         | Go to start of line                     |
| `Ctrl+E`         | Go to end of line                       |
| `Ctrl+F`         | Forward one character                   |
| `Ctrl+B`         | Back one character                      |
| `Alt+F`          | Forward one word                        |
| `Alt+B`          | Back one word                           |
| `Ctrl+X Ctrl+X`  | Jump between cursor position and mark   |

## Edit the line

| Command          | Description                             |
|------------------|-----------------------------------------|
| `Ctrl+U`         | Cut from cursor to start of line        |
| `Ctrl+K`         | Cut from cursor to end of line          |
| `Ctrl+W`         | Cut previous word (up to a space)       |
| `Alt+Backspace`  | Cut previous word (up to punctuation)   |
| `Alt+D`          | Cut next word                           |
| `Ctrl+Y`         | Paste last cut text                     |
| `Alt+Y`          | Cycle older cuts (after `Ctrl+Y`)       |
| `Ctrl+D`         | Delete character (exit if line is empty)|
| `Ctrl+T`         | Swap characters (replaced by fzf)       |
| `Alt+T`          | Swap words                              |
| `Alt+U`          | Uppercase to end of word                |
| `Alt+L`          | Lowercase to end of word                |
| `Alt+C`          | Capitalize word (replaced by fzf)       |
| `Ctrl+_`         | Undo                                    |
| `Ctrl+X Ctrl+E`  | Edit the command in `$EDITOR`           |

## History

| Command          | Description                             |
|------------------|-----------------------------------------|
| `Ctrl+R`         | Search history (fzf if installed)       |
| `Ctrl+G`         | Cancel the search                       |
| `Ctrl+P`         | Previous command                        |
| `Ctrl+N`         | Next command                            |
| `Alt+.`          | Insert last argument of previous command|
| `!!`             | Last command (e.g. `sudo !!`)           |
| `!$`             | Last argument of previous command       |
| `!^`             | First argument of previous command      |
| `!*`             | All arguments of previous command       |
| `!abc`           | Run last command starting with `abc`    |
| `!abc:p`         | Print it without running it             |
| `^old^new`       | Rerun last command replacing `old`      |

## fzf (if installed)

| Command          | Description                             |
|------------------|-----------------------------------------|
| `Ctrl+T`         | Pick files and paste them on the line   |
| `Alt+C`          | Pick a directory and `cd` into it       |
| `**` then `Tab`  | Fuzzy completion (e.g. `vim **<Tab>`)   |

## Processes and screen

| Command          | Description                             |
|------------------|-----------------------------------------|
| `Ctrl+C`         | Interrupt the running command           |
| `Ctrl+Z`         | Suspend the running command             |
| `fg` / `bg`      | Resume in foreground / background       |
| `jobs`           | List suspended and background jobs      |
| `Ctrl+L`         | Clear the screen                        |
| `Ctrl+S`         | Freeze terminal output                  |
| `Ctrl+Q`         | Resume terminal output                  |

## Completion

| Command          | Description                             |
|------------------|-----------------------------------------|
| `Tab`            | Complete command or path                |
| `Tab Tab`        | List all completions                    |
| `Alt+?`          | List completions                        |
| `Alt+*`          | Insert all completions                  |
