-- ┏━━━━━━━━━━━━┓
-- ┃ claudecode ┃
-- ┗━━━━━━━━━━━━┛

local M = {}

M[1] = 'coder/claudecode.nvim'

M.dependencies = {
  'folke/snacks.nvim',
}

M.cmd = {
  'ClaudeCode',
  'ClaudeCodeFocus',
  'ClaudeCodeSelectModel',
  'ClaudeCodeAdd',
  'ClaudeCodeSend',
  'ClaudeCodeTreeAdd',
  'ClaudeCodeStatus',
  'ClaudeCodeStart',
  'ClaudeCodeStop',
  'ClaudeCodeOpen',
  'ClaudeCodeClose',
  'ClaudeCodeDiffAccept',
  'ClaudeCodeDiffDeny',
  'ClaudeCodeCloseAllDiffs',
}

M.init = function()
  require('utils').set_keymaps(
    { 'n', '<C-.>', '<Cmd>ClaudeCode<CR>' },
    { 'n', '<Leader>.f', '<Cmd>ClaudeCodeAdd %<CR>' },
    { 'v', '<Leader>.t', '<Cmd>ClaudeCodeSend<CR>' },
    { 'n', '<Leader>.t', '<cmd>.ClaudeCodeSend<CR>' }
  )

  require('utils').create_autocmds({
    'FileType',
    {
      pattern = 'oil',
      callback = function(event)
        require('utils').set_buffer_keymaps(event.buf, {
          'n',
          '<leader>.f',
          '<cmd>ClaudeCodeTreeAdd<CR>',
        })
      end,
    },
  })
end

M.opts = function()
  return {
    focus_after_send = true,
    terminal_cmd = vim.fn.executable('headroom') == 1 and 'headroom wrap claude' or nil,
    -- Blank TMUX so Claude Code emits raw OSC 52 instead of tmux DCS
    -- passthrough. Its real parent here is Neovim's :terminal (libvterm),
    -- which handles raw OSC 52; the wrapped form leaks as literal base64.
    env = { TMUX = '' },
    terminal = {
      split_width_percentage = 0.4,
      snacks_win_opts = {
        bo = {
          filetype = 'claudecode',
        },
        keys = {
          open_terminal = {
            '<C-\\>',
            function() require('toggleterm').toggle_command() end,
            mode = 't',
          },
          toggle = {
            '<C-.>',
            function()
              vim.cmd('stopinsert')
              vim.cmd('ClaudeCode')
            end,
            mode = 't',
          },
          move_left = {
            '<C-h>',
            function()
              vim.cmd('stopinsert')
              require('tmux').move_left()
            end,
            mode = 't',
          },
          move_bottom = {
            '<C-j>',
            function()
              vim.cmd('stopinsert')
              require('tmux').move_bottom()
            end,
            mode = 't',
          },
          move_top = {
            '<C-k>',
            function()
              vim.cmd('stopinsert')
              require('tmux').move_top()
            end,
            mode = 't',
          },
          move_right = {
            '<C-l>',
            function()
              vim.cmd('stopinsert')
              require('tmux').move_right()
            end,
            mode = 't',
          },
          resize_left = {
            '<C-S-Left>',
            function()
              vim.cmd('stopinsert')
              require('tmux').resize_left()
            end,
            mode = 't',
          },
          resize_right = {
            '<C-S-Right>',
            function()
              vim.cmd('stopinsert')
              require('tmux').resize_right()
            end,
            mode = 't',
          },
          lazygit = {
            '<C-g>',
            function()
              vim.cmd('stopinsert')
              vim.cmd('LazyGit')
            end,
            mode = 't',
          },
        },
      },
    },
    diff_opts = {
      auto_resize_terminal = false,
    },
  }
end

return M
