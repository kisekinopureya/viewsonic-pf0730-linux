# ViewSonic PF0730-E0WW – Linux Support Files

**libwacom definition** and **udev hwdb override** for:

- **Device:** PF0730-E0WW  
- **USB ID:** `0543:e667`  
- **Manufacturer:** ViewSonic

---

## Overview

This repository provides the necessary files to ensure proper Linux desktop support for the ViewSonic PF0730-E0WW graphics tablet.

## Files Included

| File | Purpose |
|------|----------|
| `viewsonic-pf0730-e0ww.tablet` | libwacom device definition |
| `99-viewsonic-tablet.hwdb` | Adds ABS resolution so libinput accepts the device |
| `Makefile` | Install / uninstall helper |

---

## Requirements

- libwacom
- udev (systemd-hwdb)

---

## Installation

From the project directory:

```
# make install
```

This will:

- Install the libwacom definition to /usr/share/libwacom
- Install the hwdb override to /etc/udev/hwdb.d
- Update the libwacom database
- Update the hwdb database
- Reload udev rules

After installation:

 1. Unplug the tablet

 2. Plug it back in

## Uninstall

```
# make uninstall
```
