
#クールタイムのチェック
  execute if score @s CoolTime matches 1.. run return 0

#レーザー発射
  scoreboard players set # Counter 0
  execute anchored eyes run function yoxo:system/weapon/2/loop

#演出
  playsound block.beacon.deactivate master @s[x=0] ~ ~ ~ 1 2

#クールタイムの設定
  scoreboard players set @s CoolTime 15

