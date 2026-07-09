module Meiri
  module Mannenreki
    module Constants
      TENKAN = [:甲, :乙, :丙, :丁, :戊, :己, :庚, :辛, :壬, :癸] 
      TISHI = [:子, :丑, :寅, :卯, :辰, :巳, :午, :未, :申, :酉, :戌, :亥]

      # 地支index → 5行index（0=木, 1=火, 2=土, 3=金, 4=水）
      # 子丑寅卯辰巳午未申酉戌亥
      # 水土木木土火火土金金土水
      TISHI_GOGYOU = [4,2,0,0,2,1,1,2,3,3,2,4]

      # 地支index → 天干index (本気のみ)
      # 子丑寅卯辰巳午未申酉戌亥
      # 壬己甲乙戊丁丙己庚辛戊甲
      ZOKAN = [9,5,0,1,4,2,3,5,6,7,4,8]

      # 天干index → 長生となる地支index
      # 甲乙丙丁戊己庚辛壬癸
      # 亥午寅酉寅酉申子巳卯 
      CHOSEI_TISHI = [11,6,2,9,2,9,5,0,8,3] 
    end
  end
end
