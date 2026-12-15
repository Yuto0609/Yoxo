#ダメージ
  execute as @e[tag=target,tag=hit,distance=..128] run damage @s 1 generic

#タグ外し
  tag @e[tag=target,tag=hit,distance=..128] remove hit

#演出
  playsound entity.item.pickup master @a[x=0,distance=..128] ~ ~ ~ 1 0.5 1

#分裂
  execute positioned ~ ~1 ~ run function yoxo:system/weapon/6/additional

#弾丸削除
  tp @s 0 0 0
  effect give @s invisibility infinite 0 true
  kill @s
