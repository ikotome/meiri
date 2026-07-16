require 'spec_helper'
require 'meiri/shityu_suimei/chart'
RSpec.describe Meiri::ShityuSuimei::Chart do
  # 命式: 年=癸卯 月=乙丑 日=戊戌 時=戊午（日干=戊）
  describe '2024/2/4 12:00 男性' do
    let(:chart) { described_class.new(year: 2024, month: 2, day: 4, hour: 12, min: 0, gender: :male) }

    it { expect(chart.year_pillar).to  eq [9, 3] }  # 癸卯
    it { expect(chart.month_pillar).to eq [1, 1] }  # 乙丑
    it { expect(chart.day_pillar).to   eq [4, 10] } # 戊戌
    it { expect(chart.hour_pillar).to  eq [4, 6] }  # 戊午

    it { expect(chart.year_tsuhensei).to  eq :正財 } # 戊から見た癸
    it { expect(chart.month_tsuhensei).to eq :正官 } # 戊から見た乙
    it { expect(chart.hour_tsuhensei).to  eq :比肩 } # 戊から見た戊

    it { expect(chart.year_juniun).to  eq :沐浴 } # 戊から見た卯
    it { expect(chart.month_juniun).to eq :養 }   # 戊から見た丑
    it { expect(chart.day_juniun).to   eq :墓 }   # 戊から見た戌
    it { expect(chart.hour_juniun).to  eq :帝旺 } # 戊から見た午
  end

  # 命式: 年=辛酉 月=乙未 日=丁巳 時=辛亥（日干=丁）
  describe '1981/8/7 22:00 男性' do
    let(:chart) { described_class.new(year: 1981, month: 8, day: 7, hour: 22, min: 0, gender: :male) }

    it { expect(chart.year_pillar).to  eq [7, 9] }  # 辛酉
    it { expect(chart.month_pillar).to eq [1, 7] }  # 乙未
    it { expect(chart.day_pillar).to   eq [3, 5] }  # 丁巳
    it { expect(chart.hour_pillar).to  eq [7, 11] } # 辛亥

    it { expect(chart.year_tsuhensei).to  eq :偏財 } # 丁から見た辛
    it { expect(chart.month_tsuhensei).to eq :偏印 } # 丁から見た乙
    it { expect(chart.hour_tsuhensei).to  eq :偏財 } # 丁から見た辛

    it { expect(chart.year_juniun).to  eq :長生 } # 丁から見た酉
    it { expect(chart.month_juniun).to eq :冠帯 } # 丁から見た未
    it { expect(chart.day_juniun).to   eq :帝旺 } # 丁から見た巳
    it { expect(chart.hour_juniun).to  eq :胎 } # 丁から見た亥
  end

  # 命式: 年=乙酉 月=丙戌 日=壬辰 時=辛亥（日干=壬）
  describe '2005/11/04 21:32 女性' do
    let(:chart) { described_class.new(year: 2005, month: 11, day: 4, hour: 21, min: 32, gender: :female) }

    it { expect(chart.year_pillar).to  eq [1, 9] }  # 乙酉
    it { expect(chart.month_pillar).to eq [2, 10] } # 丙戌
    it { expect(chart.day_pillar).to   eq [8, 4] }  # 壬辰
    it { expect(chart.hour_pillar).to  eq [7, 11] } # 辛亥

    it { expect(chart.year_tsuhensei).to  eq :傷官 } # 壬から見た乙
    it { expect(chart.month_tsuhensei).to eq :偏財 } # 壬から見た丙
    it { expect(chart.hour_tsuhensei).to  eq :印綬 } # 壬から見た辛

    it { expect(chart.year_juniun).to  eq :沐浴 } # 壬から見た酉
    it { expect(chart.month_juniun).to eq :冠帯 } # 壬から見た戌
    it { expect(chart.day_juniun).to   eq :墓 } # 壬から見た辰
    it { expect(chart.hour_juniun).to  eq :建禄 } # 壬から見た亥
  end
end
