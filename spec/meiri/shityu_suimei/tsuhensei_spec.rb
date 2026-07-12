require 'spec_helper'

RSpec.describe Meiri::ShityuSuimei::Chart do
  describe 'of' do
    subject { desctribed_class.of(day_stem_index: day, target_stem_index:target)}

    # 2024/2/4 12:00 男性ケース: 日干=戊(idx=4)
    context '日干=戊(idx=4)のとき' do
      let(:day) { 4 }

      it ''
    end

  end
end