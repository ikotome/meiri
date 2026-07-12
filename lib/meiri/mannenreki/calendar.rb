require 'date'
require_relative 'solar_longitude'
module Meiri
  module Mannenreki
    module Calendar
      # 十二節（節気のみ、中気は含まない）
      # 各要素: [太陽黄経(度), 探索ヒント月, 探索ヒント日]
      #   - 黄経: find_sekki に渡す目標値
      #   - ヒント月日: find_sekki の探索起点（概略日付、±数日ずれてよい）
      #
      # 配列の index がそのまま「節 index」:
      #   月支 index = (節index + 1) % 12
      #   小寒(0)→丑(1), 立春(1)→寅(2), 啓蟄(2)→卯(3), ...
      #   立冬(10)→亥(11), 大雪(11)→子(0)  ← 12月だけ折り返す
      SETSU = [
        [285,  1, 5],  # 小寒 → 丑
        [315,  2, 4],  # 立春 → 寅
        [345,  3, 6],  # 啓蟄 → 卯
        [ 15,  4, 5],  # 清明 → 辰
        [ 45,  5, 6],  # 立夏 → 巳
        [ 75,  6, 6],  # 芒種 → 午
        [105,  7, 7],  # 小暑 → 未
        [135,  8, 8],  # 立秋 → 申
        [165,  9, 8],  # 白露 → 酉
        [195, 10, 8],  # 寒露 → 戌
        [225, 11, 7],  # 立冬 → 亥
        [255, 12, 7],  # 大雪 → 子
      ].map(&:freeze).freeze

      # エラーメッセージ・デバッグ表示用
      SETSU_NAMES = %w[小寒 立春 啓蟄 清明 立夏 芒種 小暑 立秋 白露 寒露 立冬 大雪].freeze

      def self.pillar(y, m, d, h=12, min=0)
        {
          year:  year_pillar(y, m, d, h, min),
          month: month_pillar(y, m, d, h, min),
          day:   day_pillar(y, m, d, h, min),
          hour:  hour_pillar(y, m, d, h, min)
        }
      end

      def self.hour_pillar(y, m, d, h, min)
        day_stem = day_pillar(y, m, d, h, min)[0]  # 日干index
        tishi_index = ((h + 1) / 2) % 12  # 時支index = (時刻 + 1) / 2 を 12で割った余り
        tenkan_index = (day_stem * 2 + tishi_index) % 10  # 時干index = (日干 * 2 + 時支index) を 10で割った余り
        [tenkan_index, tishi_index]
      end

      def self.day_pillar(y, m, d, h, min)
        jd = Date.new(y, m, d).jd   # ユリウス日。紀元前4713年1月1日からの通し日数で、日付を整数1つで表せる。
        idx60 = (jd + 49) % 60      # 60干支のindex。紀元前2637年2月15日を0とする。
        [idx60 % 10, idx60 % 12]    # 天干index, 地支index
      end

      def self.month_pillar(y, m, d, h, min)
        birth = DateTime.new(y, m, d, h, min, 0)
        setsu_index = nil

        # 大雪 -> 小雪の順に遡って、birth より前の節気を探す。見つかったら setsu_index にその index を入れる。
        SETSU.each_with_index.to_a.reverse.each do |(lon, sm, sd), idx|
          sekki = SolarLongitude.find_sekki(lon, y, sm, sd)
          if birth >= sekki  # 節気前なら前の節気を使う
            setsu_index = idx
            break
          end
        end
        setsu_index = 11 if setsu_index.nil?  # 立春以降なら最後の節気を使う

        branch = (setsu_index + 1) % 12  # 月支index = (節index + 1) % 12
        year_stem = year_pillar(y, m, d, h, min)[0]
        month_from_tora = (branch - 2) % 12
        stem = (year_stem * 2 + 2 + month_from_tora) % 10
        [stem, branch]
      end


      def self.year_pillar(y, m, d, h, min)
        if DateTime.new(y, m, d, h, min, 0) < SolarLongitude.find_sekki(315, y, 2, 4)  # 立春前なら前年の干支を使う
          idx60 = (y - 1 - 4) % 60
        else
          idx60 = (y - 4) % 60
        end
        [idx60 % 10, idx60 % 12]  # 天干index, 地支index
      end

    end
  end
end