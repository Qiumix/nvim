--- /usr/share/nvim/runtime/lua/vim/filetype.lua
vim.filetype.add({

  extension = {
    arb = "json",
    conf = "ini",
    d2 = "d2",
    kbd = "lisp",
    log = "log",
    wesl = "wesl",
    wgsl = "wgsl",

    service = "systemd",
    socket = "systemd",
    timer = "systemd",
    target = "systemd",
  },

  -- filename only match file's name, not path
  -- meanwhile not supporting regex
  filename = {
    ["mkinitcpio.conf"] = "sh",
  },

  -- pattern match full path
  pattern = {
    ["/etc/mkinitcpio%.conf"] = "sh",
  },
})
