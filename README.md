# 🏗️ Architect NPC Behavior Pack for Minecraft Bedrock Edition

A complete, production-ready Minecraft Bedrock Edition behavior pack featuring an intelligent Architect NPC that can build 18+ different structures using emerald guidance and advanced dialogue systems.

## ✨ Features

### 🎯 Core Functionality
- **Emerald Following**: NPCs follow players holding emeralds in their mainhand
- **Smart Building**: Terrain clearing, foundation setup, and block-by-block construction
- **Queue System**: Schedule up to 5 builds to run sequentially
- **Material Validation**: Check inventory requirements before building
- **Build Previews**: See dimensions, costs, and estimated time
- **History Tracking**: Last 5 builds with timestamps
- **Undo System**: Rollback recent changes and terrain

### 🏘️ Structure Library (18+ Buildings)

#### Residential Buildings
- **Mansion** - Large 3-story villa with interior design (25x25x26)
- **Townhouse** - Medium double-unit town homes (17x17x21)
- **Cottage** - Small single-family dwelling (13x13x15)
- **Skyscraper** - Modern tall apartment building (18x18x48)

#### Agricultural Structures
- **Farm** - Multi-crop with water channels (27x27x9)
- **Greenhouse** - Glass structure with custom plants (17x17x9)
- **Apiary** - Bee farm system with 8 hives (15x15x14)
- **Livestock Pen** - Animal ranch with fencing (25x25x12)

#### Industrial/Utility
- **XP Grinder** - Fall-damage mob farm (25x25x26)
- **Smeltery** - Multi-furnace processing center (17x17x16)
- **Storage Unit** - Efficient item storage with sorting (13x13x12)
- **Brewery** - Potion-making facility (15x15x17)

#### Decorative/Community
- **Village Extension** - Village expansion pack (25x25x20)
- **Fountain** - Decorative water feature plaza (17x17x11)
- **Tower** - Observation/lighthouse tower (15x15x65)
- **Dock** - Waterfront building with boats (22x22x18)

#### Game Mechanic
- **Enchanting Room** - Multi-table enchanting chamber (17x17x13)
- **Nether Portal Hub** - Safe nether portal structure (15x15x12)

### 🎮 Advanced Features

- **Multi-Player Support**: Independent NPCs per player
- **Admin Control Panel**: Full server management tools
- **Performance Optimization**: Configurable animation speeds (10-120 seconds)
- **Error Handling**: Graceful failure recovery
- **Animation System**: Block-by-block construction with particle effects
- **Dialogue Interface**: User-friendly build menu system

## 🚀 Quick Start

### 1. Installation
```bash
# Copy behavior_pack folder to your world
behavior_packs/Architect_NPC/

# Enable in world settings
# Restart world
```

### 2. Basic Usage
```bash
# Initialize system
/function architect:init

# Summon Architect NPC
/summon architect:npc

# Hold emerald in mainhand to make NPC follow
# Drop emerald to set build origin point
# Click NPC to open build menu
# Select structure and confirm build
```

## 📊 Material Costs

Each structure has specific material requirements. For example:

- **Mansion**: 50 emeralds + 1,247 blocks (90s build)
- **Cottage**: 15 emeralds + 456 blocks (40s build)
- **Farm**: 30 emeralds + 892 blocks + crops (30s build)
- **XP Grinder**: 40 emeralds + 1,156 blocks (60s build)

See [documentation/STRUCTURE_COSTS.txt](documentation/STRUCTURE_COSTS.txt) for complete cost breakdown.

## ⚙️ Configuration

### Player Settings
- **Animation Speed**: 10-120 seconds (default: 30)
- **Auto-collect Materials**: true/false (default: false)
- **Build Previews**: true/false (default: true)
- **NPC Skin**: builder/architect/worker/engineer

### Admin Settings
- **Max Concurrent Builds**: 1-10 (default: 3)
- **Performance Mode**: balanced/performance/quality
- **Rapid Build**: Enable for testing (no animation)
- **Debug Logging**: true/false

## 🛠️ Admin Commands

### System Management
```bash
/architect admin reload          # Reload behavior pack
/architect admin debug on       # Enable debug mode
/architect admin performance    # Performance monitoring
/architect admin reset         # Reset all data
```

### Build Management
```bash
/architect build mansion        # Force build mansion
/architect build rapid         # Enable rapid building
/architect admin npcs list     # List all NPCs
/architect admin npcs remove_all # Remove all NPCs
```

### Emergency Commands
```bash
/architect emergency stop      # Emergency stop all builds
/architect emergency reset     # Emergency reset system
```

See [documentation/ADMIN_COMMANDS.txt](documentation/ADMIN_COMMANDS.txt) for complete command reference.

## 🎯 Core Workflow

1. **Prepare Materials**: Collect emeralds and required blocks
2. **Summon NPC**: Use `/summon architect:npc`
3. **Attract NPC**: Hold emerald in mainhand
4. **Set Origin**: Drop emerald at build location
5. **Open Menu**: Click NPC to access build interface
6. **Select Structure**: Choose from categorized library
7. **Confirm Build**: Review preview and approve
8. **Monitor Progress**: Watch construction animation
9. **Complete**: Structure finished with summary

## 🔧 Technical Specifications

- **Compatibility**: Minecraft Bedrock Edition 1.21+
- **Performance**: Optimized for minimal tick usage
- **Multi-Player**: Full support with player separation
- **Error Handling**: Graceful degradation and recovery
- **Scalability**: Supports large builds up to 65 blocks high
- **Memory**: Efficient function design

## 📁 File Structure

```
behavior_pack/
├── manifest.json               # Pack manifest (v1.21+)
├── entities/
│   ├── architect_npc.json      # Main NPC entity
│   └── architect_animation_controller.json
├── functions/
│   ├── init.mcfunction         # System initialization
│   ├── tick.mcfunction         # Main tick loop
│   ├── emerald_detect.mcfunction # Following logic
│   ├── dialog_main.mcfunction  # UI system
│   ├── build_*.mcfunction      # 18+ structure builds
│   ├── queue_system.mcfunction # Build queuing
│   ├── payment_check.mcfunction # Material validation
│   ├── undo_system.mcfunction  # Rollback system
│   └── utils/                  # Utility functions
├── texts/
│   └── en_US.lang              # Localization
└── documentation/
    ├── STRUCTURE_COSTS.txt     # Material requirements
    ├── ADMIN_COMMANDS.txt      # Command reference
    ├── TROUBLESHOOTING.txt     # Issue solutions
    └── BUILD_INSTRUCTIONS.txt  # Setup guide
```

## 🐛 Troubleshooting

Common issues and solutions:

- **NPC not following**: Ensure emerald is in mainhand
- **Build menu not opening**: Check entity interact component
- **Commands not working**: Run `/function architect:init`
- **Performance issues**: Reduce animation speed
- **Materials not deducted**: Verify inventory check functions

See [documentation/TROUBLESHOOTING.txt](documentation/TROUBLESHOOTING.txt) for detailed solutions.

## 🎨 Customization

### Adding New Structures
1. Create new `build_[name].mcfunction`
2. Add structure definition to dialogue system
3. Update cost database
4. Add preview system

### Modifying Costs
Edit structure cost arrays in `payment_check.mcfunction`

### Custom Animations
Modify `animation_control.mcfunction` for new effects

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Make changes following code style
4. Test thoroughly
5. Submit pull request

## 📄 License

- **Personal Use**: Free for personal and educational use
- **Modification**: Allowed for personal use
- **Distribution**: With attribution
- **Commercial**: Contact for commercial licensing

## 🆘 Support

- **Issues**: GitHub Issues for bugs and features
- **Documentation**: Complete guides in `/documentation`
- **Community**: Discord/Forum for discussions
- **Updates**: Regular releases with new features

## 🔄 Version History

### v1.0.0 (Current)
- ✅ Complete 18+ structure library
- ✅ Emerald following system
- ✅ Build queue system
- ✅ Material validation
- ✅ Undo system
- ✅ Multi-player support
- ✅ Admin panel
- ✅ Performance optimization
- ✅ Complete documentation

### Planned Features
- 🔄 Additional structures
- 🔄 Enhanced animations
- 🔄 Mobile optimization
- 🔄 Integration APIs
- 🔄 Advanced customization

---

**Made with ❤️ for the Minecraft Bedrock Edition community**

*Ready to import and build amazing structures instantly!*