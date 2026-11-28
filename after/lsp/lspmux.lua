local base = vim.lsp.config["rust_analyzer"] ---@type vim.lsp.Config

local config = vim.deepcopy(base)
config.cmd = vim.lsp.rpc.connect("127.0.0.1", 27631)

local base_before_init = config.before_init
config.before_init = function(params, cfg)
  if base_before_init then
    base_before_init(params, cfg)
  end
  params.initializationOptions = vim.tbl_deep_extend("force", params.initializationOptions or {}, {
    lspMux = { version = "1", method = "connect", server = "rust-analyzer" },
  })
end

config.on_attach = function(client, bufnr)
  vim.api.nvim_buf_create_user_command(bufnr, "LspCargoReload", function()
    vim.notify("Reloading Cargo Workspace")
    client:request("rust-analyzer/reloadWorkspace", nil, function(err)
      if err then
        error(tostring(err))
      end
      vim.notify("Cargo workspace reloaded")
    end, 0)
  end, { desc = "Reload current cargo workspace" })
end

return config
