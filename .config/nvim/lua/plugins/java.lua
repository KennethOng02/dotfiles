-- identity (~/Works/identity) is a Gradle composite build: every included build
-- has its own settings.gradle, so jdtls's default root markers would start one
-- server per sub-build and break cross-build navigation. Root at the gradlew/mvnw
-- directory instead. jdtls itself runs on the default JDK (needs 21+) while the
-- project is imported/compiled with the JDK 17 it targets.
local function java_home(version)
  local out = vim.fn.system({ "/usr/libexec/java_home", "-v", version })
  return vim.v.shell_error == 0 and vim.trim(out) or nil
end

return {
  -- build.gradle highlighting
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "groovy" } } },
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      opts.root_dir = function(path)
        return vim.fs.root(path, { "gradlew", "mvnw" }) or vim.fs.root(path, vim.lsp.config.jdtls.root_markers)
      end

      local jdk17, jdk25 = java_home("17"), java_home("25")
      local runtimes = {}
      if jdk17 then
        table.insert(runtimes, { name = "JavaSE-17", path = jdk17, default = true })
      end
      if jdk25 then
        table.insert(runtimes, { name = "JavaSE-25", path = jdk25 })
      end

      opts.settings = vim.tbl_deep_extend("force", opts.settings or {}, {
        java = {
          configuration = { runtimes = runtimes },
          import = { gradle = { java = { home = jdk17 } } },
        },
      })

      -- jdtls starts the Gradle import right after `initialize`, before the
      -- didChangeConfiguration carrying `settings` arrives, so it would import
      -- with the default JDK (25, which Gradle 8.11 can't run on). Also pass the
      -- settings via init_options so they are in place from the start.
      opts.jdtls = function(config)
        config.init_options = config.init_options or {}
        config.init_options.settings = config.settings
        return config
      end
    end,
  },
}
