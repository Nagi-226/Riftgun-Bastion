# Art Bible - Riftgun Bastion

## Visual Direction

Riftgun Bastion uses high-contrast biomechanical prison imagery: black iron, amber lights, surgical greens, exposed organic textures, and bright rift-blue weapon energy. It should feel hostile but readable.

## Style Target

- 2D side-view action.
- Pixel-inspired or clean HD sprite style, depending on engine tests.
- Strong silhouettes over texture detail.
- Bright attacks and hazards against darker scenery.
- No direct imitation of Dead Cells assets or characters.

## Palette Direction

| Use | Color Family |
| --- | --- |
| Background depth | dark blue, charcoal, muted green |
| Metal structures | oxidized iron, dirty brass, cold grey |
| Organic corruption | bruised purple, sick green, dark red |
| Player energy | cyan, electric blue, white flash |
| Enemy warning | amber, orange, toxic yellow |
| Critical danger | red-orange |

## Player Silhouette

The hero should read instantly:

- Lean gunner body.
- Short coat or segmented armor.
- Bright rift core on chest or weapon.
- Clear weapon pose in side view.
- Avoid oversized capes or FX that hurt hitbox readability.

## Enemy Silhouettes

- Crawler: low, fast, clawed.
- Rifle guard: upright, angular, weapon-forward.
- Flying leech: small, hovering, organic wings or sacs.
- Spore Warden: bulky jailer shape, fungal shoulders, heavy arm for slam.

## Animation Rules

- Body sheets should stay centered and stable.
- Wide muzzle flashes, projectiles, impacts, dust, and slash/energy arcs should be separate FX sheets.
- Attack readability beats animation complexity.
- Idle and run should establish body scale; combat sheets must match within roughly 10-15%.

## Map Rules

Side-scroll maps should use the Agent Sprite Forge side_scroll_mode approach:

- Parallax scenery layers are background-only.
- Platforms, doors, hazards, pickups, and checkpoints are separate runtime objects.
- Collision metadata must not be inferred from background pixels.
- Stage canvas should keep a consistent aspect ratio, initially 1536x864 for art planning.

## Asset Priorities

1. Hero idle/run/jump/dash/shoot/hurt/death.
2. Pulse pistol projectile, muzzle flash, impact.
3. Scatter Breach muzzle cone, pellet, impact.
4. Three enemy sprites and death FX.
5. Outer Cell Block parallax layers.
6. Platform strips and hazard objects.
7. Spore Warden boss bundle.
