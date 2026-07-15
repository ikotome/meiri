require 'meiri/mannenreki/constants'
module Meiri
  module ShityuSuimei
    # 十二運: 日干から見た地支の運勢ステージ12種
    module Juniun
      NAMES = [:長生, :沐浴, :冠帯, :建禄, :帝旺, :衰,
               :病, :死, :墓, :絶, :胎, :養].freeze

      def self.of(day_stem_index:, target_branch_index:)
        start = Mannenreki::Constants::CHOSEI_TISHI[day_stem_index]
        # 陽干 (偶数) は順行、陰干 (奇数) は逆行
        step = day_stem_index.even? ? (target_branch_index - start) : (start - target_branch_index)
        NAMES[step % 12]
      end
    end
  end
end
