-- Mostra a barra de status (com a branch do git) também na tela inicial,
-- quando nenhum arquivo está aberto. O LazyVim a esconde por padrão no dashboard.
-- Sem arquivo, a branch exibida é a do diretório atual (cwd).
return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options.disabled_filetypes.statusline = {}
    end,
  },
}
