#表示用アイテムを召喚
  summon item ~ ~ ~ {Item:{id:"minecraft:jack_o_lantern",count:1b},Tags:["this","bomb_pumpkin","0"],PickupDelay:32767,Invulnerable:1b}
  summon item ~ ~ ~ {Item:{id:"minecraft:jack_o_lantern",count:1b},Tags:["this","bomb_pumpkin","1"],PickupDelay:32767,Invulnerable:1b}
  summon item ~ ~ ~ {Item:{id:"minecraft:jack_o_lantern",count:1b},Tags:["this","bomb_pumpkin","2"],PickupDelay:32767,Invulnerable:1b}
  summon item ~ ~ ~ {Item:{id:"minecraft:jack_o_lantern",count:1b},Tags:["this","bomb_pumpkin","3"],PickupDelay:32767,Invulnerable:1b}
  summon item ~ ~ ~ {Item:{id:"minecraft:jack_o_lantern",count:1b},Tags:["this","bomb_pumpkin","4"],PickupDelay:32767,Invulnerable:1b}

#Motion用数値を生成
  execute as @e[type=item,tag=this,distance=..16] store result score @s Counter run random value -30..30
  execute as @e[type=item,tag=this,distance=..16] store result score @s Counter_1 run random value -30..30

#Motionに代入
  execute as @e[type=item,tag=this,distance=..16] store result entity @s Motion[0] double 0.01 run scoreboard players get @s Counter
  execute as @e[type=item,tag=this,distance=..16] store result entity @s Motion[2] double 0.01 run scoreboard players get @s Counter_1
  execute as @e[type=item,tag=this,distance=..16] run data modify entity @s Motion[1] set value 0.5

#スコアリセット
  scoreboard players reset @e[type=item,tag=this,distance=..16] Counter

#Counter_1に乱数を代入
  execute as @e[type=item,tag=this,distance=..16] store result score @s Counter_1 run random value 20..40

#タグ削除
  tag @e[type=item,tag=this,distance=..16] remove this

#スケジュール
  schedule function yoxo:system/weapon/6/schedule2 1t