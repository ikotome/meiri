require 'date'
require_relative 'solar_longitude'
module Meiri
  module Mannenreki
    module Calendar
      def self.day_pillar(y, m, d)
        jd = Date.new(y, m, d).jd   # ユリウス日。紀元前4713年1月1日からの通し日数で、日付を整数1つで表せる。
        idx60 = (jd + 49) % 60      # 60干支のindex。紀元前2637年2月15日を0とする。
        [idx60 % 10, idx60 % 12]    # 天干index, 地支index
      end

      def self.month_pillar(y, m, d)
        
      end

      def self.year_pillar(y, m, d)
        if DateTime.new(y, m, d, 0, 0, 0) < SolarLongitude.find_sekki(315, y, 2, 4)  # 立春前なら前年の干支を使う
          idx60 = (y - 1 - 4) % 60
        else
          idx60 = (y - 4) % 60
        end
        [idx60 % 10, idx60 % 12]  # 天干index, 地支index
      end

    end
  end
end