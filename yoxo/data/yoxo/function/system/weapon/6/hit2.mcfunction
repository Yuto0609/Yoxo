#ダメージ
  execute as @e[tag=target,tag=hit,distance=..128] run damage @s 0 generic

#タグ外し
  tag @e[tag=target,tag=hit,distance=..128] remove hit

#演出
  particle explosion
  playsound entity.generic.explode master @a[x=0,distance=..128] ~ ~ ~ 1 2 1
  particle flame ~ ~ ~ 0 0 0 0.1 50 force

#弾丸削除
  tp @s 0 0 0
  effect give @s invisibility infinite 0 true
  kill @s
