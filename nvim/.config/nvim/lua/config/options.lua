vim.api.nvim_create_autocmd("LspAttach", {
  callback = function()
    vim.diagnostic.config({
      virtual_text = false, -- silence the noise
      virtual_lines = false,
      underline = true, -- subtle, like Helix
      update_in_insert = false,
      severity_sort = true,
    })
  end,
})

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { border = "rounded", focus = false })
  end,
})
