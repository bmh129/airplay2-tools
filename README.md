# airplay2-tools

Desktop tools for a Fedora Silverblue (GNOME) machine running
[shairport-sync](https://github.com/mikebrady/shairport-sync) as an AirPlay 2 receiver.

The preference here is to reuse existing open-source pieces and only write glue.

## Now-playing window from the GNOME media card

Clicking the AirPlay media card (in the clock / notification menu) opens
[Turntable](https://codeberg.org/GeopJr/Turntable), which shows the cover art and track
metadata in a resizable window.

How it fits together:

- shairport-sync is built with `--with-mpris-interface --with-dbus-interface` and its config
  sets `mpris_service_bus = "session";` so GNOME sees it as a media player.
- Its MPRIS interface reports `DesktopEntry=shairport-sync`. When the card is clicked, GNOME
  Shell launches `shairport-sync.desktop` if it exists. That file's `Name` and `Icon` also
  become the card's header.
- `desktop/shairport-sync.desktop` launches Turntable. It is hidden from the app grid.

### Install

```sh
flatpak install --user -y flathub dev.geopjr.Turntable
./install.sh
```

## License

GPL-2.0. See [LICENSE](LICENSE).
