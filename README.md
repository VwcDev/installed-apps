# installed-apps

List every installed program with version, publisher and date. Export to CSV or a winget file you can reinstall from.

Lists every installed program on the machine (64-bit, 32-bit and per-user installs) with version, publisher and install date, straight from the uninstall registry keys. Optionally exports a winget file so you can reinstall most of it on a new PC with one command.

## Usage

```
installed-apps
installed-apps --csv              # also write apps-<PC name>.csv
installed-apps --winget           # also write winget-<PC name>.json
winget import winget-MYPC.json    # on the new machine
```

## Notes

- Hidden system components and updates are left out, so the list matches what you see in Apps & features.
- Programs that did not come from a winget source are skipped in the winget export. Keep the CSV for those.

## Install

Download `installed-apps.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
