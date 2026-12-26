import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040777253181,[],[[190407305588600000,4,6,7],[40479634720570000,7,7,8],[40479634720570000000,25,8,100,943],[45308059090000000,1,0],[45308059090000000,1,1],[45308059090000000,1,2],[45308059090000000,1,3],[45308059090000000,1,4],[45308059090000000,1,5],[45308059090000000,1,6],[45308059090000000,1,7],[45308059090000000,1,8]]⟩
def wire : List Int := (([9,1,-34656184257161,34,0,0,0,4088740725236,0,0,1,1,1,4084209919327,0,1,0,4530805909,2,1,1,4084209919327,0,1,0,4530805909,3,2,1,5085800434398,0,2,2,-2003181030142,1,-2003181030142,5,2,1,4079679113418,0,1,1,9061611818,7,3,1,5081269628489] ++ ([0,2,5,-3004771545213,3,13592417727,11,3,1,5081269628489,0,1,3,13592417727,15,4,1,5076738822580,0,2,11,18123223636,7,18123223636,21,3,1,4213764825978,0,1,5,-402257137680,23,4,1,5215355341049,0,2,21,-4006362060284,7,-536342850240,31,5,1,5210824535140,0,2] ++ [23,22654029545,15,-670428562800,47,5,1,5210824535140,0,1,15,-670428562800,63,6,1,5344910247700,0,2,47,-804514275360,31,-804514275360,85,4,1,2166544445715,0,1,21,8188881521052,87,5,1,3168134960786,0,2,85,-5007952575355,23,10236101901315,95,6,1,3163604154877,0,2,87,27184835454])) ++ (([31,12283322281578,127,7,1,3297689867437,0,2,95,-938599987920,63,14330542661841,175,6,1,1917665473612,0,1,47,19758954369168,191,7,1,2051751186172,0,2,175,-938599987920,63,23052113430696,255,8,1,4530805909,0,2,191,16377763042104,127,26345272492224,259,3,1,5081269628489,0,1,3,13592417727] ++ [263,4,1,5076738822580,0,2,259,18123223636,7,18123223636,267,4,1,5076738822580,0,2,259,18123223636,11,18123223636,271,5,1,5072208016671,0,3,267,22654029545,263,22654029545,15,22654029545,279,5,1,5210824535140,0,2,263,-670428562800,23,22654029545,287,6,1,5206293729231,0,3]) ++ ([279,27184835454,271,-804514275360,31,27184835454,303,6,1,5206293729231,0,2,271,-804514275360,47,27184835454,319,7,1,5340379441791,0,3,303,-938599987920,287,-938599987920,63,31715641363,343,6,1,3163604154877,0,2,279,12283322281578,87,27184835454,351,7,1,3159073348968,0,3,343,31715641363,287,14330542661841] ++ [95,31715641363,383,8,1,3293159061528,0,3,351,-1072685700480,319,16377763042104,127,36246447272,431,7,1,1913134667703,0,2,303,23052113430696,175,31715641363,447,8,1,2047220380263,0,3,431,-1072685700480,319,26345272492224,191,36246447272,511,9,1,0,0,3,447,18424983422367,383,29638431553752,255,40777253181])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511],34,511,-34656184257161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4088740725236,0,28266898818683,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩] [⟨1,4084209919327,0,28262368012774,[(0, 4530805909)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,4084209919327,0,32597000724954,[(0, 4530805909)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩] [⟨3,5085800434398,0,34600181755096,[(2, -2003181030142),(1, -2003181030142)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4079679113418,0,28253306400956,[(1, 9061611818)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5081269628489,0,34586589337369,[(5, -3004771545213),(3, 13592417727)],[7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5081269628489,0,34586589337369,[(3, 13592417727)],[11,15,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5076738822580,0,34568466113733,[(11, 18123223636),(7, 18123223636)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4213764825978,0,28655563538636,[(5, -402257137680)],[21,23,31,63,85,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5215355341049,0,35710736494254,[(21, -4006362060284),(7, -536342850240)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5210824535140,0,37730772039063,[(23, 22654029545),(15, -670428562800)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5210824535140,0,35238894676533,[(15, -670428562800)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5344910247700,0,39470653725981,[(47, -804514275360),(31, -804514275360)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,2166544445715,0,20466682017584,[(21, 8188881521052)],[85,87,95,127,255,343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3168134960786,0,25474634592939,[(85, -5007952575355),(23, 10236101901315)],[87,95,127,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3163604154877,0,25447449757485,[(87, 27184835454),(31, 12283322281578)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3297689867437,0,26386049745405,[(95, -938599987920),(63, 14330542661841)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,1917665473612,0,15479940307365,[(47, 19758954369168)],[175,191,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,2051751186172,0,16418540295285,[(175, -938599987920),(63, 23052113430696)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,4530805909,0,40777253181,[(191, 16377763042104),(127, 26345272492224)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5081269628489,0,39640674130404,[(3, 13592417727)],[259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5076738822580,0,39622550906768,[(259, 18123223636),(7, 18123223636)],[263,271,279,287,303,319,343,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5076738822580,0,39622550906768,[(259, 18123223636),(11, 18123223636)],[267,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,5072208016671,0,39599896877223,[(267, 22654029545),(263, 22654029545),(15, 22654029545)],[271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,5210824535140,0,40880783776213,[(263, -670428562800),(23, 22654029545)],[279,287,319,343,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,5206293729231,0,42896288515113,[(279, 27184835454),(271, -804514275360),(31, 27184835454)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5206293729231,0,40404411152583,[(271, -804514275360),(47, 27184835454)],[303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5340379441791,0,44770255914591,[(303, -938599987920),(287, -938599987920),(63, 31715641363)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,3163604154877,0,28597461494635,[(279, 12283322281578),(87, 27184835454)],[343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,3159073348968,0,28565745853272,[(343, 31715641363),(287, 14330542661841),(95, 31715641363)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3293159061528,0,29638431553752,[(351, -1072685700480),(319, 16377763042104),(127, 36246447272)],[383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨31,1913134667703,0,17352297721887,[(303, 23052113430696),(175, 31715641363)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,2047220380263,0,18424983422367,[(431, -1072685700480),(319, 26345272492224),(191, 36246447272)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨33,0,0,0,[(447, 18424983422367),(383, 29638431553752),(255, 40777253181)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447]⟩
def initial : Sparse.Cells := [(33, 308, 1353782239138908),(32, 108, -1485810318679573),(31, 24, -363550237100925),(30, 153, -3706374157892413),(29, 60, -1485268086566340),(28, 14, -370797104131838),(27, 65, -2501294133353476),(26, 19, -713019884001669),(25, 32, -1203139281439740),(24, 9, -338973329317054),(23, 14, -514418749988764),(22, 4, -146492475360124),(21, 5, -184121715521135),(20, 2, -73282484127334),(19, 47, 19471947471695),(18, 19, -308352885906380),(17, 5, -88679086489295),(16, 28, -721020294204173),(15, 14, -370797104131838),(14, 5, -142509599526256),(13, 1, -26855967456062),(12, 14, -537710387507229),(11, 5, -187473858335135),(10, 9, -338973329317054),(9, 4, -151590087100099),(8, 1, -35044848977114),(7, 5, -184121715521135),(6, 2, -73282484127334),(5, 3, -110929847511981),(4, 1, -34642591839434),(3, 2, -73309668962788),(2, 1, -34651653451252),(1, 1, -34651653451252),(0, 1, -34656184257161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07183

namespace NOTTKernel.R07183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07183

namespace NOTTKernel.R07183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07183

namespace NOTTKernel.R07183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07183

namespace NOTTKernel.R07183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07183

namespace NOTTKernel.R07183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07183

namespace NOTTKernel.R07183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07183
