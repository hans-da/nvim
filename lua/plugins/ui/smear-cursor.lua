return {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = {
        -- Puedes ajustar el color y la duración aquí
        cursor_color = "#ff9e64", -- Un naranja suave que combina con Tokyonight
        stiffness = 0.5,          -- Qué tan rápido sigue el rastro
        trailing_stiffness = 0.3, -- Qué tan lento se desvanece el rastro
        distance_stop_animating = 0.1,
        hide_target_hack = false,
    },
}
