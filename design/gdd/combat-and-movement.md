# Combat And Movement GDD

## Movement Goals

The player should feel agile, precise, and slightly dangerous to control. Movement must support aggressive shooting and room traversal.

## Initial Movement Kit

| Action | Purpose | Notes |
| --- | --- | --- |
| Run | Baseline traversal | Responsive acceleration with limited skid |
| Jump | Vertical routing | Tunable coyote time and jump buffer |
| Double jump | Air correction | Unlocked by default for prototype speed |
| Dash | Burst reposition | Short invulnerability window, cooldown-based |
| Drop-through | Platform control | Required for layered combat rooms |
| Wall kick | Advanced traversal | Optional for vertical slice if time allows |

## Combat Goals

Combat should reward movement, target priority, and quick execution decisions.

## Combat Verbs

- Primary fire: reliable weapon attack.
- Secondary fire: cooldown or resource-based burst.
- Dash: evade and reposition.
- Melee interrupt: close-range emergency option.
- Execute: trigger on broken enemies to recover small ammo or shield.

## Break-State System

Enemies have health and posture. Sustained fire, weak-point hits, or interrupt attacks reduce posture. When posture reaches zero, the enemy enters break state:

- Brief visual glow.
- Reduced movement.
- Execution prompt if player is close enough.
- Short timer before recovery.

Vertical slice rule: break state should be simple and highly visible.

## Starting Weapons

### Pulse Pistol

- Role: default precision weapon.
- Range: medium-long.
- Fire pattern: steady semi-auto or light auto.
- Strength: reliable, ammo efficient.
- Weakness: lower burst damage.

### Scatter Breach

- Role: close-range burst shotgun.
- Range: short.
- Fire pattern: cone pellets.
- Strength: posture damage and crowd control.
- Weakness: reload or cooldown vulnerability.

## First Enemy Set

### Rift Crawler

- Role: melee pressure.
- Behavior: approaches, lunges, recovers.
- Counter: jump over, dash through, shotgun break.

### Rust Rifle Guard

- Role: lane control.
- Behavior: aims, telegraphs, fires straight shot.
- Counter: break line of sight, interrupt during aim.

### Flying Leech

- Role: aerial harassment.
- Behavior: hovers, dives, retreats.
- Counter: pistol tracking, jump shot, dash away from dive.

## Mini-Boss: Spore Warden

- Role: first gatekeeper.
- Attacks:
  - Spore burst projectile spread.
  - Ground slam shockwave.
  - Summon two crawlers at phase threshold.
- Prototype phases:
  - Phase 1: ranged pressure and slam.
  - Phase 2: faster cooldowns plus crawler summon.

## Feel Targets

- Player death should feel fair.
- Enemy attacks must telegraph before damage.
- Hit pause should be brief but noticeable.
- Screen shake should support feedback, not obscure hazards.
- Bullets and hazards must remain readable against backgrounds.
