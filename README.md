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

[omarchy-spaces](https://github.com/cfarfan/omarchy-spaces) drives it: its `snap.lua` snaps a
window dragged to an edge or corner, using [hypr-dragevents](https://github.com/cfarfan/hypr-dragevents)
to know when the drag ends.

## Install

```bash
git clone https://github.com/cfarfan/omarchy-snap-preview.git ~/.config/omarchy/plugins/cfarfan.snap-preview
omarchy plugin enable cfarfan.snap-preview
```

## License

[MIT](LICENSE)
