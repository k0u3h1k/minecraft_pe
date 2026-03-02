# Architect NPC Data Pack - Summon Architect NPC
# Summons a villager-based Architect NPC with custom NBT

# Summon villager as Architect NPC
summon minecraft:villager ~ ~ ~ {\
  CustomName:'[{"text":"Architect","color":"green","bold":true}]',\
  CustomNameVisible:1b,\
  Invulnerable:1b,\
  PersistenceRequired:1b,\
  NoAI:1b,\
  Silent:1b,\
  Tags:["architect_npc","architect_npc_new"],\
  VillagerData:{profession:"minecraft:none",level:5,type:"minecraft:plains"},\
  Offers:{Recipes:[]},\
  attributes:[{id:"minecraft:movement_speed",base:0.0}]\
}

# Assign ownership to summoning player
execute as @e[tag=architect_npc_new] run scoreboard players operation @s architect_owner = @p architect_player
tag @e[tag=architect_npc_new] remove architect_npc_new

# Notify player
tellraw @p [{"text":"[Architect NPC] ","color":"green","bold":true},{"text":"Architect NPC summoned!","color":"white"},{"text":"\nHold an emerald to make them follow you.","color":"yellow"}]
