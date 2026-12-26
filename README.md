KDE Plasma Widget (Plasmoid) to show the current mic status.
Just needed something simple to show if my mic is muted on my panel.

Config allows for choosing custom icons and toggling icon display if mic is inactive.


## Usage

For first installation, clone the repo then,
```
kpackagetool6 --type Plasma/Applet --install plasmoid-micstatus/package
```

Then just add it through `Add or Manage Widgets` in your panel.

To update, `git pull` then,
```
kpackagetool6 --type Plasma/Applet --upgrade plasmoid-micstatus/package
```
