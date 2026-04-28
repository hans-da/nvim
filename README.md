# Neovim Configuration - Documentación

## 🛠️ Requisitos del Sistema (Linux Fedora)
Para que todos los plugins (especialmente **Treesitter** y **LSPs**) funcionen correctamente, asegúrate de tener instaladas las siguientes dependencias:

```bash
# Herramientas esenciales de compilación y descarga
sudo dnf install git curl tar unzip make gcc-c++ ripgrep fd-find

# REQUERIDO para la nueva arquitectura de Treesitter (Neovim 0.12+)
sudo dnf install tree-sitter-cli

# Recomendado para LSPs (Mason)
sudo dnf install nodejs npm python3 python3-pip

# REQUERIDO para Java (jdtls requiere v21+)
sudo dnf install java-21-openjdk-devel
```

## 📂 Estructura de Archivos
```
~/.config/nvim/
├── init.lua
├── lua/
│   ├── config/       (lazy, options, icons)
│   ├── keymaps/      (general, lsp, telescope)
│   └── plugins/
│       ├── lsp/      (mason, lspconfig, fidget, trouble)
│       ├── ui/       (tokyonight, noice, which-key, smear-cursor)
│       ├── tools/    (telescope, conform)
│       ├── editor/   (treesitter, cmp, comment, mini, etc.)
│       └── git/      (gitsigns)
└── README.md
```

## 🔌 Plugins Destacados
-  **UI:** `catppuccin/nvim`, `noice.nvim`, `which-key.nvim`, `smear-cursor.nvim`
-  **LSP:** `mason.nvim`, `mason-lspconfig.nvim`, `nvim-lspconfig`, `fidget.nvim`, `lsp-trouble.nvim`, `cmp-nvim-lsp`
-  **Editor:** `nvim-treesitter` (con textobjects y context), `nvim-cmp` (con LuaSnip), `mini.nvim` (pairs, surround, etc.), `Comment.nvim`, `autoclose.nvim`
-  **Herramientas:** `telescope.nvim`, `conform.nvim`
-  **Git:** `gitsigns.nvim`

## 💻 Lenguajes de Programación Soportados
A través de Mason (LSP) y Treesitter, el entorno está preconfigurado para auto-instalar soporte para:
-  **Desarrollo Web:** TypeScript, JavaScript, HTML, CSS, SCSS, SASS, LESS, Angular, Svelte, Emmet.
-  **Backend & Sistemas:** C, C++, Rust, Java (requiere Java 21+), Python, Bash.
-  **Configuración y Scripting:** Lua, JSON, YAML, TOML, Markdown, Diff, Regex, Vim/Vimdoc.

## 🚀 Instrucciones Claras de Uso y Comandos Útiles
-  **Tecla Leader:** Tu tecla principal para atajos es `Espacio` (Space).
-  **Gestión de LSPs:** Usa `:Mason` para abrir la interfaz e instalar/gestionar servidores LSP, linters y formatters.
-  **Gestión de Sintaxis:** Los parsers se instalan solos, pero puedes forzarlos con `:TSInstallSync <lenguaje>`.
-  **Verificación de Estado:** Usa `:LspInfo` para revisar el servidor LSP, y `:CmpStatus` para comprobar el autocompletado.
-  **Explorador de Archivos:** Usa `<leader>fd` con Telescope como explorador de directorio principal.

## ⌨️ Atajos de Teclado

### Navegación y Sistema Base
-  `<leader>w` / `<leader>q` / `<leader>Q`: Guardar / Cerrar archivo / Cerrar todo.
-  `<Esc>`: Quitar resaltado de búsqueda.
-  `H` / `L`: Ir al inicio / fin de la línea.
-  `gj` / `gk`: Navegar líneas envueltas (wrap).
-  `<leader>bn` / `<leader>bp` / `<leader>bd`: Buffer siguiente / anterior / cerrar.
-  `<leader>,`: Switch buffer (Telescope).
-  `<C-h/j/k/l>`: Navegar entre paneles de Tmux.

### Telescope (Búsquedas)
-  `<leader>ff`: Buscar archivos.
-  `<leader>fr`: Archivos recientes.
-  `<leader>fd`: Explorar directorio (file browser) con vista previa.
-  `<leader>fb`: Buscar en buffers abiertos.
-  `<leader>/` / `<leader>fw` / `<leader>fc`: Grep en proyecto / Buscar palabra / Buscar bajo cursor.
-  `<leader>sd` / `<leader>sD`: Diagnósticos del documento / workspace.
-  `<leader>ss` / `<leader>sS`: Símbolos del documento / workspace.
-  `<leader>sk`: Buscar Keymaps.
-  `<leader>sh`: Buscar Help (ayuda).
-  `<leader>st`: Buscar TODO comments.

### LSP (Language Server Protocol) y Código
-  `gd` / `gD` / `gi` / `gr`: Ir a definición / declaración / implementación / referencias.
-  `gt`: Ir a tipo (type definition).
-  `K`: Ver documentación (Hover).
-  `<leader>la`: Code actions (acciones de código).
-  `<leader>rn`: Renombrar símbolo.
-  `]d` / `[d`: Siguiente / anterior diagnóstico.
-  `]e` / `[e`: Siguiente / anterior error.
-  `<leader>mp` o `<leader>lf`: Formatear código (usando Conform o LSP).
-  `<leader>cm`: Abrir Mason.

### Git (Gitsigns)
-  `]h` / `[h`: Siguiente / anterior cambio (hunk).
-  `<leader>ghs` / `<leader>ghr`: Stage / Reset hunk.
-  `<leader>ghp` / `<leader>ghd`: Preview hunk / Ver Diff actual.
-  `<leader>ghb`: Blame line (ver quién editó la línea).

### Trouble (Panel de Diagnósticos)
-  `<leader>xx`: Abrir/Cerrar Trouble.
-  `<leader>xw` / `<leader>xd`: Diagnósticos del Workspace / Documento.
-  `<leader>xq` / `<leader>xl`: Quickfix list / Location list.
-  `gR`: Ver referencias de Trouble.

### Edición y Utilidades (Mini, Comment, Luasnip)
-  `gcc` / `gc`: Comentar línea / Comentar selección.
-  `<C-/>`: Toggle comentario.
-  `<A-j>` / `<A-k>`: Mover línea/selección arriba o abajo.
-  `sa` / `si` / `sd` / `sr`: Añadir / ir dentro / eliminar / reemplazar "surround" (ej: comillas, paréntesis).
-  `<Tab>` / `<S-Tab>`: Avanzar o retroceder en placeholders de un Snippet.
-  `!` + `<Tab>`: Snippet de Plantilla HTML5.
-  `<leader>mk` / `<leader>mK`: Insertar bloque de código Markdown abajo / arriba.

---

## 🔧 Solución de Problemas (Troubleshooting)

### LSP o Autocompletado no funciona
1. Verifica que el servidor esté instalado: `:Mason`.
2. Instala el servidor necesario (ej. `:MasonInstall ts_ls`).
3. Verifica que el LSP esté corriendo para tu archivo actual: `:LspInfo`.
4. Verifica el estado del autocompletado: `:CmpStatus`.
5. Reinicia Neovim.

### Treesitter no resalta la sintaxis
1. Si el highlight no aparece al abrir archivos con telescope/LSP: ejecutar `:LazySync` para recargar plugins.
2. Comprueba que el parser está instalado: `:TSInstall <lenguaje>`.

### Errores Comunes
-  **Error: 'notify' extension doesn't exist**: Asegúrate de no usar `telescope.load_extension("notify")` sin instalar el plugin primero.
-  **Error: invalid key: margin/position en which-key**: Utiliza la configuración simplificada sin opciones deprecated.
-  **Error: Key does not exist: actions.which_buf**: La acción `which_buf` no existe en Telescope, usar `"which_key"` en su lugar.
-  **Error con gd/gi/gr/gt y Telescope**: Neovim no encuentra el módulo si Telescope se carga de forma diferida ("lazy loading"). Envuélvelos siempre en una función anónima `function() require("telescope.builtin").lsp_definitions() end`.
-  **Bug Conocido (Pendiente):** En el autocompletado de la línea de comandos (`:`), al navegar por las sugerencias con las flechas, el texto de la barra de comandos no se actualiza inmediatamente (comportamiento de previsualización no compatible por bug en `cmp-cmdline`).

## ✨ Gestión de Transparencia
Gracias al plugin `transparent.nvim`, puedes alternar entre el fondo del tema y la transparencia de tu terminal:

- `:TransparentToggle` - Alternar transparencia (On/Off).
- `:TransparentEnable` - Activar transparencia.
- `:TransparentDisable` - Desactivar transparencia (Vuelve al fondo configurado en Tokyonight).

*Nota: La transparencia depende de la configuración de tu terminal (Alacritty, Kitty, WezTerm, etc.).*
