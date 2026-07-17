require 'spec_helper'
require 'meiri/mannenreki/calendar'

RSpec.describe Meiri::Mannenreki::Calendar do
  C = described_class

  describe '2024/2/4 12:00（立春17:27より前）' do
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

  describe '2005/11/04 21:32' do
    it '年柱が乙酉になる' do
      expect(C.year_pillar(2005,11,04,21,32)).to eq([1,9])
    end
    it'月柱が丙戌になる' do
      expect(C.month_pillar(2005,11,04,21,32)).to eq([2,10])
    end
    it '日柱が壬辰になる' do
      expect(C.day_pillar(2005,11,04,21,32)).to eq([8, 4])
    end
    it '時柱が辛亥になる' do
      expect(C.hour_pillar(2005,11,04,21,32)).to eq([7, 11])
    end
  end

  # エッジケース: 1/1〜小寒の生まれは、その年のどの節よりも前。
  # 前年の大雪から続く子月として扱われる必要がある
  describe '2024/1/3 12:00（小寒1/6 5:49より前）' do
    it '年柱が前年扱いで癸卯になる' do
      expect(C.year_pillar(2024, 1, 3, 12, 0)).to eq([9, 3])
    end
    it '月柱が子月（癸年の五虎遁で甲子）になる' do
      expect(C.month_pillar(2024, 1, 3, 12, 0)).to eq([0, 0])
    end
    it '日柱が丙寅になる' do
      expect(C.day_pillar(2024, 1, 3, 12, 0)).to eq([2, 2])
    end
    it '時柱が甲午になる' do
      expect(C.hour_pillar(2024, 1, 3, 12, 0)).to eq([0, 6])
    end
  end

  # 境界: 小寒当日の節入り後は丑月に切り替わる
  describe '2024/1/6 12:00（小寒5:49の後）' do
    it '年柱がまだ癸卯（立春前）になる' do
      expect(C.year_pillar(2024, 1, 6, 12, 0)).to eq([9, 3])
    end
    it '月柱が丑月（乙丑）になる' do
      expect(C.month_pillar(2024, 1, 6, 12, 0)).to eq([1, 1])
    end
  end

  # 境界: 立春当日、節入り時刻を過ぎると同じ日でも年柱・月柱が変わる
  # （既存の12:00ケースは癸卯・乙丑）
  describe '2024/2/4 18:00（立春17:27の後）' do
    it '年柱が甲辰に切り替わる' do
      expect(C.year_pillar(2024, 2, 4, 18, 0)).to eq([0, 4])
    end
    it '月柱が寅月（甲年の五虎遁で丙寅）に切り替わる' do
      expect(C.month_pillar(2024, 2, 4, 18, 0)).to eq([2, 2])
    end
    it '日柱は時刻に関係なく戊戌のまま' do
      expect(C.day_pillar(2024, 2, 4, 18, 0)).to eq([4, 10])
    end
  end

  # 境界: 大雪の節入り直後（12月上旬）
  describe '2023/12/8 12:00（大雪12/7の後）' do
    it '月柱が子月（甲子）になる' do
      expect(C.month_pillar(2023, 12, 8, 12, 0)).to eq([0, 0])
    end
  end

  # 境界: 大晦日の深夜。年をまたぐ直前でも大雪以降なので子月
  describe '2024/12/31 23:59' do
    it '年柱が甲辰になる' do
      expect(C.year_pillar(2024, 12, 31, 23, 59)).to eq([0, 4])
    end
    it '月柱が子月（丙子）になる' do
      expect(C.month_pillar(2024, 12, 31, 23, 59)).to eq([2, 0])
    end
    it '時柱が子刻（甲子）になる' do
      expect(C.hour_pillar(2024, 12, 31, 23, 59)).to eq([0, 0])
    end
  end
end