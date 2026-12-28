import catppuccin

config.load_autoconfig()
catppuccin.setup(c, "mocha", True)
c.colors.webpage.preferred_color_scheme = "dark"
# config.set(
#     "content.headers.user_agent",
#     "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36",
# )

# ============================================================
# qutebrowser — MAXIMAL Neovim Brain Mode
# panes • devtools • adblock • privacy • modes
# ============================================================

# config.load_autoconfig(False)

# ---------------- LEADER ----------------
# config.bind("<Space>", "set-cmd-text :")

# ---------------- BASIC MOTION ----------------
config.bind("j", "scroll down")
config.bind("k", "scroll up")
config.bind("h", "scroll left")
config.bind("l", "scroll right")

config.bind("<Ctrl-d>", "scroll-page 0 0.5")
config.bind("<Ctrl-u>", "scroll-page 0 -0.5")
config.bind("gg", "scroll-to-perc 0")
config.bind("G", "scroll-to-perc")

# ---------------- PANE SYSTEM (tabs as panes) ----------------
# Ctrl-w window map
config.bind("<Ctrl-w>h", "tab-prev")
config.bind("<Ctrl-w>l", "tab-next")
config.bind("<Ctrl-w>j", "tab-next")
config.bind("<Ctrl-w>k", "tab-prev")

config.bind("<Ctrl-w>q", "tab-close")
config.bind("<Ctrl-w>o", "tab-only")

# Splits
config.bind("<Ctrl-w>v", "open -t --related")  # vsplit
config.bind("<Ctrl-w>s", "open -t")  # hsplit

# Symbol splits
config.bind("|", "open -t --related")
config.bind("-", "open -t")

# Space window map
config.bind("<Space>wv", "open -t --related")
config.bind("<Space>ws", "open -t")
config.bind("<Space>wq", "tab-close")
config.bind("<Space>wo", "tab-only")
config.bind("<Space>wh", "tab-prev")
config.bind("<Space>wl", "tab-next")

# ---------------- BUFFERS ----------------
config.bind("<Space>bb", "set-cmd-text -s :tab-select ")
config.bind("<Space>bd", "tab-close")
config.bind("<Space>bn", "tab-next")
config.bind("<Space>bp", "tab-prev")

# ---------------- SEARCH ----------------
config.bind("/", "set-cmd-text /")
config.bind("<Space>/", "set-cmd-text /")
config.bind("n", "search-next")
config.bind("N", "search-prev")

# ---------------- HINTS ----------------
config.bind("f", "hint all")
config.bind("F", "hint all tab")
config.bind("<Space>f", "hint all")
config.bind("<Space>F", "hint all tab")

# ---------------- DEVTOOLS ----------------
config.bind("<Space>di", "devtools")
config.bind("<Space>dt", "devtools-toggle")
config.bind("<Space>dr", "reload --force")
config.bind("<Space>dc", "devtools-close")

# ---------------- CARET MODE (Vim visual-ish) ----------------
config.bind("v", "enter-mode caret")
config.bind("<Space>v", "enter-mode caret")

# ---------------- PASSTHROUGH (for web apps) ----------------
config.bind("<Space>pp", "enter-mode passthrough")
config.bind("<Space>pe", "leave-mode")

# ---------------- ZOOM ----------------
config.bind("+", "zoom-in")
config.bind("-", "zoom-out")
config.bind("=", "zoom")
config.bind("<Space>zi", "zoom-in")
config.bind("<Space>zo", "zoom-out")
config.bind("<Space>z0", "zoom")

# ---------------- YANK / CLIPBOARD ----------------
config.bind("yy", "yank url")
config.bind("<Space>yl", "yank url")
config.bind("<Space>yt", "yank title")
config.bind("<Space>yp", "yank pretty-url")

# ---------------- MEDIA ----------------
config.bind("<Space>vm", "spawn mpv {url}")
config.bind("<Space>va", "spawn mpv --no-video {url}")
config.bind("M", "hint links spawn mpv {hint-url}")
# ---------------- HISTORY ----------------
config.bind("<Space>hh", "back")
config.bind("<Space>hl", "forward")
config.bind("<Space>hs", "set-cmd-text :history")

# ---------------- BOOKMARKS ----------------
config.bind("<Space>ba", "bookmark-add")
config.bind("<Space>bl", "bookmark-load")

# ---------------- DOWNLOADS ----------------
config.bind("<Space>dd", "download")
config.bind("<Space>dc", "download-cancel")

# ---------------- ESCAPE LIKE VIM ----------------
config.bind("<Esc>", "clear-keychain ;; search ;; fullscreen --leave")

# ============================================================
# ===================== SETTINGS =============================
# ============================================================

# ---- UI ----
c.qt.force_software_rendering = False
c.window.transparent = True
c.input.insert_mode.auto_load = False
c.tabs.position = "top"
c.tabs.show = "always"
c.statusbar.show = "in-mode"
c.scrolling.smooth = True
c.tabs.padding = {"top": 3, "bottom": 3, "left": 6, "right": 6}
c.tabs.close_mouse_button = "none"
# Use same font as Neovim / terminal
c.fonts.default_family = "JetBrains Mono"
c.fonts.default_size = "9pt"

c.fonts.tabs.selected = "bold 11pt JetBrains Mono"
c.fonts.tabs.unselected = "11pt JetBrains Mono"

# Tabs transparency
c.colors.tabs.bar.bg = "transparent"
c.colors.tabs.odd.bg = "transparent"
c.colors.tabs.even.bg = "transparent"

# Statusbar transparency
c.colors.statusbar.normal.bg = "transparent"
c.colors.statusbar.command.bg = "transparent"
c.colors.statusbar.insert.bg = "transparent"
c.colors.statusbar.caret.bg = "transparent"
c.colors.statusbar.passthrough.bg = "transparent"
# Webpage background
c.colors.webpage.bg = "transparent"


# ---- Adblock ----
# c.content.blocking.enabled = True
# c.content.blocking.method = "both"
# c.content.blocking.adblock.lists = [
#     # ---------------- CORE ----------------
#     "https://easylist.to/easylist/easylist.txt",
#     "https://easylist.to/easylist/easyprivacy.txt",
#     # ---------------- ANNOYANCES ----------------
#     "https://easylist.to/easylist/fanboy-annoyance.txt",
#     "https://easylist.to/easylist/fanboy-social.txt",
#     "https://secure.fanboy.co.nz/fanboy-cookiemonster.txt",
#     # ---------------- uBlock Origin (official) ----------------
#     "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/filters.txt",
#     "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/privacy.txt",
#     "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/annoyances.txt",
#     "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/badware.txt",
#     "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/resource-abuse.txt",
#     "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/unbreak.txt",
#     # ---------------- REGIONAL ----------------
#     "https://easylist-downloads.adblockplus.org/easylistgermany.txt",
#     "https://easylist-downloads.adblockplus.org/liste_fr.txt",
#     "https://easylist-downloads.adblockplus.org/easylistchina.txt",
#     "https://easylist-downloads.adblockplus.org/ruadlist.txt",
#     # ---------------- CRYPTO / ABUSE ----------------
#     "https://raw.githubusercontent.com/hoshsadiq/adblock-nocoin-list/master/nocoin.txt",
#     # ---------------- ADGUARD (AGGRESSIVE) ----------------
#     "https://raw.githubusercontent.com/AdguardTeam/FiltersRegistry/master/filters/filter_2_Base/filter.txt",
#     "https://raw.githubusercontent.com/AdguardTeam/FiltersRegistry/master/filters/filter_3_Spyware/filter.txt",
#     "https://raw.githubusercontent.com/AdguardTeam/FiltersRegistry/master/filters/filter_14_Annoyances/filter.txt",
# ]

#
# ---- Privacy ----
# c.content.cookies.accept = "no-3rdparty"
c.content.headers.do_not_track = True
c.content.javascript.can_access_clipboard = False
c.content.webrtc_ip_handling_policy = "disable-non-proxied-udp"

# ---- Defaults ----
# c.url.start_pages = ["about:blank"]
# c.url.default_page = "about:blank"
