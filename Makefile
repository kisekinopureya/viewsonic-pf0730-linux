PREFIX ?= /usr
LIBWACOM_DIR = $(DESTDIR)$(PREFIX)/share/libwacom
HWDB_DIR = $(DESTDIR)/etc/udev/hwdb.d

TABLET_FILE = viewsonic-pf0730-e0ww.tablet
HWDB_FILE = 99-viewsonic-tablet.hwdb

.PHONY: install uninstall reload

install:
	@echo "Installing libwacom definition..."
	install -Dm644 $(TABLET_FILE) $(LIBWACOM_DIR)/$(TABLET_FILE)

	@if [ -f "$(HWDB_FILE)" ]; then \
		echo "Installing hwdb override..."; \
		install -Dm644 $(HWDB_FILE) $(HWDB_DIR)/$(HWDB_FILE); \
	fi

	@echo "Updating libwacom database..."
	libwacom-update-db || true

	@if [ -f "$(HWDB_FILE)" ]; then \
		echo "Updating hwdb database..."; \
		systemd-hwdb update; \
	fi

	@echo "Reloading udev..."
	udevadm control --reload
	udevadm trigger

	@echo "Done."

uninstall:
	@echo "Removing libwacom definition..."
	rm -f $(LIBWACOM_DIR)/$(TABLET_FILE)

	@if [ -f "$(HWDB_DIR)/$(HWDB_FILE)" ]; then \
		echo "Removing hwdb override..."; \
		rm -f $(HWDB_DIR)/$(HWDB_FILE); \
	fi

	@echo "Updating databases..."
	libwacom-update-db || true
	systemd-hwdb update || true

	udevadm control --reload
	udevadm trigger

	@echo "Uninstalled."

