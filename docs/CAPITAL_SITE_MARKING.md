# Capital Site Marking

Mission 201 translates the approved coordinate blueprint into temporary in-world labels before permanent construction.

## Marker design

The layout uses invisible, invulnerable marker armor stands with glowing names. They do not alter terrain, block movement, spawn drops, or persist after the cleanup function removes them.

Markers identify:

- Four wall corners
- Primary south gate
- Three reserved gates
- Central plaza
- Government District
- Cobblemon Research HQ
- Starter / Upper Ward
- Core Services
- League and Training District
- Cobblemon Adventure HQ
- South Housing / Crafts area

## Commands

Place or refresh all markers:

```mcfunction
function minecrafter:capital_layout_markers
```

Remove every temporary marker:

```mcfunction
function minecrafter:capital_layout_clear
```

## Player scale review

1. Begin at the existing starter courtyard.
2. Walk to the Central Plaza marker at `-208, -208`.
3. Walk south to Adventure HQ and the primary gate.
4. Walk west through the League and Training District and judge whether a stadium plus challenge buildings fit naturally.
5. Walk north through Government, Research, and Starter anchors.
6. Visit all four wall corners and judge total travel time and perceived city scale.
7. Confirm the south gate can be found naturally from the plaza.
8. Confirm Adventure HQ and Research HQ feel like separate sections.
9. Confirm sufficient residential space remains.

Mission 201 is accepted only after the layout feels appropriately capital-sized in-game. Coordinate changes discovered here must amend the blueprint before permanent construction.

## Validation status

Player-validated July 22, 2026:

- Overall capital scale: pass
- District separation and navigation distances: pass
- League and Training District capacity: pass
- Separate Adventure and Research HQ locations: pass
- Housing and future population capacity: pass
- Primary south gate placement: pass
