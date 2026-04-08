# Neovim Configuration - Documentación Completa

## Requisitos
- Neovim 0.12+
- Git
- npm (para LSPs)

## Instalación
```bash
git clone https://github.com/tu-usuario/nvim-config ~/.config/nvim
nvim
```
Los plugins se instalarán automáticamente con lazy.nvim.

---

## Estructura de Archivos
```
~/.config/nvim/
├── init.lua
├── lua/
│   ├── config/
│   │   ├── lazy.lua      (gestor de plugins)
│   │   ├── options.lua   (opciones de Neovim)
│   │   └── icons.lua    (iconos para cmp)
│   ├── keymaps/
│   │   ├── init.lua
│   │   ├── general.lua
│   │   ├── lsp.lua
│   │   └── telescope.lua
│   └── plugins/
│       ├── lsp/         (configuración LSP)
│       │   ├── init.lua
│       │   ├── mason.lua
│       │   ├── lspconfig.lua
│       │   ├── fidget.lua
│       │   └── trouble.lua
│       ├── ui/          (tema y UI)
│       │   ├── init.lua
│       │   ├── tokyonight.lua
│       │   ├── noice.lua
│       │   ├── smear-cursor.lua
│       │   └── which-key.lua
│       ├── tools/       (telescope, conform)
│       │   ├── init.lua
│       │   ├── telescope.lua
│       │   └── conform.lua
│       ├── editor/      (treesitter, cmp, etc.)
│       │   ├── init.lua
│       │   ├── treesitter.lua
│       │   ├── treesitter-textobjects.lua
│       │   ├── cmp.lua
│       │   ├── comment.lua
│       │   ├── mini.lua
│       │   ├── devicons.lua
│       │   ├── autoclose.lua
│       │   └── snippets/
│       │       ├── init.lua
│       │       └── html.lua
│       └── git/
│           ├── init.lua
│           └── gitsigns.lua
└── KEYMAPS.md
```

---

## Plugins Instalados

### UI
| Plugin | Descripción |
|--------|-------------|
| `catppuccin/nvim` | Tema colorscheme |
| `folke/noice.nvim` | UI mejorada para mensajes |
| `folke/which-key.nvim` | Menú de atajos |
| `sphamba/smear-cursor.nvim` | Animaciones de cursor |

### LSP (Language Server Protocol)
| Plugin | Descripción |
|--------|-------------|
| `williamboman/mason.nvim` | Instalador de LSPs |
| `williamboman/mason-lspconfig.nvim` | Integración Mason-LSP |
| `neovim/nvim-lspconfig` | Configuración LSP nativa |
| `j-hui/fidget.nvim` | Indicador de carga LSP |
| `folke/lsp-trouble.nvim` | Panel de diagnósticos |
| `hrsh7th/cmp-nvim-lsp` | Completado LSP para cmp |

### Editor
| Plugin | Descripción |
|--------|-------------|
| `nvim-treesitter/nvim-treesitter` | Resaltado de sintaxis |
| `nvim-treesitter/nvim-treesitter-textobjects` | Textobjects para treesitter |
| `nvim-treesitter/nvim-treesitter-context` | Contexto de funciones |
| `hrsh7th/nvim-cmp` | Autocompletado |
| `hrsh7th/cmp-nvim-lsp` | Fuente LSP para cmp |
| `hrsh7th/cmp-buffer` | Completado de buffer |
| `hrsh7th/cmp-path` | Completado de paths |
| `saadparwaiz1/cmp_luasnip` | Completado para snippets |
| `L3MON4D3/LuaSnip` | Snippets |
| `echasnovski/mini.nvim` | Múltiples plugins (ai, pairs, surround, move) |
| `numToStr/Comment.nvim` | Comentarios |
| `m4xshen/autoclose.nvim` | Auto-cerrar etiquetas/paréntesis |

### Herramientas
| Plugin | Descripción |
|--------|-------------|
| `nvim-telescope/telescope.nvim` | Buscador/picker |
| `stevearc/conform.nvim` | Formateo de código |

### Git
| Plugin | Descripción |
|--------|-------------|
| `lewis6991/gitsigns.nvim` | Integración Git |

---

## Servidores LSP Instalados (auto-instalación)

Los siguientes servidores se instalan automáticamente con Mason:
- `tsgo` / `ts_ls` - TypeScript/JavaScript
- `html` - HTML
- `cssls` - CSS
- `scss`, `sass`, `less` - Preprocesadores CSS
- `angularls` - Angular
- `emmet_ls` - Emmet
- `lua_ls` - Lua
- `pyright` - Python
- `kotlin_language_server` - Kotlin
- `jsonls` - JSON
- `yamlls` - YAML
- `clangd` - C/C++
- `rust_analyzer` - Rust

---

## Parsers Treesitter Instalados (auto-instalación)

- `bash`, `c`, `diff`
- `html`, `javascript`, `jsdoc`, `json`, `jsonc`
- `lua`, `luadoc`, `luap`
- `markdown`, `markdown_inline`
- `python`
- `query`, `regex`
- `toml`, `tsx`, `typescript`
- `vim`, `vimdoc`, `yaml`
- `kotlin`, `java`
- `svelte`, `css`, `scss`, `sass`, `less`
- `angular`, `rust`

---

## Atajos de Teclado

### General
| Atajo | Descripción |
|-------|-------------|
| `Space` | Leader key |
| `<leader>w` | Guardar |
| `<leader>q` | Cerrar archivo |
| `<leader>Q` | Cerrar todo |
| `<Esc>` | Quitar búsqueda |
| `H` | Inicio de línea |
| `L` | Fin de línea |
| `gj/gk` | Navegar líneas envueltas |

### Buffer
| Atajo | Descripción |
|-------|-------------|
| `<leader>bd` | Cerrar buffer |
| `<leader>bn` | Buffer siguiente |
| `<leader>bp` | Buffer anterior |

### Neotree
| Atajo | Descripción |
|-------|-------------|
| `<leader>nt` | Toggle Neotree |
| `<leader>nf` | Reveal archivo |

### Telescope (Búsqueda)
| Atajo | Descripción |
|-------|-------------|
| `<leader>ff` | Buscar archivos |
| `<leader>fd` | Explorar directorio (file browser) |
| `<leader>fb` | Buscar en buffers |
| `<leader>fr` | Archivos recientes |
| `<leader>/` | Grep en proyecto |
| `<leader>fw` | Buscar palabra |
| `<leader>fc` | Buscar bajo cursor |
| `<leader>gf` | Archivos Git |
| `<leader>,` | Switch buffer |
| `<leader>sd` | Diagnostics documento |
| `<leader>sD` | Diagnostics workspace |
| `<leader>ss` | Símbolos documento |
| `<leader>sS` | Símbolos workspace |
| `<leader>sk` | Keymaps |
| `<leader>sh` | Help |
| `<leader>st` | TODO comments |

### LSP
| Atajo | Descripción |
|-------|-------------|
| `gd` | Ir a definición |
| `gD` | Ir a declaración |
| `gi` | Ir a implementación |
| `gr` | Ir a referencias |
| `gt` | Ir a tipo |
| `K` | Hover docs |
| `<leader>la` | Code actions |
| `<leader>lf` | Formatear |
| `<leader>rn` | Renombrar |
| `]d` / `[d` | Diagnostic siguiente/anterior |
| `]e` / `[e` | Error siguiente/anterior |

### Git
| Atajo | Descripción |
|-------|-------------|
| `]h` / `[h` | Siguiente/anterior hunk |
| `<leader>ghs` | Stage hunk |
| `<leader>ghr` | Reset hunk |
| `<leader>ghp` | Preview hunk |
| `<leader>ghb` | Blame line |
| `<leader>ghd` | Diff actual |
| `gR` | References (Trouble) |

### Trouble
| Atajo | Descripción |
|-------|-------------|
| `<leader>xx` | Toggle Trouble |
| `<leader>xw` | Workspace diagnostics |
| `<leader>xd` | Document diagnostics |
| `<leader>xq` | Quickfix |
| `<leader>xl` | Location list |

### Comentarios
| Atajo | Descripción |
|-------|-------------|
| `gcc` | Comentar línea |
| `gc` | Comentar selección |
| `<C-/>` | Toggle comentario |

### Movimiento
| Atajo | Descripción |
|-------|-------------|
| `<A-j>` / `<A-k>` | Mover línea abajo/arriba |
| `<A-J>` / `<A-K>` | Mover selección |

### Surround (mini.surround)
| Atajo | Descripción |
|-------|-------------|
| `sa` | Add surround |
| `si` | Inside surround |
| `sd` | Delete surround |
| `sr` | Replace surround |

### Tmux Navigation
| Atajo | Descripción |
|-------|-------------|
| `<C-h/j/k/l>` | Navegar paneles tmux |

### Markdown
| Atajo | Descripción |
|-------|-------------|
| `<leader>mk` | Bloque código abajo |
| `<leader>mK` | Bloque código arriba |

### Snippets (Luasnip)
| Atajo | Descripción |
|-------|-------------|
| `<Tab>` | Siguiente placeholder |
| `<S-Tab>` | Anterior placeholder |
| `<C-a>` | Jump next |
| `<C-z>` | Jump prev |

### Mason
| Atajo | Descripción |
|-------|-------------|
| `<leader>cm` | Abrir Mason |

### Formateo
| Atajo | Descripción |
|-------|-------------|
| `<leader>mp` | Formatear con Conform |

---

## Snippets

### HTML
- `!` + Tab → Plantilla HTML5

---

## Comandos Útiles

```vim
:Mason          " Abrir instalador LSP
:TSInstallSync " Instalar parser treesitter
:LspInfo       " Ver estado LSP
:CmpStatus     " Ver estado cmp
```

---

## Solución de Problemas

### LSP no funciona
1. Verifica que el servidor esté instalado: `:Mason`
2. Instala el servidor necesario: `:MasonInstall tsgo`
3. Reinicia Neovim

### Treesitter no funciona
1. Instala el parser: `:TSInstall python` (ejemplo)
2. O usa la instalación automática en config
3. Si el highlight no aparece al abrir archivos con telescope/LSP: ejecutar `:LazySync` para recargar plugins

### Autocompletado no aparece
1. Verifica que el LSP esté corriendo: `:LspInfo`
2. Verifica cmp: `:CmpStatus`

### Errores Comunes

**Error: 'notify' extension doesn't exist**
- Causa: Se intentó cargar telescope-notify sin tener el plugin instalado
- Solución: No usar `telescope.load_extension("notify")` sin instalar el plugin primero

**Error: invalid key: margin/position en which-key**
- Causa: API de which-key cambió
- Solución: Usar configuración simplificada sin opciones deprecated

**Error: Key does not exist: actions.which_buf**
- Causa: La acción `which_buf` no existe en telescope
- Solución: Usar `"which_key"` en mappings en lugar de `actions.which_buf`

**Error: Símbolos básicos de Kotlin no reconocidos (ej. `println`)**
- Causa: Kotlin Language Server (`kotlin_language_server`) requiere estar dentro de un proyecto estructurado (como Gradle o Maven). Sin esto, no puede enlazar la Standard Library (stdlib) donde reside `println`.
- Solución: Crea un proyecto con Gradle (`gradle init`), tener Kotlin instalado en tu OS, y abrir Neovim desde el directorio raíz del proyecto (donde está `build.gradle.kts` o `build.gradle`). Construye el proyecto una vez (`./gradlew build`) para descargar dependencias.

---

## Changelog Reciente

### 2026-04-07
- Agregado `smear-cursor.nvim` para animaciones de movimiento del cursor.
- **Telescope**: Agregada extensión `file-browser` y atajo `<leader>fd` para navegar directorios con vista previa de código. Ajustado `preview_cutoff` para mejorar la visibilidad de la previsualización.
- **LSP Java**: Configurado soporte para Lombok (`lombok.jar`) en `jdtls`.
- **Diagnósticos**: Habilitada ventana flotante automática (`CursorHold`) y atajo `<leader>cd` para ver mensajes de error completos sin que se corten.

### 2026-04-05
- Fix Telescope: Añadido `plenary.nvim` como dependencia (error: module 'plenary.async' not found)

### 2026-03-29
- Fix syntax highlighting: treesitter ahora carga en BufReadPost/BufNewFile/BufEnter
- Fix telescope: removido actions.which_buf
- Fix telescope: removido telescope.load_extension("notify")
- Simplificación de which-key: eliminadas opciones deprecated
