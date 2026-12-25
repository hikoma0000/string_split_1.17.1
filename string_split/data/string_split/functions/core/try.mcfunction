# まだ試す文字が残っていれば test、全部試し終わったら fix へ
execute if data storage string_split:_ rest[0] run function string_split:core/test
execute unless data storage string_split:_ rest[0] run function string_split:core/fix
