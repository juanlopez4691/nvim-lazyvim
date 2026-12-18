# AGENTS.md

Guidance for agents working on this
[LazyVim](https://github.com/LazyVim/LazyVim) based Neovim config. Neovim runs it as `NVIM_APPNAME=nvim-lazyvim`.

## Precedence

A user instruction that states a preference ("use tabs") overrides this file.
A routine command ("commit this", "fix that") does not: apply these
conventions anyway, and keep unrelated changes in separate commits even when
they were asked for together.

## Where Things Live

- `lua/plugins/`: one plugin spec per file, named after the plugin
  (`nvim-lint.lua`). To configure another plugin, add a new file instead of
  turning an existing one into a list of specs.
- `lazyvim.json`: enabled LazyVim extras. Most languages and LSP servers come
  from them; `lua/plugins/nvim-lspconfig.lua` only adds what they lack.
- `lua/config/keys/` and `lua/config/autocmds/`: every file in them is
  loaded automatically. Add a file there and never `require` it, nor
  `config/options.lua`, `config/keymaps.lua` or `config/autocmds.lua`.
- `lua/helpers/`: shared helpers, loaded with `require("helpers.<module>")`.
  Check them before writing a new one.
- `~/.local/share/nvim-lazyvim/lazy/LazyVim/`: LazyVim's source. Check its
  defaults, keymaps and extras before overriding them.
- `lazy-lock.json` is written by lazy.nvim. Never edit it by hand.

## Code

- Prefer an `opts` table: lazy.nvim merges it with LazyVim's. Use
  `opts = function(_, opts)` only to change or remove values.
- Keymaps: leader keys through which-key (`wk.add`), others through
  `vim.keymap.set` with a `desc`. Keys that lazy-load a plugin stay in that
  plugin's `keys`.
- No new globals. The allowed ones are listed in `.luarc.json`.
- No side effects at require time: set things up in `opts`, `config` or a
  function.
- EmmyLua annotations (`---@param`, `---@return`) on helper functions.
- Naming: `snake_case` locals and fields, `verb_noun` functions, lowercase
  file names.
- Guard optional tools with `pcall` or `vim.fn.executable`. Report problems
  with `vim.notify` and `vim.log.levels`, inside `vim.schedule` when in an
  async callback.

## Validate

There are no tests. Before committing:

- Run `stylua .` (settings in `stylua.toml`).
- Load the config headless. Without `NVIM_APPNAME`, nvim loads a different
  config:

  ```bash
  NVIM_APPNAME=nvim-lazyvim nvim --headless -c 'luafile check.lua'
  ```

  In `check.lua`, start with `vim.api.nvim_exec_autocmds("UIEnter", {})`
  and a short `vim.wait()`. Headless nvim never sends `UIEnter`, so
  VeryLazy plugins, this config's keymaps and Snacks' `vim.ui` hooks never
  load otherwise. Print results with `io.stdout:write`, include `:messages`,
  and end with `vim.cmd("qa!")`. Wrap the body in `pcall` so an error can't
  leave nvim running.

## Commits

[Conventional Commits](https://www.conventionalcommits.org/): `type: subject`.

- The subject says WHY (the problem solved or the feature added), not WHAT or
  HOW.
- One logical change per commit. A subject that reads "do X and Y" must be
  split.
- Use the shortest subject that keeps the meaning. Leave out scopes, issue
  references and anything the diff or repo already shows. Add a body only
  when the subject can't carry the why.
- `docs:` for any `.md` change.
- `fix:` corrects something broken. `feat:` adds behaviour, including
  protection: "avoid", "prevent" and "guard" mean `feat:`.
- Commit with a plain string, `git commit -m "type: subject"`. Heredocs and
  `$(...)` make delta embed ANSI codes in the message.
- No `Co-Authored-By` trailers.

Examples:

- ❌ `docs: fix markdownlint in README and AGENTS`: two topics, so split it.
- ❌ `fix: pass cwd to vim.fs.root so project root resolves correctly`: says
  WHAT and HOW, and it prevents a latent bug, so it's `feat:`.
- ✅ `feat: avoid wrong laravel env due to buffer-sensitive root detection`
- ❌ `feat: add pragmatic-code-reviewer agent definition for this neovim config`
- ✅ `feat: add pragmatic-code-reviewer agent`

## Branches and History

- Put non-trivial or risky changes on a `<type>/<brief-description>` branch
  (`feat/remove-avante`).
- Keep history linear: rebase onto `main`, then `git merge --ff-only`. Never
  `--no-ff`, and never merge `main` into a branch.
