# 🧈 ButterTodo

![Made for Debian](https://img.shields.io/badge/Made_for-Debian-A81D33?style=for-the-badge)
![Made for Linux](https://img.shields.io/badge/Made_for-Linux-FCC624?style=for-the-badge)
![Terminal Based](https://img.shields.io/badge/Terminal-Based-4EAA25?style=for-the-badge)

Minimal rofi todo manager with markdown format.

> **Plain Text Power** - Tasks are stored as standard markdown with checkboxes, making them easy to edit on mobile or sync across devices. Part of the [JustAGuy Linux](https://codeberg.org/justaguylinux) productivity toolkit.

---

## 🚀 Installation

```bash
git clone https://codeberg.org/justaguylinux/buttertodo.git
cd buttertodo && ./install.sh
```

Installs to `~/.local/bin/buttertodo` and `~/.config/buttertodo/theme.rasi`.

The installer will ask if you want to enable automatic due date notifications (checks every 3 hours: 8am, 11am, 2pm, 5pm, 8pm).

### Dependencies

**Required:**
- `bash` - Core functionality
- `rofi` - GUI interface

**Optional:**
- `notify-send` - Desktop notifications (dunst, swaync, mako, or fnott)
- `at` - Scheduled reminders

---

## 🎯 Usage

```bash
buttertodo              # Launch rofi UI
buttertodo add <task>   # Add a task
buttertodo list         # List all tasks
buttertodo done <n>     # Complete task n
buttertodo delete <n>   # Delete task n
buttertodo clear        # Remove completed tasks
buttertodo undo         # Undo last action
buttertodo edit         # Open in $EDITOR
buttertodo check        # Show due/overdue tasks
buttertodo due <n> <t>  # Set due date/time on task n
buttertodo remind <n> <t>  # Set reminder for task n
```

### 📅 Due Dates

Add due dates when creating tasks or set them later:

```bash
# Inline with --due flag
buttertodo add "finish report" --due tomorrow
buttertodo add "meeting prep" --due "friday 5pm"

# Using @ suffix
buttertodo add "call mom @sunday"
buttertodo add "deploy @tomorrow 9am"

# Set/change due on existing task
buttertodo due 1 "friday 3pm"
buttertodo due 1 clear   # remove due date

# Check what's due
buttertodo check           # all due/overdue
buttertodo check today     # due today only
buttertodo check overdue   # overdue only
```

### ⏰ Reminders

Set one-time reminders using the `at` command:

```bash
buttertodo remind 1 "2 hours"
buttertodo remind 1 "4pm"
buttertodo remind 1 "tomorrow 9am"
```

Requires the `at` package to be installed.

### 🔔 Automatic Due Date Notifications

The installer sets up a systemd timer that checks for due/overdue tasks every 3 hours (8am, 11am, 2pm, 5pm, 8pm) and sends a desktop notification.

```bash
# Check timer status
systemctl --user status buttertodo-check.timer

# Enable/disable notifications
systemctl --user enable --now buttertodo-check.timer
systemctl --user disable --now buttertodo-check.timer
```

### ⌨️ Rofi Keybinds

| Key | Action |
|-----|--------|
| Enter | Mark task done |
| Alt+a | Add new task |
| Alt+d | Delete task |
| Alt+r | Set reminder |
| Alt+u | Set due date |
| Esc | Quit |

Overdue tasks appear with a ⚠ warning indicator.

---

## 🗂️ File Format

Tasks are stored in `~/.butter/todos.md`:

```md
- [ ] Buy groceries *(added: 2025-01-21)*
- [ ] Finish report *(added: 2025-01-21, due: 2025-01-25 17:00)*
- [x] ~~Write tests~~ *(added: 2025-01-19, done: 2025-01-21)*
```

Standard markdown checkboxes with metadata - easy to edit on mobile or sync across devices.

---

## 🎨 Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `BUTTERTODO_FILE` | `~/.butter/todos.md` | Todo file location |
| `BUTTERTODO_THEME` | `~/.config/buttertodo/theme.rasi` | Rofi theme |

---

## 📄 License

GPL-2.0 - See [LICENSE](LICENSE) for details.

---

## ☕ Support

If ButterTodo has been helpful, consider buying me a coffee:

<a href="https://www.buymeacoffee.com/justaguylinux" target="_blank"><img src="https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png" alt="Buy me a coffee" /></a>

## 📺 Watch on YouTube

Want to see productivity workflows in action?
🎥 Check out [JustAGuy Linux on YouTube](https://www.youtube.com/@JustAGuyLinux)

---

## 🙋 Community

- **Issues**: [Codeberg Issues](https://codeberg.org/justaguylinux/buttertodo/issues)
- **Discussions**: Share workflows and tips
- **Pull Requests**: Contributions welcome

---

Made with 🧈 by [JustAGuyLinux](https://www.youtube.com/@justaguylinux)
