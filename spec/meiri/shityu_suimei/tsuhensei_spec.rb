require 'spec_helper'

RSpec.describe Meiri::ShityuSuimei::Chart do
  describe 'of' do
    subject { described_class.of(day_stem_index: day, target_stem_index:target)}

    # 2024/2/4 12:00 男性ケース: 日干=戊(idx=4)
    context '日干=戊(idx=4)のとき' do
      let(:day) { 4 }

      it '時干=戌(4) → 比肩（同元素・同陰陽）' do
        expect(described_class.of(day_stem_index: 4, target_stem_index: 4)).to eq :比肩
      end
      it '月干=乙(1) → 正官(剋我・異陰陽)' do
        expect(described_class.of(day_stem_index: 4, target_stem_index: 1)).to eq :正官
      end
      it '年干=癸(9) → 正財(我剋・異陰陽)' do
        expect(described_class.of(day_stem_index: 4, target_stem_index: 9)).to eq :正財
      end
    end

    # 1981/8/7 22:00 男性ケース: 日干=丁(idx=3)
    context '日干=丁(3)のとき' do
      it '時干=辛(7) → 偏財 (我剋・同陰陽)' do
        expect(described_class.of(day_stem_idx: 3, target_stem_idx: 7)).to eq :偏財
      end

      it '月干=乙(1) → 偏印 (生我・同陰陽)' do
        expect(described_class.of(day_stem_idx: 3, target_stem_idx: 1)).to eq :偏印
      end

      it '年干=辛(7) → 偏財 (我剋・同陰陽)' do
        expect(described_class.of(day_stem_idx: 3, target_stem_idx: 7)).to eq :偏財
      end
    end

    context '日干=壬(9)のとき' do
      it '時干=辛(7) → 印綬 (生我・異陰陽)' do
        expect(described_class.of(day_stem_idx: 9, target_stem_idx: 7)).to eq :偏官
      end
      it '月干=丙(2) → 偏財 (我剋・異陰陽)' do
        expect(described_class.of(day_stem_idx: 9, target_stem_idx: 2)).to eq :偏印
      end
      it '年干=乙(1) → 傷干 (我生・異陰陽)' do
        expect(described_class.of(day_stem_idx: 9, target_stem_idx: 1)).to eq :傷官
      end
    end

    context '日干=甲(0)で10種を網羅' do
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 0)).to eq :比肩 } # 甲(木陽)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 1)).to eq :劫財 } # 乙(木陰)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 2)).to eq :食神 } # 丙(火陽)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 3)).to eq :傷官 } # 丁(火陰)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 4)).to eq :偏財 } # 戊(土陽)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 5)).to eq :正財 } # 己(土陰)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 6)).to eq :偏官 } # 庚(金陽)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 7)).to eq :正官 } # 辛(金陰)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 8)).to eq :偏印 } # 壬(水陽)
      it { expect(described_class.of(day_stem_idx: 0, target_stem_idx: 9)).to eq :印綬 } # 癸(水陰)
    end
  end
end