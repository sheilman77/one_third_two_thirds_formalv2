import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1620000000000,16203595908168000,[1,1,1,2,1,3,3,3,3,3,6,9,12,3,6,12,30],[[537417354810798000000,0,5,6],[485888813390124000000,0,6,7],[401935712554800000,8,5,6],[4370678803008000000000,1,7],[3743812523862000000,4,6,7],[4498121417508000000,31],[112174606714248000000000,29,7],[4494885210000000000,1,0],[4494885210000000000,1,1],[4494885210000000000,1,2],[4494885210000000000,1,3],[4494885210000000000,1,4],[4494885210000000000,1,5],[4494885210000000000,1,6],[1,34,3,1,202415463787860000000000],[1,34,5,1,404830927575720000000000],[1,33,7,1,336523820142744000000000],[1,34,7,1,1570444493999472000000000],[1,33,15,1,336523820142744000000000],[1,34,15,0,112174606714248000000000],[1,33,31,1,336523820142744000000000],[1,34,31,0,112174606714248000000000],[1,33,63,1,336523820142744000000000],[1,34,63,0,112174606714248000000000],[1,33,71,1,336523820142744000000000],[1,34,71,0,112174606714248000000000],[1,33,79,1,673047640285488000000000],[1,34,79,0,112174606714248000000000],[1,33,95,1,1009571460428232000000000],[1,34,95,0,112174606714248000000000],[1,33,127,1,1346095280570976000000000],[1,34,127,0,112174606714248000000000],[1,33,159,1,336523820142744000000000],[1,34,159,0,112174606714248000000000],[1,33,191,1,673047640285488000000000],[1,34,191,0,112174606714248000000000],[1,33,223,1,1346095280570976000000000],[1,34,223,0,112174606714248000000000],[1,33,255,1,3365238201427440000000000],[1,34,255,0,112174606714248000000000]]⟩
def wire : List Int := (([8,7,-4587907275973,17,0,0,0,271737222188,0,0,1,1,0,271459760138,0,1,0,277462050,2,1,0,271459760138,0,1,0,277462050,3,2,1,271182298088,-124947817153,2,2,554924100,1,554924100,5,2,1,271182298088,-249895634306,1,1,554924100,7,3,1,272587240679] ++ [-969410181482,2,5,-4214827773,3,-4214827773,15,4,1,272309778629,69243584391,1,7,1109848200,31,5,1,273714721220,69243584391,1,15,-7024712955,63,6,1,248626412716,69243584391,1,31,150529851024,71,4,1,272328266592,69243584391,1,7,3318426975427,79,5,1,272050804542,69243584391,2,71,1387310250,15,3318685949514]) ++ ([95,6,1,273455747133,69243584391,2,79,-8429655546,31,3318944923601,127,7,1,248367438629,69243584391,2,95,175618159528,63,1812818609,159,6,1,25347282591,69243584391,1,31,4489518294676,191,7,1,258974087,69243584391,2,159,175618159528,63,4737885733305,223,7,1,25088308504,69243584391,2,159,3319203897688,95,1738572070403] ++ [255,8,1,0,69243584391,3,223,200706468032,191,2071792696,127,1986939509032]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,159,191,223,255],17,255,-4587907275973,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,271737222188,0,2129984872287,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨1,271459760138,0,2129707410237,[(0, 277462050)],[1,3,5,7,15,31,63,71,79,95,127,159,191,223,255]⟩] [⟨2,271459760138,0,2129707410237,[(0, 277462050)],[2,3,7,15,31,63,71,79,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,271182298088,-124947817153,2129152486137,[(2, 554924100),(1, 554924100)],[3,7,15,31,63,71,79,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,271182298088,-249895634306,2129152486137,[(1, 554924100)],[5,7,15,31,63,71,79,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,272587240679,-969410181482,2133367313910,[(5, -4214827773),(3, -4214827773)],[7,15,31,63,71,79,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,272309778629,69243584391,2132257465710,[(7, 1109848200)],[15,31,63,79,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,273714721220,69243584391,2139282178665,[(15, -7024712955)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,248626412716,69243584391,1988752327641,[(31, 150529851024)],[63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,272328266592,69243584391,1932236193139,[(7, 3318426975427)],[71,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,272050804542,69243584391,1930848882889,[(71, 1387310250),(15, 3318685949514)],[79,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,273455747133,69243584391,1939278538435,[(79, -8429655546),(31, 3318944923601)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,248367438629,69243584391,1986939509032,[(95, 175618159528),(63, 1812818609)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,25347282591,69243584391,177689952224,[(31, 4489518294676)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,258974087,69243584391,2071792696,[(159, 175618159528),(63, 4737885733305)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,25088308504,69243584391,200706468032,[(159, 3319203897688),(95, 1738572070403)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,69243584391,0,[(223, 200706468032),(191, 2071792696),(127, 1986939509032)],[255]⟩])))))).toArray,[3,5,7,15,31,63,71,79,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(16, 30, 19918067865573),(15, 12, 14598359511429),(14, 6, 1492890127839),(13, 3, -115328109852),(12, 12, -22437364254639),(11, 9, -10891072705410),(10, 6, -7213446549057),(9, 3, -3610857473334),(8, 3, -13132293440808),(7, 3, -13583882993880),(6, 3, -13562808855015),(5, 3, -16682099697234),(4, 1, -4836970524129),(3, 2, -9424045413952),(2, 1, -4587629813923),(1, 1, -4587629813923),(0, 1, -4587907275973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,48,52,79]
def hB000P00000_2 : List Nat := [97,98]
def batchB000 : List Choice := [⟨3,101,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def hB001P00000_1 : List Nat := [1,48,52,79]
def hB001P00000_2 : List Nat := [97,98]
def batchB001 : List Choice := [⟨5,101,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,50,[1,28,46,47]⟩,⟨15,16,[13]⟩,⟨31,7,[4]⟩,⟨63,6,[1]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 3410431525483583473514865235472491407628080953199029464431492952247552299351925166805521093099602592416848713919737912014208231852352134174907700743411722539187111765550515826687661252604880770809014109371715828479018832001092508197790518178537277208903837100924898642752464979364095088961579830643496529607908673991141974735380881157616063953625023818612177883905102686559255609441057409185781869887900601557155872784)] 5 1108574071699459)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 3410431525483583473514865235472491407628080953199029464431492952247552299351925166805521093099602592416848713919737912014208231852352134174907700743411722539187111765550515826687661252604880770809014109371715828479018832001092508197790518178537277208903837100924898642752464979364095088961579830643496529607908673991141974735380881157616063953625023818612177883905102686559255609441057409185781869887900601557155872784)] 1 63)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 101 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 1753193840698079325381264614928092138506673148689466032171653935330500212109948484751648814194272639680472141637771927178797356767613485074563519543052511032702480685844155008801457368138093421536679803102833556517750859667793518410361510630007738503849171859214937769858824024898270151539432110034611617291601895281817092722498097445052801833116119515889236238053844944112890074294149541215869203785407724400340099088)] 5 1108574071699461)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 1753193840698079325381264614928092138506673148689466032171653935330500212109948484751648814194272639680472141637771927178797356767613485074563519543052511032702480685844155008801457368138093421536679803102833556517750859667793518410361510630007738503849171859214937769858824024898270151539432110034611617291601895281817092722498097445052801833116119515889236238053844944112890074294149541215869203785407724400340099088)] 1 63)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 101 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10686

namespace NOTTKernel.R10686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10686
