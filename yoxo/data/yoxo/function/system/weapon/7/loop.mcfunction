#実行者 -> 弾丸

#空気でなければ停止
  execute unless block ~ ~ ~ #yoxo:like_air run return run kill @s

#接触判定
  execute positioned ~-1 ~-1 ~-1 as @e[tag=target,dx=1,dy=1,dz=1] run tag @s add hit
  execute if entity @e[tag=hit] run return run function yoxo:system/weapon/7/hit

#演出
  particle electric_spark ~ ~ ~ 0.3 0 0.3 0 5 force
  particle minecraft:dust{color:[0.0,1.0,0.0],scale:1} ~ ~ ~ 0.3 0 0.3 0 5 force
  playsound entity.player.attack.weak master @a[x=0] ~ ~ ~ 1 2

#tp
  tp @s ^ ^ ^2

#スコア追加
  scoreboard players add @s Counter 1

#4回ヒットしたら終了
  execute if score @s Counter_1 matches 4.. run kill @s

#64(128ブロック)を超えていたら終了
  execute if score @s Counter matches 64.. run kill @s