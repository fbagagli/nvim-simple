-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- -- close the quickfix once selected
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = "qf", -- quickfix filetype
--   callback = function()
--     vim.keymap.set("n", "<CR>", "<CR>:cclose<CR>", { buffer = true })
--   end,
-- })

-- enable standard autocompletions
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.lsp.completion.enable(true, args.data.client_id, args.buf, { autotrigger = true })
  end,
})

-- c indexing force startup
-- vim.api.nvim_create_autocmd("User", {
--   pattern = "LazyDone",
--   group = vim.api.nvim_create_augroup("ClangdBackgroundIndex", { clear = true }),
--   desc = "Spawn headless clangd with explicit workspace folders and debug logging",
--   callback = function()
--     local log = function(msg)
--       vim.notify("[Clangd-Debug] " .. msg, vim.log.levels.INFO)
--     end
--     log("Triggered LazyDone autocommand.")
--
--     -- Phase 1: Native Configuration Extraction
--     local clangd_opts = vim.lsp.config.clangd
--     if not clangd_opts or type(clangd_opts) ~= "table" then
--       log("ABORT: vim.lsp.config.clangd is invalid or nil.")
--       return
--     end
--
--     local root_markers = clangd_opts.root_markers
--     if not root_markers then
--       log("ABORT: root_markers not found in config.")
--       return
--     end
--
--     -- Phase 2: Root Resolution
--     local root_dir = vim.fs.root(vim.fn.getcwd(), root_markers)
--     if not root_dir then
--       log("ABORT: No root directory resolved via markers.")
--       return
--     end
--     log("Resolved Root Directory: " .. root_dir)
--
--     -- Phase 3: Instantiation Guard
--     local existing_clients = vim.lsp.get_clients({ name = "clangd", root_dir = root_dir })
--     if #existing_clients > 0 then
--       log("ABORT: clangd client already running for this root.")
--       return
--     end
--
--     -- Phase 4: Headless Payload Construction
--     local client_config = vim.deepcopy(clangd_opts)
--     client_config.name = "clangd"
--     client_config.root_dir = root_dir
--
--     -- MANDATORY: Define the workspace boundary to trigger the background indexer
--     client_config.workspace_folders = {
--       {
--         uri = vim.uri_from_fname(root_dir),
--         name = vim.fn.fnamemodify(root_dir, ":t"),
--       },
--     }
--     -- Phase 4.5: Custom Telemetry Interceptor for Global Visibility
--     client_config.handlers = {
--       ["$/progress"] = function(err, result, ctx, config)
--         if not result or not result.value then
--           return
--         end
--
--         -- Isolate clangd's specific background indexing payload
--         if result.value.title == "indexing" and result.value.message then
--           -- Render a non-blocking, ephemeral progress update directly to the Neovim command line
--           vim.api.nvim_echo({ { "[Clangd-Indexer] " .. result.value.message, "WarningMsg" } }, false, {})
--         end
--       end,
--     }
--
--     -- Phase 5: Daemon Initialization
--     log("Spawning headless clangd client with explicit workspace_folders...")
--     local client_id = vim.lsp.start_client(client_config)
--
--     if not client_id then
--       log("ABORT: Failed to spawn clangd client.")
--       return
--     end
--     log("SUCCESS: Client spawned with ID: " .. tostring(client_id) .. ". Verify via :LspLog")
--   end,
-- })

-- Neovim ships both parsers, but these filetypes use Vim syntax by default.
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "vim" },
  callback = function()
    vim.treesitter.start()
  end,
})
