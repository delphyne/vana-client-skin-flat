# vana-client-skin-flat: Flat, a theme for vana-client's modern interface (a flat look).
#
#   make install      check the theme, then link this folder into vana-client's themes folder as "Flat"
#   make uninstall    remove that link
#   make check        theme.toml as the client reads it (tools/check_theme.py)
#   make art          draw the sprites in art/ again (tools/make_art.py), after a change to its colours
#   make shot         pictures of the interface in this theme, without the game (needs a vana-client with themes)
#
# The Python tools use the standard library only (3.11 or newer, for tomllib).
#
# THEMES_DIR overrides where the client keeps its themes; THEME_NAME the link's name, which is the theme's name.

THEME_NAME ?= Flat
PYTHON ?= python3
VANA_CLIENT_REPO ?= $(CURDIR)/../vana-client
VANA_CLIENT ?= $(VANA_CLIENT_REPO)/target/release/vana-client

# vana-client's data folder (dirs::data_dir): macOS ~/Library/Application Support, Linux $XDG_DATA_HOME or
# ~/.local/share; its themes are in vana-client/themes there (theme.rs themes_dir).
UNAME := $(shell uname -s)
ifeq ($(UNAME),Darwin)
  DATA_DIR := $(HOME)/Library/Application Support
else
  DATA_DIR := $(if $(XDG_DATA_HOME),$(XDG_DATA_HOME),$(HOME)/.local/share)
endif
THEMES_DIR ?= $(DATA_DIR)/vana-client/themes
LINK = $(THEMES_DIR)/$(THEME_NAME)

.DEFAULT_GOAL := help
.PHONY: help install uninstall check check-python art shot

help:
	@echo "make install     check the theme, then link it into $(THEMES_DIR) as '$(THEME_NAME)'"
	@echo "make uninstall   remove that link"
	@echo "make check       theme.toml as the client reads it"
	@echo "make art         draw art/ again (tools/make_art.py)"
	@echo "make shot        pictures in this theme into $(SHOT_DIR) ($(SHOT_SIZE); vana-client: $(VANA_CLIENT))"

check-python:
	@command -v $(PYTHON) >/dev/null || { echo "$(PYTHON) not found: install Python 3.11 or newer" >&2; exit 1; }
	@$(PYTHON) -I -c 'import sys; sys.exit(0 if sys.version_info >= (3, 11) else "Python 3.11 or newer is needed (tomllib); found " + sys.version.split()[0])'

check: check-python
	@$(PYTHON) -I tools/check_theme.py theme.toml

# A link, not a copy: `git pull` here updates the theme, and the client reads it again within a second. An existing
# link is repointed; anything else under that name is left alone.
install: check
	@mkdir -p "$(THEMES_DIR)"
	@if [ -L "$(LINK)" ]; then \
	  ln -sfn "$(CURDIR)" "$(LINK)" && echo "relinked $(LINK) -> $(CURDIR)"; \
	elif [ -e "$(LINK)" ]; then \
	  echo "$(LINK) exists and is not a link: move it away first, or install under another name: make install THEME_NAME=..." >&2; exit 1; \
	else \
	  ln -s "$(CURDIR)" "$(LINK)" && echo "linked $(LINK) -> $(CURDIR)"; \
	fi
	@echo "In the client: Settings > Interface > Theme, pick $(THEME_NAME)."

uninstall:
	@if [ -L "$(LINK)" ] && [ "$$(readlink "$(LINK)")" = "$(CURDIR)" ]; then \
	  rm "$(LINK)" && echo "removed $(LINK)"; \
	elif [ -e "$(LINK)" ] || [ -L "$(LINK)" ]; then \
	  echo "$(LINK) is not this folder's link; left alone" >&2; exit 1; \
	else \
	  echo "$(LINK) is not there"; \
	fi

art: check-python
	@$(PYTHON) -I tools/make_art.py

# The pictures read the theme from a folder holding only this one's link, so nothing else installed is used.
SHOT_DIR ?= build/shots
SHOT_SIZE ?= --width 1920 --height 1080 --scale 100
SHOT_FLAGS ?=
shot:
	@[ -x "$(VANA_CLIENT)" ] || { echo "$(VANA_CLIENT) not found: build vana-client, or make shot VANA_CLIENT=/path/to/vana-client" >&2; exit 1; }
	@mkdir -p "$(SHOT_DIR)/themes" && ln -sfn "$(CURDIR)" "$(SHOT_DIR)/themes/$(THEME_NAME)"
	@for v in hud settings mods kit; do \
	  flag="--$$v"; [ $$v = hud ] && flag=""; \
	  VANA_THEMES_DIR="$(SHOT_DIR)/themes" "$(VANA_CLIENT)" modern-shot $(SHOT_SIZE) $(SHOT_FLAGS) $$flag --theme "$(THEME_NAME)" --out "$(SHOT_DIR)/$$v.png" 2>/dev/null \
	    || { echo "modern-shot failed: this vana-client may not have themes" >&2; exit 1; }; \
	done
	@echo "pictures in $(SHOT_DIR)"
