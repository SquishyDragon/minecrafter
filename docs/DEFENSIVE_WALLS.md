# Defensive Walls

Mission 202 constructs the permanent capital defenses from approved modular sections.

## Interior construction datum

The buildable interior is graded to `Y=70` between the inner wall setbacks (`x/z = -284…-132`). The existing starter courtyard and its immediate envelope (`x/z = -174…-146`) are preserved. The grading function installs a stone sub-base, two dirt layers, and a grass surface, while leaving the permanent walls, towers, and south gate untouched.

Run `function minecrafter:capital_interior_grade` only as a deliberate world-build operation. Force-load the capital chunks before running it when no player is nearby. A full world backup is required first because the operation replaces natural terrain and clears blocks above the construction datum.

## Prototype

The first permanent module is a 12-block south-wall segment immediately west of the future primary gate:

- Footprint: `x=-224…-213`, `z=-290…-286`
- Foundation: deepslate brick mass down to Y60
- Main body: stone brick with a polished-deepslate exterior face
- Thickness: five blocks
- Patrol deck: Y85
- Parapets and alternating crenellations: Y86–87
- Interior lanterns and restrained copper identification accents

The wall holds a consistent defensive terrace through the relatively level gate area instead of copying every one-block terrain variation. Later sections may step between terraces where the natural grade changes materially.

## Prototype acceptance test

1. Approach from outside the south wall and judge whether it feels defensible and imposing.
2. Approach from inside and confirm the wall does not overwhelm the district scale.
3. Inspect the stone/deepslate/copper palette in daylight and darkness.
4. Walk the patrol deck and confirm at least three clear blocks remain between parapets.
5. Confirm lighting is sufficient without flooding the Frontier.
6. Confirm the segment aligns naturally with the future primary gate at `x=-208`.

The module must be approved before it is repeated around the perimeter. Mission 202 remains incomplete until walls, towers, gatehouse, walkways, and lighting are all constructed and tested.

## Approved terrain strategy

The prototype was player-approved on July 22, 2026. The full perimeter uses broad stepped terraces rather than flattening the landscape or copying every one-block grade change. The northeast mountain is incorporated as a high citadel corner reaching approximately Y132, while southern and western defenses remain near Y78–94.

Straight sections and towers are generated through reusable datapack macro functions. This keeps the material order, five-block thickness, patrol deck, and parapet dimensions consistent while allowing each terrace to specify its own elevation.

Large terrace changes use enclosed masonry access towers with internal scaffolding shafts. This preserves a defensible silhouette and avoids unsafe exterior staircases on elevation changes of up to 23 blocks. Corner, citadel, and gatehouse roofs receive safety parapets, and patrol lighting is spaced around the perimeter without illuminating the entire Frontier.

The primary south gate remains open for the MVP travel loop but now visibly includes a raised iron portcullis, suspension chains, heavy timber leaves stored open against the gatehouse walls, and a copper crest. A future gameplay mission may add gate controls or siege behavior; Phase 2 does not introduce an automated locking system.

## Permanent gameplay boundary

The completed walls replace the MVP courtyard buffer as the gameplay boundary. The full interior (`x/z = -285…-131`) is the Sanctuary: it is protected, blocks wild Pokémon spawns, and removes wild Pokémon that enter through the gate. The Frontier extends 96 blocks outward from the nearest wall, followed by the unrestricted Wilderness. Tutorial leave-and-return detection now changes at the wall boundary.
