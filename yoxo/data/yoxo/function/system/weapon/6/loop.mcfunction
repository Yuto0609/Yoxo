#実行者 -> 弾丸

#見た目アイテムの削除
  kill @n[type=item,tag=item_pumpkin,distance=..4]

#空気でなければ停止
  execute unless block ~ ~ ~ #yoxo:like_air positioned ~-1 ~-1 ~-1 as @e[tag=target,dx=1,dy=1,dz=1] run tag @s add hit
  execute unless block ~ ~ ~ #yoxo:like_air run return run function yoxo:system/weapon/6/hit

#接触判定
  execute positioned ~-1 ~-1 ~-1 as @e[tag=target,dx=1,dy=1,dz=1] run tag @s add hit
  execute if entity @e[tag=hit] run return run function yoxo:system/weapon/6/hit

#演出
  particle cloud ~ ~0.5 ~ 0.1 0.1 0.1 0 1 force

#見た目アイテムの召喚
  summon item ~ ~ ~ {Item:{id:"minecraft:carved_pumpkin",count:1},Tags:["item_pumpkin"],PickupDelay:32767,Invulnerable:1b,NoGravity:1b}

#marker_motion
  function marker_motion:

#スコア追加
  scoreboard players add @s Counter 1

#256を超えていたら終了
  execute if score @s Counter matches 128.. positioned ~-1 ~-1 ~-1 as @e[tag=target,dx=1,dy=1,dz=1] run tag @s add hit
  execute if score @s Counter matches 128.. run return run function yoxo:system/weapon/6/hit
