PREFIX ?= /usr
DESTDIR ?=

DATADIR := $(PREFIX)/share
UUID := CinnaFrost@tylerlmelton
EXT_DIR := $(DATADIR)/cinnamon/extensions/$(UUID)
LOCALE_DIR := $(DATADIR)/locale

.PHONY: all install uninstall clean

all:
	@true

install:
	# 1. Extension metadata, docs, and icon
	install -d "$(DESTDIR)$(EXT_DIR)"
	install -d "$(DESTDIR)$(EXT_DIR)/6.0"
	install -d "$(DESTDIR)$(EXT_DIR)/6.0/icons"
	install -m 0644 metadata.json icon.png LICENSE README.md "$(DESTDIR)$(EXT_DIR)/"
	ln -sf 6.0/settings-schema.json "$(DESTDIR)$(EXT_DIR)/settings-schema.json"

	# 2. Extension JS, shaders, schema, custom settings widgets, and icons
	install -m 0644 6.0/*.js 6.0/*.glsl 6.0/settings-schema.json "$(DESTDIR)$(EXT_DIR)/6.0/"
	install -m 0755 6.0/CustomWidgets.py "$(DESTDIR)$(EXT_DIR)/6.0/CustomWidgets.py"
	install -m 0644 6.0/icons/*.png "$(DESTDIR)$(EXT_DIR)/6.0/icons/"

	# 3. Compiled translations
	for po in po/*.po; do \
		[ -f "$$po" ] || continue; \
		lang=$$(basename "$$po" .po); \
		install -d "$(DESTDIR)$(LOCALE_DIR)/$$lang/LC_MESSAGES"; \
		msgfmt -o "$(DESTDIR)$(LOCALE_DIR)/$$lang/LC_MESSAGES/$(UUID).mo" "$$po"; \
	done

uninstall:
	rm -rf "$(DESTDIR)$(EXT_DIR)"
	for po in po/*.po; do \
		[ -f "$$po" ] || continue; \
		lang=$$(basename "$$po" .po); \
		rm -f "$(DESTDIR)$(LOCALE_DIR)/$$lang/LC_MESSAGES/$(UUID).mo"; \
	done

clean:
	@true
