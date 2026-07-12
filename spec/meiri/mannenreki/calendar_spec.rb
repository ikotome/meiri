require 'spec_helper'
require 'meiri/mannenreki/calendar'

RSpec.describe Meiri::Mannenreki::Calendar do
  C = described_class

  describe '2024/2/4 12:00（立春17:27より前）' do
    it '年柱が癸卯になる' do
      expect(C.year_pillar(2024, 2, 4, 12, 0)).to eq([9, 3])
    end
    it '年柱が癸卯になる' do
      expect(C.year_pillar(2024, 2, 4, 12, 0)).to eq([9, 3])
    end

    it '月柱が乙丑になる' do
      expect(C.month_pillar(2024, 2, 4, 12, 0)).to eq([1, 1])
    end

    it '日柱が戊戌になる' do
      expect(C.day_pillar(2024, 2, 4, 12, 0)).to eq([4, 10])
    end

    it '時柱が戊午になる' do
      expect(C.hour_pillar(2024, 2, 4, 12, 0)).to eq([4, 6])
    end
  end
  
  describe '1981/8/7 22:00(立秋 19:00より前)' do
    it '年柱が辛酉になる' do
      expect(C.year_pillar(1981, 8, 7, 22, 0)).to eq([7, 9])
    end

    it '月柱が乙未になる' do
      expect(C.month_pillar(1981, 8, 7, 22, 0)).to eq([1, 7])
    end

    it '日柱が丁巳になる' do
      expect(C.day_pillar(1981, 8, 7, 22, 0)).to eq([3, 5])
    end

    it '時柱が辛亥になる' do
      expect(C.hour_pillar(1981, 8, 7, 22, 0)).to eq([7, 11])
    end
  end
end