# UI-01 — HUD Codex Handoff Checklist

## Objective

Use this checklist when implementing the HUD so the result matches the design spec and remains consistent with the rest of the Riftgun Bastion UI system.

## 1) Visual Requirements

- [ ] Dark iron panel surfaces
- [ ] Brass border framing
- [ ] Cyan as the main positive accent
- [ ] Amber as low-ammo / warning accent
- [ ] Red as critical damage / empty ammo accent
- [ ] Thin, industrial HUD presence
- [ ] No heavy decorative framing that competes with gameplay

## 2) Layout Requirements

- [ ] HP bar anchored top-left
- [ ] Posture bar placed below HP bar
- [ ] Weapon icon anchored top-right
- [ ] Ammo label aligned with weapon icon
- [ ] Execute prompt centered on screen
- [ ] Weapon swap hint bottom-right
- [ ] Rift Cell counter bottom-right below swap hint
- [ ] All spacing aligned to the 8 px grid

## 3) Behaviour Requirements

- [ ] HP changes tween smoothly
- [ ] HP flashes red on damage
- [ ] HP pulses when low
- [ ] Posture bar appears only during combat damage output
- [ ] Posture bar pulses on break
- [ ] Weapon icon animates on swap
- [ ] Ammo updates instantly on fire
- [ ] Ammo turns amber at low threshold
- [ ] Ammo flashes red at zero
- [ ] Execute prompt appears within 0.3s of valid break state
- [ ] Rift Cell counter bounces on pickup

## 4) Implementation Requirements

- [ ] Use a `CanvasLayer` for the HUD
- [ ] Use `Control`-based scene structure
- [ ] Prefer anchors and containers over fixed screen coordinates
- [ ] Use Tweens for all visible motion feedback
- [ ] Bind HUD state to signals rather than polling where possible
- [ ] Keep HUD assets separate from gameplay scenes

## 5) Asset Requirements

- [ ] HP bar fill and frame textures
- [ ] Posture bar fill and frame textures
- [ ] Weapon silhouette textures
- [ ] Ammo icon texture
- [ ] Execute icon texture
- [ ] Weapon swap icon texture
- [ ] Rift Cell icon texture
- [ ] Monospace HUD numeric font

## 6) Verification Questions for Codex

Before marking the HUD complete, confirm:
- [ ] Does it remain readable at TV distance?
- [ ] Does it preserve combat visibility in bright and dark rooms?
- [ ] Do state changes feel immediate but not jittery?
- [ ] Does the prompt appear and disappear at the correct times?
- [ ] Do the colors clearly communicate health, warning, and reward states?

## 7) Acceptance Snapshot

The HUD is ready when the player can, at a glance:
- read current health
- understand enemy posture pressure
- identify the active weapon
- know the remaining ammo
- recognize execute availability
- track Rift Cell collection

## 8) Handoff Summary

If any of these items are missing, the HUD is not ready for the vertical slice. The goal is clarity first, polish second, effect density last.
