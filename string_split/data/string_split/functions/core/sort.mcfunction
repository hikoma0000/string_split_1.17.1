# enchantの失敗ログ（名前が平坦化されて入っている）を取り出す
data modify storage string_split:_ tc set from block 1 250 0 LastOutput
data modify storage string_split:_ ts set from block 2 250 0 LastOutput

# 全く同じならタグが1つにまとまってしまうので、先に調べておく
data modify storage string_split:_ tmp set from storage string_split:_ tc
execute store success score $diff string_split run data modify storage string_split:_ tmp set from storage string_split:_ ts

# 2つのログをタグにして、/tag list に並べさせる
data modify entity @e[type=bat,name=string_split.sorter,limit=1] Tags set value []
data modify entity @e[type=bat,name=string_split.sorter,limit=1] Tags append from storage string_split:_ tc
data modify entity @e[type=bat,name=string_split.sorter,limit=1] Tags append from storage string_split:_ ts

# 「候補が先」のときの /tag list の出力を看板で作り、fakeの名前にする
data modify block 0 250 2 Text1 set value '{"translate":"commands.tag.list.single.success","with":[{"selector":"@e[type=bat,name=string_split.sorter,limit=1]"},"2",[{"nbt":"tc","storage":"string_split:_"},", ",{"nbt":"ts","storage":"string_split:_"}]]}'
data modify entity @e[type=bat,tag=string_split.fake,limit=1] CustomName set from block 0 250 2 Text1
