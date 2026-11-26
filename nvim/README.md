# dotfiles-nvim

Configuration Neovim portable et modulaire.
Compatible Fedora (maison) et Debian/Scibian (boulot), sans droits sudo.

---

## Installation

Prerequis : git disponible + cle SSH configuree sur GitHub

```bash
git clone git@github.com:pda-costa/dotfiles-nvim.git ~/dotfiles-nvim
cd ~/dotfiles-nvim
chmod +x install.sh
./install.sh
source ~/.bashrc
nvim
```


Au premier lancement, lazy.nvim installe tous les plugins automatiquement.

### Mise a jour Neovim

```bash
cd ~/dotfiles-nvim
./update-nvim.sh
```

### Mise a jour des plugins

```vim
:Lazy update
```

---

## Workflow quotidien

```bash
cd ~/dotfiles-nvim && git pull
git add .
git commit -m "feat: description"
git push
```

---

## Structure

```
dotfiles-nvim/
  nvim/
    init.lua
    lazy-lock.json  (non versionne)
    after/ftplugin/markdown.lua
    lua/
      config/
        keymaps.lua
        lsp.lua
        options.lua
      plugins/
        alpha.lua
        cmp.lua
        comment.lua
        ...
      util/
        env.lua
  bin/              (AppImage non versionnee)
  install.sh
  update-nvim.sh
```

---

## Plugins

### Interface

alpha-nvim : dashboard au demarrage
lualine.nvim : barre de statut (mode, branche git, fichier, macro en cours REC @x)
neo-tree.nvim : explorateur de fichiers lateral
catppuccin : theme de couleurs
nvim-web-devicons : icones fichiers

### Navigation et Recherche

telescope.nvim : recherche fuzzy fichiers, texte, buffers, taches markdown
plenary.nvim : dependance utilitaire

### LSP et Autocompletion

nvim-lspconfig : configuration serveurs LSP
mason.nvim : gestionnaire installation serveurs LSP
mason-lspconfig.nvim : pont entre Mason et lspconfig
nvim-cmp : moteur autocompletion
LuaSnip : moteur de snippets
friendly-snippets : collection de snippets prets a l'emploi
cmp-nvim-lsp : source LSP pour nvim-cmp
cmp-buffer : source buffer pour nvim-cmp
cmp-path : source chemins fichiers pour nvim-cmp

### Syntaxe et Edition

nvim-treesitter : parsing syntaxique (highlight, indent) Python Bash Lua JS YAML Markdown
Comment.nvim : commenter/decommenter (gcc ligne, gc visuel)
nvim-ts-context-commentstring : detection bon style commentaire selon langage
none-ls.nvim : formatage et linting
indent-blankline.nvim : guides indentation visuels
treesj : split/join blocs de code

### Git

git.nvim : integration Git dans Neovim

### Markdown et Notes

render-markdown.nvim : rendu Markdown ameliore dans le buffer
zen-mode.nvim : mode focus
twilight.nvim : attenuation code hors du bloc courant

---

## Raccourcis clavier

leader = Espace

### Navigation fenetres

C-a : fenetre gauche
C-l : fenetre droite
C-j : fenetre bas
C-k : fenetre haut
leader vn : nouvelle fenetre verticale

### Terminal

leader t : terminal dans un nouvel onglet
leader nt : terminal split horizontal bas (5 lignes)
leader vt : terminal split vertical droite
Esc : quitter mode terminal vers mode normal

### Telescope

C-p : recherche fichiers
leader fg : live grep dans le contenu
leader fb : buffers ouverts
leader fo : fichiers recents
leader fh : aide Neovim
leader en : fichiers de config Neovim
leader fa : ouvrir ~/notes/todos.md
leader st : taches non faites dans tous les fichiers
leader sa : toutes les taches

### LSP

K : documentation hover
gd : aller a la definition
leader ca : actions de code

### Explorateur

C-n : toggle Neo-tree gauche

### Edition

gcc : commenter/decommenter la ligne
gc : commenter/decommenter la selection visuelle
Tab : indenter en mode visuel
S-Tab : desindenter en mode visuel
leader s : toggle correcteur orthographique

### Autocompletion

C-Space : forcer autocompletion
CR : confirmer suggestion
C-e : annuler
Up/Down : naviguer dans les suggestions
C-b / C-f : scroller la documentation

### Auto-fermeture paires

( insere ()
[ insere []
{ insere {}
" insere ""
' insere ''

---

## Langages supportes

Python, Bash, Lua, JavaScript, JSON, YAML, Markdown, Vim

---

## Notes techniques

Sans sudo : Neovim installe via AppImage dans ~/.local/bin/
lazy-lock.json non versionne : chaque machine gere ses propres versions de plugins
Symlink : ~/.config/nvim pointe vers ~/dotfiles-nvim/nvim/
