# Asset Pipeline - Agent Sprite Forge

## Status

Agent Sprite Forge has been copied into the Codex user skills directory:

- `C:\Users\FJL03\.codex\skills\generate2dsprite`
- `C:\Users\FJL03\.codex\skills\generate2dmap`

Restart Codex before expecting these skills to appear in the active skill list.

Source repository path:

`E:\AISkills\agent-sprite-forge-skill`

## Skill Use

Use `generate2dsprite` for:

- Player animation sheets.
- Enemy animation sheets.
- Boss sheets.
- Weapon muzzle flashes.
- Projectiles.
- Impacts.
- Death bursts.
- Pickups and compact props.

Use `generate2dmap` for:

- Side-scroller parallax layers.
- Platform object planning.
- Hazard, door, checkpoint, exit, and spawn metadata.
- Layered previews and collision manifests.

## Side-Scroller Map Pipeline

For Riftgun Bastion, use side_scroll_mode:

- visual_model: parallax_layers
- runtime_object_model: platform_objects + interactive_scene_objects + scene_hooks
- collision_model: precise_shapes
- engine_target: Godot 4 or project-native until engine is confirmed
- initial stage_canvas: 1536x864

## First Asset Batch

### Player

- idle, 4 frames, side view.
- run, 6 frames, side view.
- jump, 4 frames, side view.
- dash, 4 frames, side view.
- shoot body, 4 frames, side view.
- hurt, 4 frames, side view.

Important: body sheets only. Keep muzzle flash and projectiles separate.

### Weapons And FX

- Pulse Pistol muzzle flash.
- Pulse Pistol projectile loop.
- Pulse Pistol impact spark.
- Scatter Breach muzzle cone.
- Scatter Breach pellet projectile.
- Break-state glow.
- Enemy death burst.

### Enemies

- Rift Crawler: idle, run/lunge, hurt/death.
- Rust Rifle Guard: idle, aim/shoot, hurt/death.
- Flying Leech: hover, dive, death.

### Map

- Outer Cell Block sky/far background.
- Mid background with fortress silhouettes.
- Near background with prison machinery.
- Foreground overlay, optional.
- Platform strip: left, middle, right, broken variant.
- Acid hazard strip.
- Door gate.
- Checkpoint pod.

## QC Rules

- Use solid magenta raw backgrounds for sprite generation.
- Reject body sheets with edge touches.
- Reject sheets where the body scale drifts heavily between frames.
- Do not include wide detached FX in player body sheets.
- Keep projectiles and impacts separate from character sheets.
- For side-scroll maps, background layers must not contain collidable platforms or gameplay objects.

## Output Organization

Generated assets should eventually land under:

```text
assets/_generated/
  player/
  enemies/
  boss/
  weapons/
  fx/
  maps/outer-cell-block/
```

Do not manually edit generated raw assets in place. Keep raw, processed, and accepted runtime versions separate.
