import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,15,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001031547888,[],[[691455541610000000,0,0,1],[277610347445100000,0,4,5],[3095130340970000000,1,5],[1719246480000000,1,0],[1719246480000000,1,1],[1719246480000000,1,2],[1719246480000000,1,3],[1719246480000000,1,4]]⟩
def wire : List Int := ([6,1,-5515536770059,12,0,0,0,310372657337,0,0,1,1,1,310200732689,0,1,0,171924648,2,1,1,310200732689,0,1,0,6914727340748,3,2,1,310028808041,0,2,2,343849296,1,343849296,5,2,1,310028808041,0,1,1,343849296,7,3,1,309856883393] ++ ([0,2,5,515773944,3,515773944,11,3,1,309856883393,0,1,3,515773944,15,4,1,309684958745,0,2,11,687698592,7,687698592,31,5,1,309513034097,0,1,15,859623240,39,4,1,343849296,0,1,7,4014155610839,47,5,1,171924648,0,2,39,859623240] ++ [15,4323668644936,63,6,1,0,0,2,47,1031547888,31,1857078204582]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,31,39,47,63],12,63,-5515536770059,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,310372657337,0,1859657074302,[],[0,1,2,3,5,7,11,15,31,39,47,63]⟩] [⟨1,310200732689,0,1859485149654,[(0, 171924648)],[1,3,5,7,11,15,31,39,47,63]⟩]) (HAppend.hAppend [⟨2,310200732689,0,1859485149654,[(0, 6914727340748)],[2,3,7,11,15,31,39,47,63]⟩] (HAppend.hAppend [⟨3,310028808041,0,1859141300358,[(2, 343849296),(1, 343849296)],[3,7,11,15,31,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,310028808041,0,1859141300358,[(1, 343849296)],[5,7,15,31,39,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,309856883393,0,1858625526414,[(5, 515773944),(3, 515773944)],[7,15,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,309856883393,0,1858625526414,[(3, 515773944)],[11,15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,309684958745,0,1857937827822,[(11, 687698592),(7, 687698592)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,309513034097,0,1857078204582,[(15, 859623240)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,343849296,0,1891171128,[(7, 4014155610839)],[39,47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,171924648,0,1031547888,[(39, 859623240),(15, 4323668644936)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,0,0,0,[(47, 1031547888),(31, 1857078204582)],[63]⟩])))))).toArray,[1,2,3,5,7,11,15,31,39,47]⟩
def initial : Sparse.Cells := [(11, 13, 5852416627328),(10, 8, 10294451890809),(9, 3, 2413506582104),(8, 5, -13735678669495),(7, 5, -13739976785695),(6, 2, -4114455028242),(5, 3, -9628960250413),(4, 1, -5515020996115),(3, 2, -4115486576130),(2, 1, 1399190570689),(1, 1, -5515364845411),(0, 1, -5515536770059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,4,18,37,38,40,53,54,56,67,68,70,73,74,83,84,86]
def hB000P00000_2 : List Nat := [102,103,105,106,117,118,120,123,128,129,131,137,138,147,148,150,166,167,169,170,171,182,189,190,192]
def hB000P00000_3 : List Nat := [198,199,204,205,207,215,216,218,221,222,224,226,227,229,230,231]
def batchB000 : List Choice := [⟨1,232,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨2,6,[]⟩,⟨3,6,[5]⟩,⟨5,53,[1,2,3,14,21,22,24,30,31,36,37,39,45,46,51,52]⟩,⟨7,8,[6,7]⟩,⟨11,4,[3]⟩,⟨15,3,[2]⟩,⟨31,2,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 10, 892380503775705186931843159675018334261135781325564011973919122681996976546624453609103909960491495434302209215473707931597894409764592878162572557757833057401888787520449341044249882669772243602513737976607663636370548127338357179664700710408547985644812266514891745696586874126518151804173456479308869579800088587)] 7 2287936890669465868289)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 8, 41880312744703140794775859019501186082697310899092923418971139987213820914372292548662180052311649732096878473856741375664090762627811176747959997077745258851760294308185646650531945148587541583647210375695980791685993509737374405602817327756840885074400334590631947)] 3 130054155),(Sparse.frame 126 [(562949953421312, 10, 230677336914312894538302963894230738397386508604000680770812000660620461814362696944112099349562776549985426772926905551760542291955738563674380805159503345482209350185977814576537456447966855139828946166381256878981479783130262449795382726719192399188925380542908557040659954394427362308879012767703067599407862595137114681355)] 5 545486662547461),(Sparse.frame 127 [(140737488355328, 10, 892380503775705186931843159675018334261135781325564011973919122681996976546624453609103909960491495434302209215473707931597894409764592878162572557757833057401888787520449341044249882669772243602513737976607663636370548127338357179664700710408547985644812266514891745696586874126518151804173456479308869579800088587)] 6 1117156684897200131)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 6, 8503033749617650823651252973747151298142430719934065598517340467079834592715050020377239809609573311173509255383467998862310669229581088241125505883171090376983196933498963485512484246495566782475)] 3 130054151),(Sparse.frame 126 [(281474976710656, 7, 205981763508545521071179336771119353299196117806509000067527743031376782307970154878203892840076353157262651644600809511772119481678107264161043281689595637892828504975461653507501972298731222513412505808664964221055376629771)] 2 63503),(Sparse.frame 127 [(140737488355328, 10, 892380503775705186931843159675018334261135781325564011973919122681996976546624453609103909960491495434302209215473707931597894409764592878162572557757833057401888787520449341044249882669772243602513737976607663636370548127338357179664700710408547985644812266514891745696586874126518151804173456479308869579800088587)] 4 266350909447)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 232 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 40 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07410

namespace NOTTKernel.R07410
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,15,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07410
