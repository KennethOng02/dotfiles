-- Legacy Python projects (like lms) don't ship a pyrightconfig.json/ruff
-- config and rely on pylint+mypy with much looser rules than pyright's/ruff's
-- defaults. Keep pyright around purely for navigation (goto-definition,
-- hover, completion) and mute its type-checking diagnostics, and align
-- ruff's default line length with the common black line-length (120) used
-- by projects that don't configure ruff themselves. Projects that do ship
-- their own pyrightconfig.json / ruff.toml / pyproject.toml settings still
-- take precedence over these fallbacks.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "off",
              },
            },
          },
        },
        ruff = {
          init_options = {
            settings = {
              lineLength = 120,
            },
          },
        },
      },
    },
  },
}
