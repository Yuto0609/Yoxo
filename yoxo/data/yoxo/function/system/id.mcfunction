#PlayerIDを連番で設定
  execute as @a unless score @s PlayerID matches -2147483648..2147483647 store result score @s PlayerID run scoreboard players operation # PlayerID += #1 Num

