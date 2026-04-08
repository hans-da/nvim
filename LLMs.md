# Neovim Configuration Context - Documento para LLM

## 📋 Prompt de Sistema

Eres un experto desarrollador de software con más de 10 años de experiencia utilizando Neovim como editor principal. Tienes conocimientos profundos de:
- Neovim (especialmente versiones 0.10+ con API nativa de LSP)
- Lua y LuaJIT
- Gestores de plugins (lazy.nvim, packer, etc.)
- Language Server Protocol (LSP)
- Treesitter para syntax highlighting
- Integración con herramientas de desarrollo (Git, Terminal, Debuggers)
- Configuraciones de UI/UX para productividad

**Tu tarea es ayudar a mantener, extender y documentar esta configuración de Neovim.**

### Información del Sistema
- **Neovim Version**: v0.11.6 (Build type: RelWithDebInfo)
- **LuaJIT**: 2.1.1767980792
- **Plataforma**: Linux
- **Gestor de Plugins**: lazy.nvim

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
- `elixirls` - Elixir
- `kotlin-language-server` - Kotlin
- `jsonls` - JSON
- `yamlls` - YAML
- `clangd` - C/C++
- `jdtls` - Java
- `gopls` - Go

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
bash, c, diff, html, javascript, jsdoc, json, jsonc, lua, luadoc, luap, markdown, markdown_inline, python, query, regex, toml, tsx, typescript, vim, vimdoc, yaml, elixir, heex, kotlin, java, svelte, css, scss, sass, less, angular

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

1. **Error de módulo nvim-treesitter.configs**
   - Causa: API de treesitter cambió en versiones recientes
   - Solución: Usar `require("nvim-treesitter").setup()` en lugar de `require("nvim-treesitter.configs").setup()`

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

## 📓 Bitácora de Cambios

### 2026-04-07
- **Animaciones**: Agregado `smear-cursor.nvim` para dar feedback visual al movimiento del cursor. Integración con el tema Tokyonight.
- **Navegación**: Instalada extensión `telescope-file-browser.nvim`. Configurado atajo `<leader>fd` para explorar directorios con vista previa de código. Ajustado `preview_cutoff = 1` en Telescope para garantizar la previsualización en la mayoría de resoluciones.

### 2026-04-05

- Corrección de error de nvim-treesitter (API changed)
- Refactorización modular de plugins (lsp, ui, tools, editor, git)
- Separación de keymaps (general, lsp, telescope)
- Actualización de tsserver a ts_ls
- Configuración de LSP usando API nativa de Neovim 0.11

### 2026-03-31
- Agregado soporte para Go (gopls, goimports, gofumpt)
- Configuración de syntax highlighting para go, gomod, gowork, gosum
- Configuración de LSP gopls con inlay hints y code lenses
- Formateo automático al guardar para Go con conform.nvim

### 2026-03-30
- Agregado jdtls para Java
- Agregado autoclose.nvim para auto-cerrar paréntesis
- Agregado snippet de HTML (! para plantilla)
- Agregado Neo-tree (luego removido por errores)
- Agregado Harpoon (luego removido por errores)
- Agregada navegación de funciones/clases via Telescope (gO, <leader>ss)
- Simplificación de treesitter-textobjects

### 2026-03-29 (actualizado)
- Fix syntax highlighting: treesitter ahora usa eventos BufReadPost/BufNewFile/BufEnter
- Fix telescope: removido actions.which_buf (no existe)
- Fix telescope: removido telescope.load_extension("notify") (plugin no instalado)
- Simplificación de which-key: eliminadas opciones deprecated

### 2026-04-05
- **Fix Telescope**: Añadido `plenary.nvim` como dependencia (requerido por telescope pero no instalado automáticamente)
- **Elixir**: Configuración completa de `elixirls` (con Dialyzer) y `next-ls` (con Credo).
- **Tema**: Cambio de Catppuccin a **Tokyonight (Moon)** para mejorar compatibilidad y visibilidad.
- **Fix**: Solución de *stack overflow* en `LuaSnip` al cargar snippets.
- **Refactor**: Limpieza de archivos `init.lua` en plugins para usar `require` directo y evitar recursividad en `lazy.nvim`.
- **Treesitter**: Ajuste de versión a `v0.9.2` para mantener compatibilidad con Neovim 0.11.

---

## ❌ Problemas por Resolver

1. **Resaltado de Sintaxis (Treesitter)**: A pesar de tener los parsers de Elixir instalados (`elixir`, `heex`) y el LSP funcionando, el resaltado de sintaxis no se activa en archivos `.ex`. Se ha intentado fijar la versión a `v0.9.2`, pero el problema persiste. Posible conflicto con el `runtimepath` o el motor de sintaxis nativo de Vim en Neovim 0.11.
2. **Sync de Plugins**: Algunos intentos de sincronización de Git para commits específicos fallaron. Se recomienda usar etiquetas (`tags`) en su lugar.

---

## 📋 Instrucciones para Agregar Funcionalidades

Al agregar nuevas funcionalidades a esta configuración:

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
