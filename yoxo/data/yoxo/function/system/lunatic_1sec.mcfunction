#1/3の確率でゾンビを召喚
  execute store result score #random Num run random value 1..3
  execute if score #random Num matches 1 run function yoxo:system/target/zombie/