execute at @e[type=armor_stand,tag=spawn_pos,tag=type_creeper] run summon marker ~ ~ ~ {Tags:["target_spawner","type_creeper"]}
execute at @e[type=armor_stand,tag=spawn_pos,tag=type_ghast] run summon marker ~ ~ ~ {Tags:["target_spawner","type_ghast"]}
kill @e[type=armor_stand,tag=spawn_pos]