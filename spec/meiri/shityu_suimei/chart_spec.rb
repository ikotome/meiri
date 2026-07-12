require 'spec_helper'
require 'meiri/shityu_suimei/chart'
RSpec.describe Meiri::ShityuSuimei::Chart do
  describe '2024/2/4 12:00 男性' do
    let(:chart) { described_class.new(year: 2024, month: 2, day: 4, hour: 12, min: 0, gender: :male) }
    
    it { expect(chart.year_pillar).to  eq [9, 3] }
    it { expect(chart.month_pillar).to eq [1, 1] }
    it { expect(chart.day_pillar).to   eq [4, 10] }
    it { expect(chart.hour_pillar).to  eq [4, 6] }
  end

  describe '1981/8/7 22:00 男性' do
    let(:chart) { described_class.new(year: 1981, month: 8, day: 7, hour: 22, min: 0, gender: :male) }
    
    it { expect(chart.year_pillar).to  eq [7, 9] }
    it { expect(chart.month_pillar).to eq [1, 7] }
    it { expect(chart.day_pillar).to   eq [3, 5] }
    it { expect(chart.hour_pillar).to  eq [7, 11] }
  end
  describe '2005/11/04 21:32 女性' do
    let(:chart) { described_class.new(year: 2005, month: 11, day: 4, hour: 21, min: 32, gender: :female) }

    it { expect(chart.year_pillar).to  eq [1, 9] }
    it { expect(chart.month_pillar).to eq [2, 10] }
    it { expect(chart.day_pillar).to   eq [8, 4] }
    it { expect(chart.hour_pillar).to  eq [7, 11] }
  end
end