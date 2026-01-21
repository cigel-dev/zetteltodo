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

### Dependencies

**Required:**
- `bash` - Core functionality
- `rofi` - GUI interface

**Optional:**
- `notify-send` - Desktop notifications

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
```

### ⌨️ Rofi Keybinds

| Key | Action |
|-----|--------|
| Enter | Mark task done |
| Alt+a | Add new task |
| Alt+d | Delete task |
| Esc | Quit |

---

## 🗂️ File Format

Tasks are stored in `~/.local/share/buttertodo/todos.md`:

```md
- [ ] Buy groceries *(added: 2025-01-21)*
- [ ] Fix bug in parser *(added: 2025-01-20)*
- [x] ~~Write tests~~ *(added: 2025-01-19, done: 2025-01-21)*
```

---

## 🎨 Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `BUTTERTODO_FILE` | `~/.local/share/buttertodo/todos.md` | Todo file location |
| `BUTTERTODO_THEME` | `~/.config/buttertodo/theme.rasi` | Rofi theme |

---

## 📄 License

MIT License - Use it, modify it, share it.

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
