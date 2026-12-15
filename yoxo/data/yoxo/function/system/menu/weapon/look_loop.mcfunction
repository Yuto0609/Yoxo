#視線先のインタラクションの特定
  execute as @n[type=interaction,tag=menu_entity,distance=..0.5] run return run tag @s add looking_target
  execute if entity @a[tag=looking_player,distance=..5] positioned ^ ^ ^0.1 run function yoxo:system/menu/weapon/look_loop