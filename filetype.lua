vim.filetype.add({

  extension = {
    arb = "json",
    conf = "ini",
    d2 = "d2",
    env = "dotenv",
    kbd = "lisp",
    log = "log",
    sld = "scheme",
    sls = "scheme",
    sps = "scheme",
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
    [".env"] = "dotenv",
    ["env"] = "dotenv",
    ["grub"] = "sh",
    ["mkinitcpio.conf"] = "sh",
  },

  -- pattern match full path
  pattern = {
    ["/etc/default/grub"] = "sh",

    ["/etc/mkinitcpio%.conf"] = "sh",

    [".*/etc/mkinitcpio%.conf%.d/.*"] = "sh",
    ["[jt]sconfig.*.json"] = "jsonc",
    ["%.env%.[%w_.-]+"] = "dotenv",

    [".flutter-plugins-dependencies"] = "json",
  },
})
