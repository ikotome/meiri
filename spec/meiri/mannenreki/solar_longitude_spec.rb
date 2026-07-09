require 'spec_helper'
require 'meiri/mannenreki/solar_longitude'

RSpec.describe Meiri::Mannenreki::SolarLongitude do
  SL =described_class

  # ---- 検証 ----
  official_2024 = [
    ['小寒', 2024, 1,  6,  5, 49, 285],
    ['立春', 2024, 2,  4, 17, 27, 315],
    ['啓蟄', 2024, 3,  5, 11, 23, 345],
    ['清明', 2024, 4,  4, 16,  2,  15],
    ['立夏', 2024, 5,  5,  9, 10,  45],
    ['芒種', 2024, 6,  5, 13, 10,  75],
    ['小暑', 2024, 7,  6, 23, 20, 105],
    ['立秋', 2024, 8,  7,  9,  9, 135],
    ['白露', 2024, 9,  7, 12, 11, 165],
    ['寒露', 2024, 10, 8,  4,  0, 195],
    ['立冬', 2024, 11, 7,  7, 20, 225],
    ['大雪', 2024, 12, 7,  0, 17, 255]
].each do |name, y, m, d, h, mi, lon|
    it "#{y}年#{name}が#{m}/#{d} #{h}:#{format('%02d', mi)}になる" do
      result = SL.find_sekki(lon, y, m, d)
      expect(result.strftime('%Y-%m-%d %H:%M')).to eq("#{y}-#{format('%02d', m)}-#{format('%02d', d)} #{format('%02d', h)}:#{format('%02d', mi)}")
    end
  end
  it '1981年立秋が8/7 23:57になる' do
    result = SL.find_sekki(135, 1981, 8, 7)
    expect(result.strftime('%Y-%m-%d %H:%M')).to eq('1981-08-07 23:57')
  end
end