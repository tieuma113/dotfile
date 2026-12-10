return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = "Telescope",
  keys = {
    { "<leader>fg", "<cmd>Telescope git_files<cr>", desc = "Find git files" },
    { "<leader>fr", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
    { "<leader>fh", "<cmd>Telescope find_files hidden=true<cr>", desc = "Find files (hidden)" },
    {
      "<leader>ft",
      function()
        local input = vim.fn.input("Grep in file types (e.g. h cpp hpp c): ")
        local globs = {}
        for ext in input:gmatch("[^%s,]+") do
          ext = ext:gsub("^%*?%.", "")
          if ext ~= "" then table.insert(globs, "*." .. ext) end
        end
        if #globs == 0 then return end
        require("telescope.builtin").live_grep({
          glob_pattern = globs,
          prompt_title = "Live grep (" .. table.concat(globs, " ") .. ")",
        })
      end,
      desc = "Live grep by file types",
    },
  },
  config = function()
    require("telescope").setup({})

    -- Wrap long lines in the previewer so matches at the end of a long line stay visible
    vim.api.nvim_create_autocmd("User", {
      pattern = "TelescopePreviewerLoaded",
      callback = function()
        vim.wo.wrap = true
      end,
    })
  end,
}
