require 'meiri/mannenreki/calendar'
require 'meiri/shityu_suimei/tsuhensei'
require 'meiri/shityu_suimei/juniun'

module Meiri
  module ShityuSuimei
    # 命式: 生年月日時から四柱（年柱・月柱・日柱・時柱）を求め、
    # そこから通変星・十二運を導き出す。四柱推命の中心となるクラス。
    #
    #   chart = Chart.new(year: 2024, month: 2, day: 4, gender: :male)
    #   chart.year_pillar     # => [9, 3]  （癸卯）
    #   chart.year_tsuhensei  # => :正財
    #   chart.day_juniun      # => :墓
    class Chart
      def initialize(year:, month:, day:, hour: 12, min: 0, gender:)
        @gender = gender
        @pillars = Mannenreki::Calendar.pillar(year, month, day, hour, min)
      end

      # 各柱は [天干index, 地支index] のペア
      # （天干: 甲=0〜癸=9、地支: 子=0〜亥=11）
      def year_pillar =  @pillars[:year]
      def month_pillar = @pillars[:month]
      def day_pillar =   @pillars[:day]
      def hour_pillar =  @pillars[:hour]

      # 通変星: 日干から見た各柱の「天干」との関係（10種）
      # 日柱は日干自身との比較になるので出さない
      def year_tsuhensei =  tsuhensei_for(year_pillar)
      def month_tsuhensei = tsuhensei_for(month_pillar)
      def hour_tsuhensei =  tsuhensei_for(hour_pillar)

      # 十二運: 日干から見た各柱の「地支」の運勢ステージ（12種）
      # こちらは地支が対象なので日柱も含めて4つ出せる
      def year_juniun =  juniun_for(year_pillar)
      def month_juniun = juniun_for(month_pillar)
      def day_juniun =   juniun_for(day_pillar)
      def hour_juniun =  juniun_for(hour_pillar)

      private

      # pillar[0] = 天干index を日干と比較する
      def tsuhensei_for(pillar)
        Tsuhensei.of(day_stem_index: day_pillar[0], target_stem_index: pillar[0])
      end

      # pillar[1] = 地支index を日干と比較する
      def juniun_for(pillar)
        Juniun.of(day_stem_index: day_pillar[0], target_branch_index: pillar[1])
      end
    end
  end
end
