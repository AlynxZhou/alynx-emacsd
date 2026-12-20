Alynx's Emacs configurations.
=============================

![Screenshot](./screenshot.png)

This repo is very personalized and may not be suitable for everyone, I use it for syncing files between my systems primarily.

# Usage

Just in case I forget how to use it, and if you really want to try, first backup your configuration files.

```shell
$ mv ~/.emacs ~/.emacs.backup
$ mv ~/.emacs.d ~/.emacs.d.backup
```

Then clone it.

```shell
$ git clone https://github.com/AlynxZhou/alynx-emacsd.git ~/.emacs.d.alynx
$ ln -s ~/.emacs.d.alynx ~/.emacs.d
$ cd ~/.emacs.d
$ git submodule init && git submodule update --recursive
```

On macOS, you have to run the following command to disable menu bar entirely:

```
$ defaults write org.gnu.Emacs Menus -string NO
```

Then finish the fonts and dependencies setup. Emacs will install needed packages on starting.

To flush all installed packages and re-installed them, run the following command:

```shell
$ rm -rf ~/.emacs.d/{elpa,eln-cache} && rm ~/.emacs.d/.local/cache/package-quickstart.el*
```

I am using Emacs master branch with pgtk, native-comp and tree-sitter, if you are not using the latest version, it may not work. You may read my [PKGBUILD](https://github.com/AlynxZhou/alynx-arch-packages/blob/master/packages/emacs-alynx/PKGBUILD) for my Emacs building options, but it may be not suitable for you.

I only use Emacs on Linux and macOS, so I am sorry if you are a Windows user.

## Fonts

For Linux users, you need to install the following fonts: Monaco, Menlo, Noto Sans Mono CJK SC, Noto Color Emoji.

For macOS users, your system should already contain the following fonts: Monaco, Menlo, PingFang SC, Apple Color Emoji.

I love Monaco, however it has problems with box-drawing characters, that's why Menlo is used as a fallback, because I did't find another alternative that matches Monaco's size. I cannot provide those two fonts because they are non-free and from Apple, you should grab them by yourself.

Noto Sans Mono CJK SC has a larger ascent and descent than other fonts which makes it hard to align with Monaco, currently my solution is to use a patched version by myself, you may read my [PKGBUILD](https://github.com/AlynxZhou/alynx-arch-packages/tree/master/packages/noto-fonts-cjk-alynx/PKGBUILD) for installing the patched version. Another workaround is add `("Noto Sans Mono CJK SC" . 0.85)` to `face-font-rescale-alist` like what I already did for PingFang SC.

Of course, you could replace those fonts with any fonts you like, but it may take more time to fix small problems, those are my preferred and tested choices.

## Dependencies

### tree-sitter

To use tree-sitter, tree-sitter language modules are needed, manually building them from <https://github.com/casouri/tree-sitter-module/> is recommended:

```shell
$ git clone https://github.com/casouri/tree-sitter-module.git && cd tree-sitter-module/
$ ./batch.sh
$ mkdir -p ~/.emacs.d/.local/treesit/ && cp dist/* $_
```

### lsp-bridge

#### Arch Linux

Install dependencies and language servers for `lsp-bridge` (`clangd` is provided by `clang` package):

```shell
# pacman -S python-orjson python-six python-paramiko python-rapidfuzz python-watchdog clang typescript-language-server bash-language-server yaml-language-server pyright vscode-html-languageserver
$ paru -S python-epc python-sexpdata
```

#### macOS

You have to install them with `pip`, however Python disallows you to install them to system/user path, you have to use the only dependencies management tool that `lsp-bridge` supports, which is `uv`:

```shell
$ brew install uv
$ cd ~/.emacs.d/site-lisp/lsp-bridge
$ uv sync
```

If some dependencies are failed to build with latest Python, you may use `uv sync --python 3.13` to request a specific Python version.

And then you need to soft link `python-lsp-bridge` into `PATH` to make it run `lsp-bridge` with `uv`.

### flycheck

Because [`flycheck` currently cannot run locally installed `standardx`](https://github.com/flycheck/flycheck/issues/1428), you may need to install `standardx` globally:

```shell
$ npm install --global standardx
```

# Dir Structure

- `site-lisp`: Third party packages that cannot be installed from ELPA.
- `lisp`: Configuration modules.
- `snippets`: Code snippets.
- `.local`: Files that won't sync, like backup and cache files.

If there are more dirs to sync, put them into project root.

# Coding Style

- If a function / variable is not used for direct calling (`M-x`), add a `alynx/` prefix for it.
- Don't sharp quote (`#'`) a function, quote (`'`) is enough, unless writing a package instead of a configuration file. Emacs Lisp uses different namespaces for functions and variables, so it knows which is needed no matter how you quote it. One little difference is that sharp quote could be a hint for byte-compiling, but configuration files is not expected to be byte-compiled. Another difference is about anonymous function (`lambda`), but actually you don't need to quote `lambda` expression, you should let it self-evaluate.
- If a module is a self-contained package, and could be used by other people (for example, themes and mode line), put it directly under `lisp/`. Otherwise put private modules under `lisp/alynx/` and add a `alynx/` prefix for it.
- Whenever you are unsure, follow the existing code.

# Build Emacs

This configuration requires latest Emacs master, so building Emacs manually is required, here are compiling options I used to build my Emacs on different systems.

## Arch Linux

My own PKGBUILD can be found in my Arch Linux packages repo: <https://github.com/AlynxZhou/alynx-arch-packages/tree/master/packages/emacs-alynx/>. Just run `makepkg -sif` should be enough to build an `emacs-alynx` package.

## macOS

I install following dependencies with Homebrew (incomplete, I'll add more if I find something missing):

```shell
$ brew install autoconf automake gcc pkg-config libtool libgccjit tree-sitter gmp gnutls texinfo mailutils sqlite3
```

If there is no `configure` script, run following command to generate it:

```shell
$ ./autogen.sh git && ./autogen.sh autoconf
```

Run `configure` with following options:

```shell
$ CFLAGS="-march=native -O2 -I/opt/homebrew/include -L/opt/homebrew/lib" ./configure \
	--with-ns \
	--without-x \
	--without-xwidgets \
	--without-xaw3d \
	--without-dbus \
	--without-gconf \
	--without-gsettings \
	--without-libotf \
	--without-m17n-flt \
	--without-compress-install \
	--with-native-compilation=aot \
	--with-tree-sitter \
	--with-sqlite3 \
	--with-libgmp \
	--with-gnutls \
	--with-xml2 \
	--with-webp \
	--with-rsvg \
	--with-mailutils
```

Because Homebrew installs packages to `/opt/homebrew` on Apple Silicon machines, `CFLAGS` is needed to find headers and libraries. You may or may not add `CC="gcc-15"` to use the real GCC installed by Homebrew (Homebrew always install GCC binary with suffix, so you need to change this when GCC release new version), because using Clang is OK for building Emacs.

Then compile all sources, and create a `Emacs.app` under `nextstep` dir so we can install it:

```shell
$ make -j 8
$ make install
```

You may need to replace `make` with `make bootstrap` sometimes.

Then copy `nextstep/Emacs.app` to `Applications` folder.

You could set following `PATH` to run `Emacs` and `emacsclient` binary from shell:

```bash
# The actual binary is called `Emacs`, but macOS is not case sensitive.
export PATH="/Applications/Emacs.app/Contents/MacOS:/Applications/Emacs.app/Contents/MacOS/bin:${PATH}"
```

But I suggest to use script wrappers, because the binary is called `Emacs` instead of `emacs`, which is inconvenient.

Native compilation may fail on macOS with `ld: library not found for emutls_w`, that is because the default `gcc` binary on macOS is Clang which is different from GCC for some behavior and libraries. The easiest way to fix that is run Emacs in shell with `CC="gcc-15"` environment variable to let it find the real GCC, you don't need to do this every time because native compilation only happens when the compiled cache is outdated or cleared.

### macOS Script Wrappers

You could create a `emacs` script with following content to run Emacs from shell:

```bash
#!/bin/bash

# Use GNU coreutils.
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:${PATH}"
# Use GNU grep.
export PATH="/opt/homebrew/opt/grep/libexec/gnubin:${PATH}"
# Use GNU find.
export PATH="/opt/homebrew/opt/findutils/libexec/gnubin:${PATH}"
# Use GNU sed.
export PATH="/opt/homebrew/opt/gnu-sed/libexec/gnubin:${PATH}"
# Use GNU tar.
export PATH="/opt/homebrew/opt/gnu-tar/libexec/gnubin:${PATH}"
# Self built Emacs.app.
# The actual binary is called `Emacs`, but macOS is not case sensitive.
export PATH="/Applications/Emacs.app/Contents/MacOS:/Applications/Emacs.app/Contents/MacOS/bin:${PATH}"
/Applications/Emacs.app/Contents/MacOS/Emacs "${@}"
```

You could create a `emacsclient` script with following content to run Emacs client from shell:

```bash
#!/bin/bash

# Use GNU coreutils.
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:${PATH}"
# Use GNU grep.
export PATH="/opt/homebrew/opt/grep/libexec/gnubin:${PATH}"
# Use GNU find.
export PATH="/opt/homebrew/opt/findutils/libexec/gnubin:${PATH}"
# Use GNU sed.
export PATH="/opt/homebrew/opt/gnu-sed/libexec/gnubin:${PATH}"
# Use GNU tar.
export PATH="/opt/homebrew/opt/gnu-tar/libexec/gnubin:${PATH}"
# Self built Emacs.app.
# The actual binary is called `Emacs`, but macOS is not case sensitive.
export PATH="/Applications/Emacs.app/Contents/MacOS:/Applications/Emacs.app/Contents/MacOS/bin:${PATH}"
/Applications/Emacs.app/Contents/MacOS/bin/emacsclient "${@}"
```

### macOS Shortcuts

You could create a shortcut on macOS with Shortcuts.app so you could call `emacsclient` everywhere with a keybinding, to achieve this, you need such a script because Shortcuts.app won't inherit your shell environment variables:

```bash
#!/bin/bash

# Use GNU coreutils.
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:${PATH}"
# Use GNU grep.
export PATH="/opt/homebrew/opt/grep/libexec/gnubin:${PATH}"
# Use GNU find.
export PATH="/opt/homebrew/opt/findutils/libexec/gnubin:${PATH}"
# Use GNU sed.
export PATH="/opt/homebrew/opt/gnu-sed/libexec/gnubin:${PATH}"
# Use GNU tar.
export PATH="/opt/homebrew/opt/gnu-tar/libexec/gnubin:${PATH}"
# Self built Emacs.app.
# The actual binary is called `Emacs`, but macOS is not case sensitive.
export PATH="/Applications/Emacs.app/Contents/MacOS:/Applications/Emacs.app/Contents/MacOS/bin:${PATH}"
# Make sure it can find Emacs and socket when calling from Shortcuts.
export TMPDIR="$(getconf DARWIN_USER_TEMP_DIR)"

# Supress outputs and results otherwise Shortcuts.app will send notification.
/Applications/Emacs.app/Contents/MacOS/bin/emacsclient \
	--create-frame \
	--alternate-editor= \
	--eval '(do-applescript "tell application \"Emacs\" to activate")' >/dev/null 2>&1 || true
```

If you choose some special keybindings in Shortcuts.app, it may add extra keys so your keybindings won't work, that could be fixed by directly changing the keybinding of this shortcut in Keyboard Settings.

# Note

## Indentation Handling

There are two helper functions to choose using tabs or spaces and set `indent-offset`. If you want to use tabs, press `C-c i TAB` or `M-x indent-tabs`, and it will ask you for `indent-offset`'s value. If you want to use spaces, press `C-c i SPC` or `M-x indent-spaces`, and it will ask you for `indent-offset`'s value.

You may find that many articles tell you to modify `tab-width`, but this is not correct. You may use other editors that use `tab-width` as `indent-offset`, but this is not correct, either. To be clear, "using tab to indent" does not mean never using spaces, it means "if total indent levels is larger than `tab-width`, put tabs here and use spaces for trailing length that smaller than `tab-width`".

For example, projects like GTK use 2 as `indent-offset` and 8 as `tab-width`, and they do use tab, if you have a code block that has 5 indent levels, it's actually using 1 tab and 2 spaces. And if you are using editors that mix `indent-offset` and `tab-width`, and you set `tab-width` to 2, you will find that this code block is wrongly placed in 2 indent levels. You should use `M-x indent-tabs RET 2 RET` for those projects.

If you really want to modify `tab-width`, you can press `C-c i w` or `M-x set-tab-width`, but I suggest that if you want to set `tab-width` to value other than 8, you should just use spaces to indent, which means you'll never have tabs in your files, because most projects assume `tab-width` is 8 and just use spaces if they think 8 is too long.

There is an indicator on mode line, first is `TAB` or `SPC`, second is `indent-offset`, third is `tab-width`.
