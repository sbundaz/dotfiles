# Neovim shortcuts

In `less`: `/text` search, `n` / `N` next / previous match, `q` quit.

Keys are for Normal mode with LazyVim, `Space` is the leader key, `N` is a number.

## Scroll

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `PageUp` / `PageDown`   | Full page up / down                               |
| `Ctrl+U` / `Ctrl+D`     | Half page up / down                               |
| `N` + `Up` / `Down`     | Move the cursor `N` lines                         |
| `Ctrl+Y` / `Ctrl+E`     | Scroll up / down, cursor stays                    |
| `N Ctrl+Y` / `N Ctrl+E` | Scroll `N` lines up / down                        |
| `zt` / `zz` / `zb`      | Put the cursor line at top / middle / bottom      |

## Folds

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `zM`                    | Close all folds                                   |
| `zR`                    | Open all folds                                    |

## Move by word and line

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `w`                     | Start of next word                                |
| `e`                     | End of word                                       |
| `b`                     | Start of previous word                            |
| `W` / `E` / `B`         | Same, but only spaces separate words              |
| `0`                     | Start of line                                     |
| `^`                     | First non-blank character of the line             |
| `$`                     | End of line                                       |
| `f(`                    | Jump to next `(`, then `f` next, `F` previous     |

## Jump

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `gg`                    | First line                                        |
| `G`                     | Last line                                         |
| `NG`                    | Line `N`                                          |
| `Ctrl+O`                | Previous position in jump history                 |
| `Ctrl+I`                | Next position in jump history                     |
| `s` + text              | Seek: jump to any visible text                    |
| `S`                     | Select a block of text or code                    |
| `(` / `)`               | Previous / next sentence                          |
| `{` / `}`               | Previous / next paragraph                         |

## Jump with `[` and `]`

`[` goes backward, `]` goes forward. Lowercase goes to the start, uppercase to the end.

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `[f` / `]f`             | Function start (`[F` / `]F` end)                  |
| `[c` / `]c`             | Class start (`[C` / `]C` end)                     |
| `[m` / `]m`             | Method start (`[M` / `]M` end)                    |
| `[%` / `]%`             | Start / end of the enclosing brackets             |
| `[i` / `]i`             | Start / end of the indentation scope              |
| `[b` / `]b`             | Previous / next buffer                            |
| `[B` / `]B`             | Move buffer left / right                          |
| `]` then `Space`        | Add an empty line below                           |

## Jumping to Diagnostic

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `[e` / `]e`             | Previous / next error                             |
| `[w` / `]w`             | Previous / next warning                           |
| `[s` / `]s`             | Previous / next spelling mistake                  |

## Jumping to Git Revisions

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `[h` / `]h`             | Previous / next changed block (git hunk)          |

## Search

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `/word` then `Enter`    | Search in the file                                |
| `n` / `N`               | Next / previous match                             |
| `Space s b`             | List matching lines with preview                  |
| `'word`                 | In that list: exact match                         |

## Open files

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `Space Space`           | Find files in root directory (also `Space f f`)   |
| `Space f F`             | Find files in current directory                   |
| `Tab`                   | In the finder: select multiple files              |
| `Ctrl+F` / `Ctrl+B`     | Scroll the preview down / up                      |

## File explorer

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `Space e`               | Toggle the explorer                               |
| `N` + `Up` / `Down`     | Move `N` entries                                  |
| `Ctrl+D` / `Ctrl+U`     | Scroll down / up                                  |
| `i`                     | Insert mode (filter)                              |
| `Backspace`             | Go to parent directory                            |
| `Enter`                 | Open file, open or close folder                   |
| `Z`                     | Close all folders                                 |
| `Ctrl+H` / `Ctrl+L`     | Focus left / right window                         |
| `a`                     | Add file                                          |
| `r`                     | Rename                                            |
| `d`                     | Delete                                            |
| `y` then `p`            | Copy, then paste                                  |
| `m`                     | Move: type the destination path                   |
| `Tab` then `m`          | Select files, go to the folder, move them there   |

## Edit

Pattern: `<count><verb><motion>` or `<verb><count><motion>`.

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `d` + motion            | Delete from cursor to the motion target           |
| `c` + motion            | Same as `d`, then enter Insert mode               |
| `dh` / `dl`             | Delete character on the left / under cursor       |
| `d^`                    | Delete back to the start of the line              |
| `dd` / `3dd`            | Delete current line / 3 lines                     |
| `cc`                    | Replace the whole line                            |
| `D`                     | Delete to end of line (`d$`)                      |
| `C`                     | Change to end of line (`c$`)                      |
| `x`                     | Delete character under cursor (like `Delete`)     |
| `X`                     | Delete character before cursor (like `Backspace`) |
| `gU` + motion           | Uppercase (e.g. `gU$`)                            |
| `gu` + motion           | Lowercase                                         |
| `u`                     | Undo                                              |
| `Ctrl+R`                | Redo                                              |
| `.`                     | Repeat last change                                |
| `Space c f`             | Format the document                               |

## Text objects

Pattern: `<verb><context><object>`, e.g. `di(`.

After a verb (`d`, `c`, `y`, `gU`) Neovim waits for the target (Operator-Pending mode). There `i` and `a` do not enter Insert mode: `i` (inside) takes the content only, `a` (around) also takes what surrounds it. The cursor can be anywhere inside the object.

| Object                  | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `w`                     | Word                                              |
| `(` / `{`               | Parentheses / braces                              |
| `b`                     | Any brackets: `()`, `[]` or `{}`                  |
| `"`                     | Quotes                                            |
| `q`                     | Any quotes: double, single or backtick            |
| `s`                     | Sentence                                          |
| `p`                     | Paragraph                                         |
| `f` / `c`               | Function / class                                  |

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `di(`                   | Empty the parentheses                             |
| `da(`                   | Delete the parentheses too                        |
| `ci(`                   | Empty the parentheses and type                    |
| `cib`                   | Replace the text in any type of brackets          |
| `di"`                   | Empty the quotes                                  |
| `ci"`                   | Replace the text in quotes                        |
| `ciq`                   | Replace the text in any type of quotes            |
| `diw`                   | Delete the word, keep the spaces                  |
| `daw`                   | Delete the word and one space                     |
| `gUiw`                  | Uppercase the word                                |
| `yi{`                   | Copy the content of the braces                    |
| `dis`                   | Delete the sentence, keep the spaces              |
| `das`                   | Delete the sentence and the space after it        |
| `dip`                   | Delete the paragraph, keep the blank line         |
| `dap`                   | Delete the paragraph and the blank line           |
| `daf`                   | Delete the whole function                         |
| `cif`                   | Rewrite the function body                         |
| `dac`                   | Delete the whole class                            |

`dw` deletes from the cursor to the next word, `diw` deletes the whole word.

## Visual selection

`v` starts a selection: move to extend it, then type the verb. `Esc` cancels.

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `v` + `e` then `d`      | Select to the end of the word and delete          |
| `v` + `$` then `y`      | Select to the end of the line and copy            |
| `V` + `Down` then `d`   | Select two whole lines and delete                 |
| `viw` then `gU`         | Select the word and uppercase it                  |
| `vi(` then `c`          | Select inside the parentheses and replace         |
| `viw` then `gsa)`       | Select the word and add `()` around it            |

## Surrounding Pair

Requires `mini.surround`: in `:LazyExtras` enable `coding.mini-surround`.

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `gsaiw(`                | Add `( )` around the word, spaces inside          |
| `gsaiw)`                | Add `()` around the word, no spaces inside        |
| `gsd(`                  | Delete the `()` and the spaces inside             |
| `gsdb`                  | Delete any type of brackets: `()`, `[]` or `{}`   |
| `gsr"'`                 | Replace `"` with `'`                              |
| `%`                     | Jump to the matching bracket, and back            |

## Repeat an insert

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `10i*` then `Esc`       | Insert `*` 10 times                               |
| `10o` then `Esc`        | Add 10 empty lines                                |

## Macros

| Command                 | Description                                       |
| ----------------------- | ------------------------------------------------- |
| `qq`                    | Start recording into register `q`                 |
| `q`                     | Stop recording                                    |
| `Q` or `@q`             | Replay the recording                              |
