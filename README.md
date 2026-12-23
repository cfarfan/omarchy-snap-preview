# omarchy-snap-preview

**The Windows Snap preview for [Omarchy](https://omarchy.org/):** a translucent box, in your
theme's accent colour, showing where a dragged window will land.

It's an Omarchy shell overlay plugin (Quickshell/QML). It never takes the keyboard and lets every
click through, and the box glides between zones as the pointer moves.

## Driving it

The plugin only draws the box; your Hyprland config decides when and where. Summon it with the
box in the monitor's logical pixels, and hide it when the drag leaves the snap zones or ends:

```bash
omarchy-shell shell summon cfarfan.snap-preview '{"monitor":"eDP-1","x":10,"y":36,"w":785,"h":954}'
omarchy-shell shell hide cfarfan.snap-preview
```

It was written for a Windows-style Snap Lua config (drag to an edge or corner, release to snap)
that uses [hypr-dragevents](https://github.com/cfarfan/hypr-dragevents) to know when a drag ends.
That config is not part of this repo.

## Install

```bash
git clone https://github.com/cfarfan/omarchy-snap-preview.git ~/.config/omarchy/plugins/cfarfan.snap-preview
omarchy plugin enable cfarfan.snap-preview
```

## License

[MIT](LICENSE)
