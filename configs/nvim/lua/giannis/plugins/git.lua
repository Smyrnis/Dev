return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        signs = {
            add = { text = "+" },
            change = { text = "~" },
            delete = { text = "_" },
            topdelete = { text = "^" },
            changedelete = { text = "~" },
        },
        on_attach = function(bufnr)
            local gitsigns = require("gitsigns")
            local map = vim.keymap.set

            map("n", "]h", gitsigns.next_hunk, { buffer = bufnr, desc = "Next git hunk" })
            map("n", "[h", gitsigns.prev_hunk, { buffer = bufnr, desc = "Previous git hunk" })
            map("n", "<leader>hs", gitsigns.stage_hunk, { buffer = bufnr, desc = "Stage hunk" })
            map("n", "<leader>hr", gitsigns.reset_hunk, { buffer = bufnr, desc = "Reset hunk" })
            map("n", "<leader>hp", gitsigns.preview_hunk, { buffer = bufnr, desc = "Preview hunk" })
        end,
    },
}
