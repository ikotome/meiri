
lib = File.expand_path("../lib", __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "meiri/version"

Gem::Specification.new do |spec|
  spec.name          = "meiri"
  spec.version       = Meiri::VERSION
  spec.authors       = ["ikotome"]
  spec.email         = ["kotomizu.0728@gmail.com"]

  # 四柱推命の計算ライブラリ
  spec.summary       = "Four Pillars of Destiny (四柱推命) calculator"
  # 和訳: 四柱推命のRubyライブラリ。生年月日から四柱・通変星・十二運を計算する。
  # 節入り時刻はVSOP87の切り詰め級数による太陽黄経計算で内部算出するため、
  # 外部の暦データ（万年暦）は不要。
  spec.description   = "A Ruby library for Shichu Suimei (Four Pillars of Destiny). " \
                       "Calculates the four pillars, tsuhensei (ten gods) and juniun (twelve stages) " \
                       "from a birth date. Sekki (solar term) times are computed internally " \
                       "from solar longitude using a truncated VSOP87 series, so no external " \
                       "ephemeris data is required."
  spec.homepage      = "https://github.com/ikotome/meiri"
  spec.license       = "MIT"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files         = Dir.chdir(File.expand_path('..', __FILE__)) do
    `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(test|spec|features|slides)/}) }
  end
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]
  spec.required_ruby_version = ">= 3.4"

  spec.add_development_dependency "bundler", ">= 1.17", "<3"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.0"
end
