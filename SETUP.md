# Setup Guide (for an AI coding agent)

This guide recreates the macOS desktop and terminal setup from
`github.com/atasoya/dotfiles` on a new Mac. It is written so an AI agent
(Claude Code, Codex, opencode, …) can work through it step by step for its user.

**What you get:** AeroSpace tiling window manager, a SketchyBar top bar,
JankyBorders window borders, the Ghostty terminal with cursor shaders, the fish
shell with a Starship prompt, fastfetch, tmux, and a Neovim config based on
kickstart (LSPs, snacks.nvim picker/explorer, Harpoon, LazyGit, Jupyter
notebooks). SketchyBar, Neovim, tmux and Ghostty share the Card Catalogue
palette (see `sketchybar/DESIGN.md`).

---

## Rules for the agent

1. **Back up before you overwrite.** Never delete or replace an existing file in
   `~/.config` without copying it to a backup folder first (Step 2).
2. **Ask the user before** doing anything that needs `sudo` or a password,
   changing the login shell, or installing optional apps. Some steps need the
   user to click in macOS System Settings. Stop and tell them what to click.
3. **Replace the original username.** The original owner is `atasoyata`. Any
   `/Users/atasoyata/...` path has to point to the new user's home (Step 5).
4. **Don't copy secrets.** The repo has no credentials, so `gh`, `opencode`
   and similar tools have to be logged into again with the new user's own
   accounts.
5. Run each step's **Verify** command before you move on. If one fails, fix it
   or report it. Don't skip it without saying so.
6. The shell commands below are written for **bash/zsh** (the default macOS
   shell) unless a step says it's fish.

---

## Step 0: Prerequisites

```bash
xcode-select --install          # skip if already installed
# Homebrew (skip if `brew` already works):
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
```

**Verify:** `brew --version` and `git --version` both print a version.

---

## Step 1: Install packages

### Core (required)

```bash
brew tap nikitabobko/tap
brew tap FelixKratz/formulae

brew install --cask aerospace ghostty font-hack-nerd-font font-jetbrains-mono-nerd-font font-blex-mono-nerd-font font-fira-sans font-sf-pro
brew install sketchybar borders fish starship fastfetch tmux neovim \
             git lazygit ripgrep fd node tree-sitter-cli btop gh imagemagick
```

### SketchyBar app icon font (required for the workspace icons)

```bash
curl -L https://github.com/kvndrsslr/sketchybar-app-font/releases/latest/download/sketchybar-app-font.ttf \
  -o ~/Library/Fonts/sketchybar-app-font.ttf
```

### Optional (ask the user which ones they want)

| Tool | Used by | Install |
|---|---|---|
| whisper.cpp + ffmpeg | fish `transcribe` function | `brew install whisper.cpp ffmpeg`, then download `ggml-medium.bin` to `~/.local/share/whisper/` |
| mise | runtime/version manager (used in `config.fish`) | `curl https://mise.run \| sh` |
| go, rust, zig, uv | language toolchains | `brew install go rust zig uv` |
| opencode | AI coding agent | `brew install anomalyco/tap/opencode` |
| carbonara | RSS reader (`carbonara/config.json`) | `brew tap atasoya/carbonara`, then install it from that tap |
| Raycast | launcher (config not in repo) | `brew install --cask raycast` |

**Verify:** `which aerospace sketchybar borders fish starship nvim` prints a
path for each one.

---

## Step 2: Get the dotfiles and back up the existing config

```bash
git clone https://github.com/atasoya/dotfiles.git ~/dotfiles

BACKUP=~/.config-backup-$(date +%Y%m%d-%H%M%S)
mkdir -p "$BACKUP"
for d in aerospace btop fastfetch fish ghostty nvim sketchybar tmux starship.toml; do
  [ -e ~/.config/$d ] && mv ~/.config/$d "$BACKUP"/
done
echo "Backup is in $BACKUP"
```

> Skip `gh` and `opencode` here. Their folders may hold the user's own login
> data. Copy them only if the user asks.

---

## Step 3: Link the configs into `~/.config`

Symlinks let `git pull` in `~/dotfiles` update the setup later.

```bash
mkdir -p ~/.config
for d in aerospace btop fastfetch fish ghostty nvim sketchybar tmux starship.toml; do
  ln -s ~/dotfiles/$d ~/.config/$d
done
```

**Verify:** `ls -la ~/.config` shows each entry pointing into `~/dotfiles`.

---

## Step 4: Ghostty (terminal)

Ghostty on macOS also reads a second config file at
`~/Library/Application Support/com.mitchellh.ghostty/config`. That file
switches on the cursor shaders, and it needs **absolute paths**:

```bash
GCONF="$HOME/Library/Application Support/com.mitchellh.ghostty/config"
mkdir -p "$(dirname "$GCONF")"
cat > "$GCONF" <<EOF
font-family = BlexMono Nerd Font Mono
theme = Rose Pine
custom-shader = $HOME/.config/ghostty/shaders/cursor_warp.glsl
custom-shader = $HOME/.config/ghostty/shaders/ripple_cursor.glsl
custom-shader = $HOME/.config/ghostty/shaders/cursor_tail.glsl
custom-shader-animation = always
EOF
```

**Verify:** run `ghostty +show-config | grep -E "theme|shader"` (or open
Ghostty, which should show the oak-and-manila Card Catalogue colors and an animated cursor trail).

---

## Step 5: fish shell

1. **Fix the hard-coded paths** in `~/.config/fish/config.fish`. Line 11 has
   `/Users/atasoyata/...` paths:

   ```bash
   sed -i '' "s#/Users/atasoyata#$HOME#g" ~/.config/fish/config.fish
   ```

   That line also pins Node `v22.21.0` from nvm.fish. If the user has a
   different Node version, remove that entry or change the version. If mise
   was not installed, comment out the `mise activate` line. If Zig/ZVM is not
   used, the ZVM lines can stay, since they only add to PATH.

2. **Delete `fish/fish_variables`** from the linked copy. It stores the
   original machine's state, and fish rebuilds it:

   ```bash
   rm ~/dotfiles/fish/fish_variables
   ```

3. **Make fish the default shell.** Ask the user first, because it needs
   their password:

   ```bash
   echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells
   chsh -s /opt/homebrew/bin/fish
   ```

4. **Install the fish plugins.** Run this inside fish:

   ```fish
   curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher update
   ```

   This installs `fisher` and `nvm.fish` from `fish_plugins`. Then
   `nvm install 22` (or the user's preferred version).

**Custom commands:**
- `j code` / `j dot` / `j home`: jump to `~/Code`, `~/.config`, `~`
- `scrap <name>`: makes and enters a throwaway folder in `~/Scrap/`
- `transcribe video.mp4`: video to text with whisper.cpp (optional deps)
- `Ctrl+E`: edit the current command in Neovim

**Verify:** open a new Ghostty window. It should show the fastfetch logo and
the orange/brown Gruvbox Starship prompt with no errors.

---

## Step 6: Neovim

The config expects a dedicated Python virtualenv for Jupyter/Molten support at
`~/.local/share/nvim-python`:

```bash
python3 -m venv ~/.local/share/nvim-python
~/.local/share/nvim-python/bin/pip install pynvim jupyter_client ipykernel jupytext nbformat
```

Then start Neovim once so lazy.nvim installs every plugin, and Mason installs
the LSPs (pyright, gopls, clangd, rust_analyzer, ts_ls, lua_ls, svelte,
ruby_lsp, tailwindcss):

```bash
nvim --headless "+Lazy! sync" +qa
nvim   # then run :UpdateRemotePlugins and :checkhealth, and quit
```

Language servers whose toolchain is missing (Go, Rust, Ruby) can fail to
install. That's fine if the user doesn't use those languages.

**Key bindings worth knowing** (leader = Space): `<leader>sf` / `<leader>sg`
find files / grep, `<leader>e` explorer, `<leader>gg` LazyGit,
`<leader>a` / `Ctrl+E` Harpoon add / menu, `<leader>1-4` Harpoon files,
`<leader>mp` Markdown preview, `<leader>j…` Jupyter commands.

**Verify:** `nvim` opens the index-card dashboard in the Card Catalogue colors, and
`:checkhealth` has no errors in the `lazy` and `provider.python` sections.

---

## Step 7: AeroSpace + SketchyBar + borders (the desktop)

AeroSpace reads `~/.config/aerospace/aerospace.toml`. On startup it runs
`borders` and `sketchybar`, so you don't need to start those yourself.

1. **Ask the user** to change these macOS settings (the agent can't click them):
   - *System Settings → Control Center → Automatically hide and show the menu
     bar → **Always*** (SketchyBar replaces the menu bar).
   - *System Settings → Desktop & Dock → Mission Control → Displays have
     separate Spaces*: **off** is recommended for AeroSpace.
2. Start AeroSpace: `open -a AeroSpace`. **Ask the user** to grant
   **Accessibility** permission when macOS asks (*System Settings → Privacy &
   Security → Accessibility → AeroSpace*).
3. Make the SketchyBar scripts executable:

   ```bash
   chmod +x ~/.config/sketchybar/sketchybarrc ~/.config/sketchybar/plugins/*.sh ~/.config/sketchybar/items/*.sh
   ```

4. Reload: `aerospace reload-config && sketchybar --reload`

**Keyboard shortcuts** (the original owner uses a Turkish Q keyboard, so a
few are non-standard; tell the user they can change them in `aerospace.toml`):

| Keys | Action |
|---|---|
| `Alt + H/J/K/L` | focus window left/down/up/right |
| `Alt + Shift + H/J/K/L` | move window |
| `Alt + Shift + 1…5` | go to workspace 1–5 |
| `Alt + Shift + C` | go to workspace 6 (AI) |
| `Cmd + Alt + Shift + 1…5 / C` | move window to workspace |
| `Alt + Tab` | previous workspace |
| `Alt + /` and `Alt + ,` | tiles / accordion layout |
| `Alt + Shift + Space` | toggle floating |
| `Alt + Shift + ;` | service mode (`Esc` reloads config, `R` resets layout) |

Workspace meaning (icons on the bar): 1 Coding, 2 Browser, 3 Study,
4 Entertainment, 5 Misc, 6 AI.

**Verify:** a dark bar is at the top with the Apple logo, workspaces 1–6 and
battery + clock on the right. Switching workspaces turns the active number
yellow, and focused windows have a light border.

---

## Step 8: Small extras

- **tmux:** already linked (`~/.config/tmux/tmux.conf`, read automatically).
  Its default shell is `fish`, colors are Card Catalogue. Start it with `tmux`.
  Prefix is `Ctrl+b`. `Ctrl+g` locks/unlocks keys, `Ctrl+p/t/h/n/s/o` open the
  pane/tab/move/resize/scroll/session modes. Reload with `prefix r`.
- **btop:** already linked. Start it with `btop`.
- **gh:** `gh auth login` with the user's own account.
- **opencode (optional):** the repo config uses the `oh-my-openagent` plugin
  with OpenAI models. Copy `~/dotfiles/opencode/opencode.jsonc` and
  `oh-my-openagent.json` to `~/.config/opencode/` only if the user wants it,
  then run `opencode auth login`. Change the models if they use a different
  provider.
- **Wallpaper:** `~/dotfiles/desktop.png` is a screenshot of the finished
  setup, for comparison (it isn't a wallpaper).

---

## Final checklist

- [ ] Ghostty opens fish, showing fastfetch and the Starship prompt
- [ ] `nvim` opens the dashboard, and plugins/LSPs are installed
- [ ] SketchyBar shows at the top and the macOS menu bar is hidden
- [ ] AeroSpace tiles windows and the `Alt` shortcuts work
- [ ] Window borders show on the focused window
- [ ] The backup folder from Step 2 is reported to the user

Finish by telling the user what was installed, what was skipped, and where
the backup is.
