import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,51],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070780914161,[],[[13016374049770000,7,4,5],[1301637404977000000000,5,5,6],[2282073863378000,12,2,5],[1416288731644000,12,3,5],[184918129751150000000,25,6,20,157],[101115591660000000,1,0],[101115591660000000,1,1],[101115591660000000,1,2],[101115591660000000,1,3],[101115591660000000,1,4],[101115591660000000,1,5],[101115591660000000,1,6]]⟩
def wire : List Int := (([7,4,-21898462792164,27,0,0,0,3769143509184,0,0,1,1,1,3759031950018,0,1,0,10111559166,2,1,1,5384191332003,0,1,0,-1615047822819,3,2,1,5374079772837,0,2,2,20223118332,1,-3230095645638,5,2,1,1466846527474,0,1,1,4584370845088,7,3,1,3081894350293] ++ ([0,2,5,-4845143468457,3,6876556267632,9,2,1,2332631659208,0,1,1,2852800581620,11,3,1,3947679482027,0,2,9,-4845143468457,3,4279200872430,13,3,1,40446236664,0,2,9,6876556267632,5,4279200872430,15,4,1,1655494059483,0,3,13,-6460191291276,11,9168741690176,7,5705601163240,19,3] ++ [1,3738808831687,0,1,3,4905812823450,23,4,1,1446623409143,0,2,19,9168741690176,7,6541083764600,27,4,1,2312408540877,0,2,19,5705601163240,11,6541083764600,31,5,1,20223118333,0,3,27,11460927112720,23,7132001454050,15,8176354705750,34,2,1,7770804962882,0,1,2,-4773227261758,35,3])) ++ ([1,7760693403716,0,2,34,30334677498,3,-7159840892637,39,4,1,5468507981172,0,2,35,9168741690176,7,-9546454523516,43,4,1,6334293112906,0,2,35,5705601163240,11,-9546454523516,47,5,1,4042107690362,0,3,43,11460927112720,39,7132001454050,15,-11933068154395,51,4,1,6125422462566,0,2,35,6541083764600] ++ ([19,-9546454523516,55,5,1,3833237040022,0,3,51,11460927112720,39,8176354705750,23,-11933068154395,59,5,1,4699022171756,0,3,51,7132001454050,43,8176354705750,27,-11933068154395,63,6,1,2406836749212,0,4,59,13753112535264,55,8558401744860,47,9811625646900,31,-14319681785274,115,5,1,3718585713354,0,1,51,12034183746060] ++ [119,6,1,1426400290810,0,2,115,13753112535264,55,14441020495272,123,6,1,2292185422544,0,2,115,8558401744860,59,14441020495272,127,7,1,0,0,3,123,16045297957808,119,9984802035670,63,16847857244484])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123,127],27,127,-21898462792164,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3769143509184,0,13118022150368,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend [⟨1,3759031950018,0,13107910591202,[(0, 10111559166)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5384191332003,0,23098040063824,[(0, -1615047822819)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5374079772837,0,23077816945492,[(2, 20223118332),(1, -3230095645638)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1466846527474,0,8523539746114,[(1, 4584370845088)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3081894350293,0,16201260677860,[(5, -4845143468457),(3, 6876556267632)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2332631659208,0,11120895141316,[(1, 2852800581620)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3947679482027,0,19873271855136,[(9, -4845143468457),(3, 4279200872430)],[11,15,27,31,43,47,59,63,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,40446236664,0,4244338873684,[(9, 6876556267632),(5, 4279200872430)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1655494059483,0,10704530164960,[(13, -6460191291276),(11, 9168741690176),(7, 5705601163240)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3738808831687,0,18828918603436,[(3, 4905812823450)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,1446623409143,0,9660176913260,[(19, 9168741690176),(7, 6541083764600)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2312408540877,0,13989102571930,[(19, 5705601163240),(11, 6541083764600)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,20223118333,0,2528175459210,[(27, 11460927112720),(23, 7132001454050),(15, 8176354705750)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,7770804962882,0,41801253604366,[(2, -4773227261758)],[34,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨15,7760693403716,0,41770918926868,[(34, 30334677498),(3, -7159840892637)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5468507981172,0,32602177236692,[(35, 9168741690176),(7, -9546454523516)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6334293112906,0,38120410004104,[(35, 5705601163240),(11, -9546454523516)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4042107690362,0,26659482891384,[(43, 11460927112720),(39, 7132001454050),(15, -11933068154395)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6125422462566,0,35772098316994,[(35, 6541083764600),(19, -9546454523516)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3833237040022,0,24425822530942,[(51, 11460927112720),(39, 8176354705750),(23, -11933068154395)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4699022171756,0,30486318453080,[(51, 7132001454050),(43, 8176354705750),(27, -11933068154395)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,2406836749212,0,16847857244484,[(59, 13753112535264),(55, 8558401744860),(47, 9811625646900),(31, -14319681785274)],[63,127]⟩] (List.replicate 51 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3718585713354,0,23737914570934,[(51, 12034183746060)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,1426400290810,0,9984802035670,[(115, 13753112535264),(55, 14441020495272)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,2292185422544,0,16045297957808,[(115, 8558401744860),(59, 14441020495272)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 16045297957808),(119, 9984802035670),(63, 16847857244484)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,115,119,123]⟩
def initial : Sparse.Cells := [(26, 112, 691274533281796),(25, 21, -138187209620382),(24, 21, -59400762632588),(23, 5, -69286667111123),(22, 70, -837119601442152),(21, 16, -342748879157911),(20, 16, -289935986122137),(19, 5, -129457585841423),(18, 20, -414302983949830),(17, 6, -166644406190894),(16, 6, -149328703556214),(15, 3, -91187819359804),(14, 1, -28286737876741),(13, 18, -85594221497326),(12, 5, -71699681858369),(11, 5, -57847119750625),(10, 2, -38800108728387),(9, 8, -114422900368182),(8, 2, -25183773899226),(7, 3, -63934026750262),(6, 1, -19035550651378),(5, 3, -57007745696390),(4, 1, -17303980387910),(3, 2, -48611734375287),(2, 1, -23513510614983),(1, 1, -21888351232998),(0, 1, -21898462792164)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,17,[]⟩,⟨7,4,[]⟩,⟨9,13,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB018 : List Choice := [⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB018)⟩
end NOTTKernel.R00590

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00590

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00590

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00590

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00590

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00590

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB018)
end NOTTKernel.R00590

namespace NOTTKernel.R00590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,51],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00590
