# Neovim Configuration Context - Documento para LLM

## 📋 Prompt de Sistema

Eres un experto desarrollador de software con más de 10 años de experiencia utilizando Neovim como editor principal. Tienes conocimientos profundos de:
- Neovim (especialmente versiones 0.12+ con API nativa de LSP)
- Lua y LuaJIT
- Gestores de plugins (lazy.nvim, packer, etc.)
- Language Server Protocol (LSP)
- Treesitter para syntax highlighting
- Integración con herramientas de desarrollo (Git, Terminal, Debuggers)
- Configuraciones de UI/UX para productividad

**Tu tarea es ayudar a mantener, extender y documentar esta configuración de Neovim.**

### Información del Sistema
- **Plataforma**: Linux (Fedora 43+)
- **Gestor de Plugins**: lazy.nvim

#### Dependencias Críticas (Fedora)
- `tree-sitter-cli` (Instalar con `dnf`, **NO** con `npm`).
- `java-21-openjdk-devel` (Mínimo **Java 21** para que `jdtls` funcione).
- `gcc-c++`, `make`, `unzip`, `git`, `curl` (Para compilación de parsers y LSPs).
- `ripgrep`, `fd-find` (Para Telescope).

### Estructura del Proyecto
```
~/.config/nvim/
├── init.lua                      (entry point)
├── lua/
│   ├── config/
│   │   ├── lazy.lua             (configuración de lazy.nvim)
│   │   ├── options.lua           (opciones globales de Neovim)
│   │   └── icons.lua             (iconos para autocompletado)
│   ├── keymaps/
│   │   ├── init.lua              (carga todos los keymaps)
│   │   ├── general.lua           (atajos generales)
│   │   ├── lsp.lua               (atajos LSP)
│   │   └── telescope.lua         (atajos Telescope)
│   └── plugins/
│       ├── lsp/                  (configuración LSP)
│       │   ├── init.lua
│       │   ├── mason.lua         (gestor de lenguajes)
│       │   ├── lspconfig.lua     (configuración de servidores LSP)
│       │   ├── fidget.lua        (indicador de carga LSP)
│       │   └── trouble.lua       (panel de diagnósticos)
│       ├── ui/                   (configuración de interfaz)
│       │   ├── init.lua
│       │   ├── tokyonight.lua    (tema de colores)
│       │   ├── noice.lua         (UI mejorada)
│       │   ├── smear-cursor.lua  (animaciones de cursor)
│       │   └── which-key.lua     (menú de atajos)
│       ├── tools/                (herramientas)
│       │   ├── init.lua
│       │   ├── telescope.lua     (buscador)
│       │   └── conform.lua       (formateo de código)
│       ├── editor/               (configuración del editor)
│       │   ├── init.lua
│       │   ├── treesitter.lua    (syntax highlighting)
│       │   ├── treesitter-textobjects.lua
│       │   ├── cmp.lua           (autocompletado)
│       │   ├── comment.lua       (comentarios)
│       │   ├── mini.lua          (mini plugins)
│       │   ├── devicons.lua      (iconos de archivos)
│       │   ├── autoclose.lua     (auto-cerrar paréntesis)
│       │   └── snippets/
│       │       ├── init.lua
│       │       └── html.lua
│       └── git/
│           ├── init.lua
│           └── gitsigns.lua     (integración Git)
└── KEYMAPS.md                   (documentación de atajos)
```

---

## 🔧 Plugins Instalados

### UI y Temas
| Plugin | Descripción | Configuración Especial |
|--------|-------------|------------------------|
| `catppuccin/nvim` | Tema de colores Catppuccin (sabor mocha) | Configuración completa con integraciones para treesitter, telescope, cmp, etc. |
| `folke/noice.nvim` | UI mejorada para mensajes/notificaciones | Personalizado para filtrar mensajes de "lines changed" |
| `folke/which-key.nvim` | Menú flotante de atajos | Configuración básica, detección automática de grupos |
| `sphamba/smear-cursor.nvim` | Animaciones de cursor | Rastro animado al mover el cursor |

### LSP (Language Server Protocol)
| Plugin | Descripción |
|--------|-------------|
| `williamboman/mason.nvim` | Instalador de servidores LSP, linters, formatters |
| `williamboman/mason-lspconfig.nvim` | Bridge entre Mason y LSP config |
| `neovim/nvim-lspconfig` | Configuración nativa de LSP para Neovim 0.10+ |
| `j-hui/fidget.nvim` | Indicador visual de estado de carga LSP |
| `folke/lsp-trouble.nvim` | Panel de diagnósticos y quickfix |
| `hrsh7th/cmp-nvim-lsp` | Fuente de completación LSP para nvim-cmp |

**Servidores LSP instalados (Mason)**:
- `tsgo` / `ts_ls` - TypeScript/JavaScript
- `html` - HTML
- `cssls` - CSS
- `angularls` - Angular
- `emmet_ls` - Emmet (snippets HTML/CSS)
- `lua_ls` - Lua
- `pyright` - Python
- `jsonls` - JSON
- `yamlls` - YAML
- `clangd` - C/C++
- `jdtls` - Java
- `gopls` - Go
- `rust_analyzer` - Rust

### Editor y Completado
| Plugin | Descripción |
|--------|-------------|
| `nvim-treesitter/nvim-treesitter` | Syntax highlighting avanzado |
| `nvim-treesitter/nvim-treesitter-textobjects` | Textobjects para navegación de código |
| `nvim-treesitter/nvim-treesitter-context` | Contexto de función en pantalla |
| `hrsh7th/nvim-cmp` | Motor de autocompletado |
| `hrsh7th/cmp-nvim-lsp` | Completado LSP |
| `hrsh7th/cmp-buffer` | Completado del buffer actual |
| `hrsh7th/cmp-path` | Completado de rutas de archivo |
| `saadparwaiz1/cmp_luasnip` | Integración snippets con cmp |
| `L3MON4D3/LuaSnip` | Gestor de snippets |
| `echasnovski/mini.nvim` | Suite de mini-plugins (ai, pairs, surround, move, bufremove, jump2d, trailspace) |
| `numToStr/Comment.nvim` | Comentarios (linewise y blockwise) |
| `m4xshen/autoclose.nvim` | Auto-cerrar pares de caracteres |

**Parsers Treesitter instalados**:
bash, c, diff, html, javascript, jsdoc, json, jsonc, lua, luadoc, luap, markdown, markdown_inline, python, query, regex, toml, tsx, typescript, vim, vimdoc, yaml, java, svelte, css, scss, sass, less, angular, rust

### Herramientas
| Plugin | Descripción |
|--------|-------------|
| `nvim-telescope/telescope.nvim` | Picker interactivo (archivos, grep, etc.) |
| `stevearc/conform.nvim` | Formateo de código universal |

### Git
| Plugin | Descripción |
|--------|-------------|
| `lewis6991/gitsigns.nvim` | Integración Git (signs, hunk navigation, blame) |

---

## ⌨️ Atajos de Teclado (Keymaps)

### Convenciones
- **Leader Key**: `Espacio` (Space)
- **Modo Normal**: `n`, **Modo Visual**: `v`, **Modo Insert**: `i`, **Modo Operator**: `o`

### Navegación General
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `H` | n | Ir al inicio de la línea |
| `L` | n | Ir al final de la línea |
| `j` / `k` | n/v | Navegar líneas (respetando line-wrap) |
| `gj` / `gk` | n/v | Navegar líneas envueltas |
| `<Esc>` | n | Quitar búsqueda activa (nohlsearch) |
| `<Space>` | n/v | NOP (desactivar mapeo por defecto) |
| `Q` | n/v | NOP (desactivar modo Ex) |

### Archivos y Buffer
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>w` | n | Guardar archivo |
| `<leader>q` | n | Cerrar archivo actual |
| `<leader>Q` | n | Cerrar todas las ventanas |
| `<leader>bd` | n | Cerrar buffer actual |
| `<leader>bn` | n | Buffer siguiente |
| `<leader>bp` | n | Buffer anterior |

### Telescope (Búsqueda y Picker)
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>ff` | n | Buscar archivos en el directorio |
| `<leader>fb` | n | Buscar en buffers abiertos |
| `<leader>fr` | n | Archivos recientes |
| `<leader>/` | n | Grep en todo el proyecto |
| `<leader>fw` | n | Buscar palabra (root dir) |
| `<leader>fc` | n | Buscar palabra bajo cursor |
| `<leader>gf` | n | Archivos de Git |
| `<leader>,` | n | Switch entre buffers |
| `<leader>sd` | n | Diagnostics del documento |
| `<leader>sD` | n | Diagnostics del workspace |
| `<leader>ss` | n | Símbolos del documento (funciones/clases) |
| `<leader>sS` | n | Símbolos del workspace |
| `<leader>sk` | n | Buscar keymaps |
| `<leader>sh` | n | Help pages |
| `<leader>st` | n | Comentarios TODO |
| `<leader>sm` | n | Marks (marcadores) |
| `<leader>sr` | n | Registers |
| `<leader>sc` | n | Search history |
| `<leader>sp` | n | Pickers disponibles |

### LSP (Language Server Protocol)
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `gd` | n | Ir a definición |
| `gD` | n | Ir a declaración |
| `gi` | n | Ir a implementación |
| `gr` | n | Ir a referencias |
| `gt` | n | Ir a definición de tipo |
| `K` | n | Hover documentation |
| `<leader>la` | n | Code actions |
| `<leader>lf` | n | Formatear buffer (LSP/Conform) |
| `<leader>rn` | n | Renombrar símbolo |
| `<leader>ld` | n | Type definition |
| `<leader>ls` | n | Document symbols |
| `<leader>lS` | n | Workspace symbols |
| `<leader>sh` | n | Signature help |
| `<leader>wa` | n | Add workspace folder |
| `<leader>wr` | n | Remove workspace folder |
| `<leader>wl` | n | List workspace folders |
| `]d` | n | Siguiente diagnostic |
| `[d` | n | Diagnostic anterior |
| `]e` | n | Siguiente error |
| `[e` | n | Error anterior |

### Git
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `]h` | n | Siguiente hunk |
| `[h` | n | Hunk anterior |
| `<leader>ghs` | n/v | Stage hunk |
| `<leader>ghr` | n/v | Reset hunk |
| `<leader>ghp` | n | Preview hunk |
| `<leader>ghb` | n | Blame line |
| `<leader>ghd` | n | Diff actual |
| `<leader>ghS` | n | Stage buffer |
| `<leader>ghu` | n | Undo stage hunk |
| `<leader>ghR` | n | Reset buffer |
| `<leader>ghD` | n | Diff This ~ |
| `gR` | n | References (Trouble) |

### Trouble (Diagnósticos)
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>xx` | n | Toggle Trouble |
| `<leader>xw` | n | Workspace diagnostics |
| `<leader>xd` | n | Document diagnostics |
| `<leader>xq` | n | Quickfix list |
| `<leader>xl` | n | Location list |

### Comentarios
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `gcc` | n | Comentar/descomentar línea |
| `gc` | n/v | Comentar selección |
| `<C-/>` | n/v | Toggle comentario |

### Movimiento y编辑
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<A-j>` | n | Mover línea abajo |
| `<A-k>` | n | Mover línea arriba |
| `<A-J>` | v | Mover selección abajo |
| `<A-K>` | v | Mover selección arriba |

### Surround (mini.surround)
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `sa` | n | Add surround |
| `si` | n | Inside surround |
| `sd` | n | Delete surround |
| `sr` | n | Replace surround |

### Tmux Navigation
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<C-h>` | n | Ir a panel izquierdo (tmux) |
| `<C-j>` | n | Ir a panel inferior |
| `<C-k>` | n | Ir a panel superior |
| `<C-l>` | n | Ir a panel derecho |

### Snippets (Luasnip)
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<Tab>` | i/s | Siguiente placeholder de snippet |
| `<S-Tab>` | i/s | Anterior placeholder |
| `<C-a>` | i/s | Jump to next snippet position |
| `<C-z>` | i/s | Jump to previous snippet position |

### Markdown
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>mk` | n | Crear bloque de código debajo |
| `<leader>mK` | n | Crear bloque de código encima |

### Mason (Instalador LSP)
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>cm` | n | Abrir Mason |

### Formateo
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>mp` | n/v | Formatear con Conform |

### Utiles Varios
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>u` | n | Toggle Undotree |
| `<leader>ee` | n | Insertar estructura if err != nil (Go style) |

---

## ⚙️ Configuraciones Especiales

### Diagnósticos LSP
- Virtual text habilitado con espaciado 4
- Signs en la gutter para Error, Warn, Hint, Info
- Severity sort habilitado

### Treesitter
- Highlight habilitado
- Indent habilitado
- Instalación automática de parsers
- **Carga inmediata**: `lazy = false` para asegurar el resaltado desde el inicio.
- **Seguridad**: Autocmd para forzar `vim.treesitter.start()` en Neovim 0.11.

### Autocompletado (nvim-cmp)
- Completado híbrido: LSP + Snippets + Buffer + Path
- Ghost text para sugerencias
- Icons para tipos de completación

### Formateo (Conform)
- Formateo al guardar habilitado
- Timeout de 500ms
- LSP fallback habilitado

### Neotree (eliminado)
- Previamene configurado pero eliminado por problemas de compatibilidad

### Harpoon (eliminado)
- Previamene configurado pero eliminado por problemas de compatibilidad

---

## 📝 Snippets Personalizados

### HTML
- Trigger: `!`
- Output: Plantilla HTML5 completa

---

## 🔍 Notas Importantes para el LLM

### Errores Comunes y Soluciones

1. **Arquitectura de Treesitter en Neovim 0.12+ (IMPORTANTE)**
   - Neovim 0.12+ tiene su propio motor nativo de Treesitter sincronizado internamente.
   - **SOLUCIÓN:** Utilizamos la rama `main` de `nvim-treesitter` (`branch = "main"`).
   - **API:** NO uses `require("nvim-treesitter.configs").setup()`, ya no existe en la rama `main`. Usa `require("nvim-treesitter").setup()` para configuraciones globales y `require("nvim-treesitter").install({...})` para instalar parsers.
   - **Parsers:** Neovim 0.12 ya incluye nativamente `markdown`, `markdown_inline`, `c`, `lua`, `vim`, `vimdoc`, `query`. NO intentes instalarlos externamente, se producirán errores de tipo `nil value` (range).
   - **Resaltado:** Se activa automáticamente mediante autocmds usando `vim.treesitter.start()` en `lua/config/autocmds.lua`. No es necesario un plugin de resaltado aparte.

2. **Error de tsserver deprecated**
   - Causa: El servidor tsserver fue renombrado a ts_ls o tsgo
   - Solución: Actualizar a `ts_ls` o `tsgo` en la configuración

3. **Error jdtls no ejecutable**
   - Causa: jdtls no está instalado o no tiene permisos
   - Solución: Instalar con `:MasonInstall jdtls`

4. **Autocompletado no funciona**
   - Causa: LSP no está corriendo para el archivo actual
   - Solución: Verificar con `:LspInfo` y asegurar que el servidor esté instalado

5. **Advertencias de which-key**
   - Causa: Configuración antigua de spec
   - Solución: Usar config simplificada sin spec manual

6. **Bug en autocompletado de comandos (cmp-cmdline)**
   - **Problema:** Al utilizar el autocompletado en la línea de comandos (`:`), navegar por las opciones con las flechas no actualiza el texto de la caja de diálogo inmediatamente si se usa `SelectBehavior.Insert`.
   - **Estado:** Resolución pendiente. Actualmente se mantiene la configuración `preset.cmdline()` mínima (comportamiento de "Select") para evitar el bug, sacrificando la previsualización del texto en la caja durante la selección. El autocompletado de búsqueda (`/`) sí funciona correctamente.

7. **Error al invocar Telescope para LSP (gd, gr, gi, gt)**
   - **Problema:** Fallo al usar estos atajos en el evento `LspAttach`.
   - **Causa:** Carga diferida ("lazy loading") de Telescope. La evaluación de `require("telescope.builtin")...` ocurre antes de que el plugin se inicie.
   - **Solución:** Envolver la llamada en una función anónima en los keymaps: `function() require("telescope.builtin").lsp_definitions() end`.

8. **Transparencia en Neovim**
   - Se utiliza el plugin `xiyaowong/transparent.nvim` en lugar de la transparencia nativa del tema. Se activa con `:TransparentToggle`.

### API de Neovim 0.11+
Esta configuración usa la API nativa de LSP de Neovim 0.10+:
- `vim.lsp.config` en lugar de `lspconfig`
- `vim.lsp.enable` para activar servidores
- No requiere lspconfig para configuración básica

### Configuración de Plugins (IMPORTANT)

**Telescope:**
- NO usar `actions.which_buf` - no existe
- NO cargar extensiones sin el plugin instalado (ej: `telescope.load_extension("notify")` requiere `telescope-notify.nvim`)

**Which-key:**
- Usar `win` en lugar de `window` (API actualizada)
- Evitar opciones deprecated: `margin`, `position`, `winblend`, `key_labels`, `operators`, `popup_mappings`

---

## 📋 Instrucciones para Agregar Funcionalidades

> [!CAUTION]
> **REGLA DE ORO (INDISPENSABLE):** Antes de realizar cualquier cambio, REVISA la versión de Neovim instalada (`nvim --version`). Las configuraciones de plugins (especialmente **Treesitter** y la API nativa de **LSP**) varían drásticamente entre las versiones 0.10, 0.11 y 0.12+. **NO** propongas cambios basados en versiones anteriores sin confirmar la compatibilidad con el motor nativo de la versión actual (v0.12.1).

Al agregar nuevas funcionalidades a esta configuración:
...
1. **Agregar el plugin** en el archivo correspondiente en `lua/plugins/`
2. **Agregar los keymaps** en `lua/keymaps/` (general.lua, lsp.lua, o telescope.lua)
3. **Agregar documentación** para el desarrollador de manera amena y concisa al archivo KEYMAPS.md
4. **Agregar entrada a la bitácora** en este documento con fecha y actualizar la doc para el LLM
5. **Verificar** que Neovim inicie sin errores con `nvim --headless -c "lua print('OK')" -c "q"`

### Verificación de Errores
```bash
nvim --headless -c "lua print('OK')" -c "q"
```

---

## 🔗 Recursos Adicionales

- Documentación Neovim: `:help`
- Mason: `:Mason`
- LSP Info: `:LspInfo`
- Treesitter Info: `:TSInstallInfo`
