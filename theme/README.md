# Dark Glass

A VS Code color theme built from the colors in the local Dark Glass Hyprland and Kitty configuration.

- Editor background: Kitty `background` (`#111116`)
- Editor foreground: Kitty `foreground` (`#e5e5eb`)
- Selection: Kitty `selection_background` / `selection_foreground` (`#444450` / `#ffffff`)
- Terminal ANSI palette: the exact 16 Kitty colors
- Active border and focus accents: Hyprland active border (`#dedeea`) and inactive border (`#41414a`)
- Surfaces: Kitty `color0` (`#191920`) and subtly darkened variants

## Palette

| Role | Color |
| --- | --- |
| Background | `#111116` |
| Elevated surface | `#191920` |
| Sidebar | `#14141a` |
| Border | `#22222c` |
| Active border | `#dedeea` |
| Inactive border | `#41414a` |
| Foreground | `#e5e5eb` |
| Muted text | `#9a9aaa` |
| Subtle text / comments | `#727283` |
| Red | `#d46a75` |
| Green | `#9fc5a6` |
| Yellow | `#d8bd8b` |
| Blue | `#91a9d8` |
| Purple | `#b69bd4` |
| Cyan | `#91c6c6` |

Bright variants and all remaining ANSI colors are mapped directly from `~/.config/kitty/kitty.conf`.

## Install

From this directory, either install it as a local VS Code extension:

```bash
ln -s "$PWD" ~/.vscode/extensions/dark-glass-theme
```

Then restart VS Code and choose **Preferences: Color Theme** (`Ctrl+K Ctrl+T`) -> **Dark Glass**.

To package a VSIX instead:

```bash
npx @vscode/vsce package
code --install-extension dark-glass-theme-1.0.0.vsix
```

## Optional matching settings

To use the same font as Kitty:

```json
{
  "editor.fontFamily": "'JetBrainsMono Nerd Font', 'JetBrains Mono', monospace",
  "terminal.integrated.fontFamily": "'JetBrainsMono Nerd Font', 'JetBrains Mono', monospace"
}
```

The theme enables semantic highlighting and includes TextMate rules for JavaScript/TypeScript, Python, Rust, Go, C/C++, Java, CSS/SCSS, HTML/XML, JSON, YAML, TOML, INI, Shell, Lua, Ruby, Markdown, and diff views.
