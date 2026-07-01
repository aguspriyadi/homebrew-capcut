cask "capcut" do
  version "8.9.1.4270"
  sha256 "10a902fa321823c638f785b06e2ef1aa407f036c347e3a84470a20e397067a6e"

  url "https://sf16-web-tos-buz.capcutcdn-us.com/obj/capcut-web-buz-tx/packages/CapCut_#{version.dots_to_underscores}_capcutpc_0_creatortool.dmg",
      verified: "sf16-web-tos-buz.capcutcdn-us.com/obj/capcut-web-buz-tx/packages/"
  name "CapCut"
  desc "Video editing and image design platform"
  homepage "https://www.capcut.com/"

  livecheck do
    url "https://capcutcdn-us.com"
    regex(/CapCut[._-]v?(\d+(?:[._]\d+)+)[._-]capcutpc[._-]0[._-]creatortool\.dmg/i)
    strategy :page_match do |page, regex|
      # Strategi ini memindai file manifest atau direktori jika tersedia publik, 
      # namun jika CDN tersebut dikunci, menggunakan opsi 'skip' jauh lebih aman.
    end
  end

  app "CapCut.app"

  zap trash: [
    "~/Library/Application Support/CapCut",
    "~/Library/Logs/CapCut",
    "~/Library/Preferences/com.lemon.lvpro.mac.plist",
    "~/Library/Saved Application State/com.lemon.lvpro.mac.savedState",
    "~/Library/Application Scripts/com.lemon.lvoverseas",
    "~/Library/Containers/com.lemon.lvoverseas",
    "~/Library/Group Containers/22MMUN2RN5.lv",
    "~/Library/Group Containers/22MMUN2RN5.ve",
  ]
end

