# buttertodo

Minimal rofi todo manager with markdown format.

Tasks are stored as plain markdown with checkboxes, making them easy to edit on mobile or sync across devices.

## Install

```sh
./install.sh
```

Installs to `~/.local/bin/buttertodo` and `~/.config/buttertodo/theme.rasi`.

## Usage

```sh
buttertodo              # Launch rofi UI
buttertodo add <task>   # Add a task
buttertodo list         # List all tasks
buttertodo done <n>     # Complete task n
buttertodo delete <n>   # Delete task n
buttertodo clear        # Remove completed tasks
buttertodo undo         # Undo last action
buttertodo edit         # Open in $EDITOR
```

### Rofi Keybinds

| Key | Action |
|-----|--------|
| Enter | Mark task done |
| Alt+a | Add new task |
| Alt+d | Delete task |
| Esc | Quit |

## File Format

Tasks are stored in `~/.local/share/buttertodo/todos.md`:

```md
- [ ] Buy groceries *(added: 2025-01-21)*
- [ ] Fix bug in parser *(added: 2025-01-20)*
- [x] ~~Write tests~~ *(added: 2025-01-19, done: 2025-01-21)*
```

## Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `BUTTERTODO_FILE` | `~/.local/share/buttertodo/todos.md` | Todo file location |
| `BUTTERTODO_THEME` | `~/.config/buttertodo/theme.rasi` | Rofi theme |

## Dependencies

- bash
- rofi (for GUI)
- notify-send (optional, for notifications)
