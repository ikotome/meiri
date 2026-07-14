module Meiri
  module ShityuSuimei
    # 通変星: 日干から見た対象天干の関係を10種に分類する
    #
    # 五行のdiff (0..4) と 陰陽一致(bool) の組み合わせで
    # 10種類の通変星が一意に決まる
    module Tsuhensei
      # 五行diffごとの [同陰陽の通変星, 異陰陽の通変星]
      # diff=0: 同元素
      # diff=1: 我生 (日干がtargetを生む)
      # diff=2: 我剋 (日干がtargetを剋す)
      # diff=3: 剋我 (targetが日干を剋す)
      # diff=4: 生我 (targetが日干を生む)
      NAMES = [
        [:比肩, :劫財],  # diff=0
        [:食神, :傷官],  # diff=1
        [:偏財, :正財],  # diff=2
        [:偏官, :正官],  # diff=3
        [:偏印, :印綬],  # diff=4
      ].freeze

      def self.of(day_stem_index:, target_stem_index:)
        day_element = day_stem_index / 2
        target_element = target_stem_index / 2
        diff = (target_element - day_element) % 5
        # 陰陽の一致: index の偶奇が同じなら同陰陽
        same_yinyang = day_stem_index.even? == target_stem_index.even?

        NAMES[diff][same_yinyang ? 0 : 1]
      end

    end
  end
end