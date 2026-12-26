import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005392927744,[],[[648406748471800000,0,3,4],[201248082214000000,0,5,6],[7006302959010000,7,6,7],[40141069862050000000,25,7,20,173],[6741159680000000,1,0],[6741159680000000,1,1],[6741159680000000,1,2],[6741159680000000,1,3],[6741159680000000,1,4],[6741159680000000,1,5],[6741159680000000,1,6],[6741159680000000,1,7]]⟩
def wire : List Int := (([8,1,-9577890839639,24,0,0,0,808214324984,0,0,1,1,1,807540209016,0,1,0,674115968,2,1,1,807540209016,0,1,0,674115968,3,2,1,806866093048,0,2,2,1348231936,1,1348231936,5,2,1,806866093048,0,1,1,1348231936,7,3,1,806191977080] ++ [0,2,5,2022347904,3,2022347904,11,3,1,806191977080,0,1,3,2022347904,15,4,1,805517861112,0,2,11,2696463872,7,2696463872,21,3,1,980333637127,0,1,5,5963664852481,23,4,1,979659521159,0,2,21,2696463872,7,5790197308402,31,5,1,978985405191,0,2]) ++ ([23,3370579840,15,-867337720395,39,4,1,805517861112,0,1,7,2696463872,47,5,1,804843745144,0,2,39,3370579840,15,3370579840,55,5,1,978985405191,0,2,39,5616729764323,23,3370579840,63,6,1,978311289223,0,3,55,4044695808,47,-1040805264474,31,4044695808,95,6,1,103539333276] ++ ([0,1,31,7265157253630,127,7,1,102865217308,0,2,95,4718811776,63,6128122503405,149,4,1,877468419819,0,1,21,411460869232,151,5,1,876794303851,0,2,149,3370579840,23,514326086540,159,6,1,876120187883,0,2,151,4044695808,31,617191303848,183,6,1,876120187883,0,2] ++ [151,4044695808,55,617191303848,191,7,1,875446071915,0,3,183,4718811776,159,4718811776,63,720056521156,223,7,1,674115968,0,2,159,8140603325545,95,720056521156,255,8,1,0,0,3,223,5392927744,191,7003568575320,127,822921738464])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,149,151,159,183,191,223,255],24,255,-9577890839639,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,808214324984,0,5920350716915,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,149,151,159,183,191,223,255]⟩] [⟨1,807540209016,0,5919676600947,[(0, 674115968)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,149,151,159,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,807540209016,0,5919676600947,[(0, 674115968)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨3,806866093048,0,5918328369011,[(2, 1348231936),(1, 1348231936)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,806866093048,0,5918328369011,[(1, 1348231936)],[5,7,15,21,23,31,39,47,55,63,95,127,149,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,806191977080,0,5916306021107,[(5, 2022347904),(3, 2022347904)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,806191977080,0,5916306021107,[(3, 2022347904)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,805517861112,0,5913609557235,[(11, 2696463872),(7, 2696463872)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,980333637127,0,6961155981389,[(5, 5963664852481)],[21,23,31,55,63,95,127,149,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,979659521159,0,6958459517517,[(21, 2696463872),(7, 5790197308402)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,978985405191,0,6955088937677,[(23, 3370579840),(15, -867337720395)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,805517861112,0,5913609557235,[(7, 2696463872)],[39,47,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,804843745144,0,5910238977395,[(39, 3370579840),(15, 3370579840)],[47,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,978985405191,0,6955088937677,[(39, 5616729764323),(23, 3370579840)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,978311289223,0,6951044241869,[(55, 4044695808),(47, -1040805264474),(31, 4044695808)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,103539333276,0,725449448900,[(31, 7265157253630)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,102865217308,0,822921738464,[(95, 4718811776),(63, 6128122503405)],[127,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,877468419819,0,7015702662744,[(21, 411460869232)],[149,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,876794303851,0,7012332082904,[(149, 3370579840),(23, 514326086540)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,876120187883,0,7008287387096,[(151, 4044695808),(31, 617191303848)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,876120187883,0,7008287387096,[(151, 4044695808),(55, 617191303848)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,875446071915,0,7003568575320,[(183, 4718811776),(159, 4718811776),(63, 720056521156)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,674115968,0,5392927744,[(159, 8140603325545),(95, 720056521156)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 5392927744),(191, 7003568575320),(127, 822921738464)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,149,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(23, 106, 107515949664912),(22, 23, 41030977490527),(21, 50, -277584728348222),(20, 12, -38570190028932),(19, 14, -77664984676098),(18, 5, -16100521525691),(17, 1, -3200742770022),(16, 33, -33389182950817),(15, 9, -1752993081409),(14, 24, -178753599257112),(13, 7, -26810231109217),(12, 8, -76542232800952),(11, 3, -28713449039877),(10, 9, -67139408364079),(9, 4, -14960453681669),(8, 1, -3612203639254),(7, 5, -47855748399795),(6, 2, -19147692287662),(5, 3, -28721538431493),(4, 1, -9575868491735),(3, 2, -19151736983470),(2, 1, -9577216723671),(1, 1, -9577216723671),(0, 1, -9577890839639)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,37,[]⟩,⟨2,30,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,14,[]⟩,⟨7,8,[]⟩,⟨11,30,[1,8,9,19,22,23,27,28,29]⟩,⟨15,11,[9,10]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,5,[3,4]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R06957

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06957

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06957

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06957

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06957

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06957

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R06957

namespace NOTTKernel.R06957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06957
