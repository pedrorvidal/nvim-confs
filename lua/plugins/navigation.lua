-- Navegação estilo "Ctrl+Click" do VSCode + "Peek Definition"
--
--   gd  -> ir para a definição (nativo do LazyVim, precisa de LSP ativo)
--   gI  -> ir para a implementação
--   gy  -> ir para a definição do tipo
--   gr  -> referências
--   K   -> hover (documentação/assinatura)
--   gp  -> PEEK: abre a definição num popup flutuante (editável)
--   gP  -> fecha todos os popups de peek
--   Ctrl+o -> volta para onde você estava (Ctrl+i avança)

return {
  -- Stubs do WordPress para o intelephense reconhecer add_action, WP_Query etc.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        intelephense = {
          settings = {
            intelephense = {
              stubs = {
                "apache", "bcmath", "bz2", "calendar", "Core", "ctype", "curl", "date",
                "dom", "exif", "fileinfo", "filter", "ftp", "gd", "gettext", "gmp", "hash",
                "iconv", "intl", "json", "libxml", "mbstring", "meta", "mysqli", "openssl",
                "pcntl", "pcre", "PDO", "pdo_mysql", "pdo_sqlite", "Phar", "posix", "random",
                "readline", "Reflection", "session", "SimpleXML", "soap", "sockets", "sodium",
                "SPL", "sqlite3", "standard", "superglobals", "tokenizer", "xml", "xmlreader",
                "xmlwriter", "xsl", "Zend OPcache", "zip", "zlib",
                "wordpress", "woocommerce", "acf-pro", "wordpress-globals", "wp-cli",
              },
              files = { maxSize = 5000000 },
            },
          },
        },
      },
    },
  },

  -- Peek definition num popup
  {
    "rmagatti/goto-preview",
    event = "LspAttach",
    opts = {
      width = 120,
      height = 25,
      border = "rounded",
      default_mappings = false,
      preview_window_title = { enable = true, position = "left" },
      -- `q` fecha o popup (só enquanto ele estiver aberto)
      post_open_hook = function(buf, win)
        vim.keymap.set("n", "q", function()
          if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_close(win, true)
          end
        end, { buffer = buf, nowait = true, desc = "Fechar peek" })
      end,
      post_close_hook = function(buf, _)
        pcall(vim.keymap.del, "n", "q", { buffer = buf })
      end,
    },
    keys = {
      { "gp", function() require("goto-preview").goto_preview_definition() end, desc = "Peek Definition" },
      { "gP", function() require("goto-preview").close_all_win() end, desc = "Fechar todos os Peeks" },
    },
  },
}
