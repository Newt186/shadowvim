return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    dashboard.section.header.val = {
      [[  ____  _               _               __     ___           ]],
      [[ / ___|| |__   __ _  __| | _____      __\ \   / (_)_ __ ___  ]],
      [[ \___ \| '_ \ / _` |/ _` |/ _ \ \ /\ / / \ \ / /| | '_ ` _ \ ]],
      [[  ___) | | | | (_| | (_| | (_) \ V  V /   \ V / | | | | | | |]],
      [[ |____/|_| |_|\__,_|\__,_|\___/ \_/\_/     \_/  |_|_| |_| |_|]],
      [[                    [ C & Rust Systems IDE ]                 ]],
    }

    dashboard.section.buttons.val = {
      dashboard.button("f", "[f]  Find File", "<cmd>Telescope find_files<CR>"),
      dashboard.button("e", "[e]  File Explorer (Oil)", "<cmd>Oil<CR>"),
      dashboard.button("r", "[r]  Recent Files", "<cmd>Telescope oldfiles<CR>"),
      dashboard.button("g", "[g]  Live Grep", "<cmd>Telescope live_grep<CR>"),
      dashboard.button("c", "[c]  ShadowVim Config", "<cmd>e ~/.config/nvim/init.lua<CR>"),
      dashboard.button("q", "[q]  Quit", "<cmd>qa<CR>"),
    }

    dashboard.section.footer.val = "Leader: <Space>  |  File Tree: -  |  Float Term: <Space>tf"
    alpha.setup(dashboard.opts)
  end,
}
