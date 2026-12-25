# 分割したい文字列を input に入れてから実行する
# data modify storage string_split: input set value "HelloWorld"

# 対象の文字列を看板に通して、コウモリの名前にする
data modify block 0 250 2 Text1 set value '{"nbt":"input","storage":"string_split:"}'
data modify entity @e[type=bat,tag=string_split.target,limit=1] CustomName set from block 0 250 2 Text1

data modify storage string_split:_ name set value '""'
data modify storage string_split: result set value []
execute store result score $length string_split run data get storage string_split: input
scoreboard players set $count string_split 0

execute if score $length string_split matches 1.. run function string_split:core/next
execute if score $length string_split matches 0 run function string_split:core/end
