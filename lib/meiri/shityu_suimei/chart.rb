require 'meiri/mannenreki/calendar'
require 'meiri/shityu_suimei/tsuhensei'

module Meiri
  module ShityuSuimei
    class Chart
      def initialize(year:, month:, day:, hour: 12, min: 0, gender:)
        @gender = gender
        @pillars = Mannenreki::Calendar.pillar(year, month, day, hour, min)
      end

      def year_pillar =  @pillars[:year]
      def month_pillar = @pillars[:month]
      def day_pillar =   @pillars[:day]
      def hour_pillar =  @pillars[:hour]

      def year_tsuhensei
        Tsuhensei.of(
          day_stem_index: day_pillar[0],
          target_stem_index: year_pillar[0]
        )
      end
    end
  end
end