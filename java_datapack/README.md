# Architect NPC Data Pack for Minecraft Java Edition

A comprehensive data pack for Minecraft Java Edition (1.21+) featuring an Architect NPC system that allows players to build 18 pre-designed structures with emerald-guided placement.

## Features

- **18 Buildable Structures**: Residential, Agricultural, Industrial, Decorative, and Game Mechanic buildings
- **Emerald-Guided Following**: NPCs follow players holding emeralds; dropping emeralds sets build origin
- **Build Queue**: Schedule up to 5 structures to build sequentially
- **Material Validation**: Pre-build inventory checking with cost breakdowns
- **Multi-Player Support**: Independent NPCs per player with ownership tracking
- **Admin Controls**: Emergency stop, performance monitoring, and server management commands

## Installation

1. Download the `java_datapack` folder
2. Place it in your world's `datapacks` folder:
   - Singleplayer: `.minecraft/saves/<world_name>/datapacks/`
   - Server: `world/datapacks/`
3. Load the world or run `/reload` if already loaded
4. The data pack will initialize automatically

## Quick Start

1. **Summon an Architect NPC**:
   ```
   /function architect:npc/summon
   ```

2. **Make the NPC follow you**:
   - Hold an emerald in your main hand
   - The NPC will teleport to follow you

3. **Set build origin**:
   - Drop the emerald (switch to a different item)
   - The NPC will mark your current position as the build origin

4. **Open the build menu**:
   ```
   /trigger architect_menu
   ```

5. **Select and build**:
   - Choose a structure category
   - Select a specific building
   - The structure will be built at your origin point

## Available Structures

### Residential Buildings
| Structure | Dimensions | Cost |
|-----------|------------|------|
| Mansion | 25x25x26 | 75 emeralds |
| Townhouse | 17x17x21 | 50 emeralds |
| Cottage | 13x13x15 | 30 emeralds |
| Skyscraper | 18x18x48 | 100 emeralds |

### Agricultural Structures
| Structure | Dimensions | Cost |
|-----------|------------|------|
| Farm | 27x27x9 | 45 emeralds |
| Greenhouse | 17x17x9 | 35 emeralds |
| Apiary | 15x15x14 | 35 emeralds |
| Livestock Pen | 25x25x12 | 50 emeralds |

### Industrial Structures
| Structure | Dimensions | Cost |
|-----------|------------|------|
| XP Grinder | 25x25x26 | 80 emeralds |
| Smeltery | 17x17x16 | 60 emeralds |
| Storage Unit | 13x13x12 | 40 emeralds |
| Brewery | 15x15x17 | 55 emeralds |

### Decorative Structures
| Structure | Dimensions | Cost |
|-----------|------------|------|
| Village Extension | 25x25x20 | 70 emeralds |
| Fountain | 17x17x11 | 35 emeralds |
| Tower | 15x15x65 | 85 emeralds |
| Dock | 22x22x18 | 60 emeralds |

### Game Mechanics
| Structure | Dimensions | Cost |
|-----------|------------|------|
| Enchanting Room | 17x17x13 | 65 emeralds |
| Nether Portal Hub | 15x15x12 | 50 emeralds |

## Commands

### Player Commands
- `/trigger architect_menu` - Open the build menu
- `/trigger architect_build set <id>` - Select a specific structure
- `/function architect:npc/summon` - Spawn a new Architect NPC

### Admin Commands
- `/function architect:admin_panel` - Open admin control panel
- `/function architect:init` - Re-initialize the data pack
- `/kill @e[tag=architect_npc]` - Remove all NPCs
- `/kill @e[tag=architect_origin]` - Clear all origin points

## Technical Details

### Scoreboard Objectives
- `architect_queue` - Build queue management
- `architect_cost` - Build cost tracking
- `architect_time` - Build timing
- `architect_builds` - Total builds counter
- `architect_status` - NPC status tracking
- `architect_owner` - NPC ownership for multiplayer
- `architect_menu` - Menu trigger
- `architect_build` - Build selection trigger

### Tags
- `architect_npc` - Marks Architect NPC entities
- `architect_origin` - Marks build origin points
- `holding_emerald` - Players holding emeralds
- `following` - NPCs currently following players

## Compatibility

- **Minecraft Version**: 1.21+ (pack_format 48)
- **Java Edition**: Required (not compatible with Bedrock)
- **Multiplayer**: Fully supported with ownership tracking

## Differences from Bedrock Behavior Pack

This Java Edition data pack replaces the previous Bedrock behavior pack with the following key differences:

1. **Entity System**: Uses villagers with custom NBT instead of custom entities
2. **Detection**: Uses `execute if items` instead of `hasitem` selectors
3. **Menus**: Uses trigger objectives with tellraw click events instead of entity interaction events
4. **Syntax**: Uses Java Edition command syntax throughout

## Troubleshooting

### NPC not following?
- Ensure you're holding an emerald in your main hand
- Check that the NPC is within 20 blocks

### Build menu not opening?
- Run `/trigger architect_menu` to enable the trigger
- Ensure you have permission to use triggers

### Origin point not setting?
- Drop the emerald (switch to a different item in your hotbar)
- The NPC will mark the location when you stop holding the emerald

## License

This data pack is provided as-is for use in Minecraft Java Edition worlds.

## Credits

Converted from Bedrock Edition behavior pack to Java Edition data pack.
