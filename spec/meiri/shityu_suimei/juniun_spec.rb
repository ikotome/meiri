require 'spec_helper'
require 'meiri/shityu_suimei/juniun'

RSpec.describe Meiri::ShityuSuimei::Juniun do
  describe 'of' do
    # 2024/2/4 12:00 男性ケース: 日干=戊(idx=4)
    context '日干=戊(idx=4)のとき' do
      it '時支=午(6) → 帝旺' do
        expect(described_class.of(day_stem_index: 4, target_branch_index: 6)).to eq :帝旺
      end
      it '日支=戌(10) → 墓' do
        expect(described_class.of(day_stem_index: 4, target_branch_index: 10)).to eq :墓
      end
      it '月支=丑(1) → 養' do
        expect(described_class.of(day_stem_index: 4, target_branch_index: 1)).to eq :養
      end
      it '年支=卯(3) → 沐浴' do
        expect(described_class.of(day_stem_index: 4, target_branch_index: 3)).to eq :沐浴
      end
    end

    # 1981/8/7 22:00 男性ケース: 日干=丁(idx=3)
    context '日干=丁(3)のとき' do
      it '時支=亥(11) → 胎' do
        expect(described_class.of(day_stem_index: 3, target_branch_index: 11)).to eq :胎
      end
      it '日支=巳(5) → 帝旺' do
        expect(described_class.of(day_stem_index: 3, target_branch_index: 5)).to eq :帝旺
      end
      it '月支=未(7) → 冠帯' do
        expect(described_class.of(day_stem_index: 3, target_branch_index: 7)).to eq :冠帯
      end
      it '年支=酉(9) → 長生' do
        expect(described_class.of(day_stem_index: 3, target_branch_index: 9)).to eq :長生
      end
    end

    # 2005/11/04 21:32 女性ケース: 日干=壬(idx=8)
    context '日干=壬(8)のとき' do
      it '時支=亥(11) → 建禄' do
        expect(described_class.of(day_stem_index: 8, target_branch_index: 11)).to eq :建禄
      end
      it '日支=辰(4) → 墓' do
        expect(described_class.of(day_stem_index: 8, target_branch_index: 4)).to eq :墓
      end
      it '月支=戌(10) → 冠帯' do
        expect(described_class.of(day_stem_index: 8, target_branch_index: 10)).to eq :冠帯
      end
      it '年支=酉(9) → 沐浴' do
        expect(described_class.of(day_stem_index: 8, target_branch_index: 9)).to eq :沐浴
      end
    end

    context '日干=甲(0)で12種を網羅' do
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 11)).to eq :長生 } # 亥(0)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 0)).to eq :沐浴 } # 子(1)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 1)).to eq :冠帯 } # 丑(2)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 2)).to eq :建禄 } # 寅(3)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 3)).to eq :帝旺 } # 卯(4)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 4)).to eq :衰 }     # 辰(5)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 5)).to eq :病 }     # 巳(6)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 6)).to eq :死 }     # 午(7)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 7)).to eq :墓 }     # 未(8)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 8)).to eq :絶 }     # 申(9)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 9)).to eq :胎 } # 酉(10)
      it { expect(described_class.of(day_stem_index: 0, target_branch_index: 10)).to eq :養 } # 戌(11)
    end
  end
end
