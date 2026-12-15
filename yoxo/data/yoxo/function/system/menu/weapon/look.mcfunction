#メニューが近くに無かったら終了
  execute unless entity @e[type=interaction,tag=menu_entity,distance=..10] run return 0

#視線先のインタラクションの検知
  tag @s add looking_player
  execute if predicate {condition:"entity_properties",entity:"this",predicate:{type_specific:{type:"player",looking_at:{type:"interaction",distance:{absolute:{max:10,min:0}}}}}} anchored eyes run function yoxo:system/menu/weapon/look_loop
  execute if entity @e[type=interaction,tag=looking_target,distance=..10] store result storage shooting: temp.index int 1 run scoreboard players get @n[type=interaction,tag=looking_target] MenuIndex
  execute if entity @e[type=interaction,tag=looking_target,distance=..10] unless data storage shooting: temp{index:-1} run function yoxo:system/menu/weapon/title/ with storage shooting: temp
  tag @s remove looking_player
  tag @e[tag=looking_target] remove looking_target