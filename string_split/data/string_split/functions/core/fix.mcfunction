# 対象より前にあった最後の文字（last_char）で確定
data modify storage string_split: result append from storage string_split:_ last_char

data modify block 0 250 2 Text1 set value '[{"nbt":"name","storage":"string_split:_","interpret":true},{"nbt":"last_char","storage":"string_split:_"}]'
data modify storage string_split:_ name set from block 0 250 2 Text1

scoreboard players add $count string_split 1
execute if score $count string_split >= $length string_split run function string_split:core/end
execute if score $count string_split < $length string_split run function string_split:core/next
