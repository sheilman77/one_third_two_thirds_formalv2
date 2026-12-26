import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005137197652,[],[[583734340209700000,0,5,6],[162921454221600000,0,7,8],[126672102784400000,4,1,2],[1266721027844000000,27,9418],[5707997390000000,1,0],[5707997390000000,1,1],[5707997390000000,1,2],[5707997390000000,1,3],[5707997390000000,1,4],[5707997390000000,1,5],[5707997390000000,1,6],[5707997390000000,1,7],[5707997390000000,1,8]]⟩
def wire : List Int := (([9,6,-13961613805590,26,0,0,0,1364075516321,-7600326167064,0,1,1,0,1455722007410,-7600326167064,1,0,-91646491089,2,1,1,4566397911,0,1,0,1359509118410,3,2,1,96212889000,0,2,2,-183292982178,1,2719018236820,5,2,1,2629654944688,-7600326167064,1,1,-2347865874556,7,3,1,1270145826278] ++ ([0,2,5,4078527355230,3,-3521798811834,9,2,1,1455151207671,-7600326167064,1,1,1141599478,11,3,1,95642089261,0,2,9,4078527355230,3,1712399217,13,3,1,2629084144949,-7600326167064,2,9,-3521798811834,5,1712399217,15,4,1,1269575026539,0,3,13,5438036473640,11,-4695731749112,7,2283198956,23,4] ++ [1,1269575026539,0,1,7,2283198956,31,5,1,1269004226800,0,2,23,2853998695,15,2853998695,55,5,1,1269004226800,0,1,23,2853998695,63,6,1,1268433427061,0,2,55,3424798434,31,3424798434,95,6,1,1268433427061,0,1,31,5840768200531,127,7,1,1267862627322,0,2])) ++ ([95,3995598173,63,3995598173,141,4,1,2628513345210,-7600326167064,1,13,2283198956,143,5,1,1269004226800,0,2,141,6797545592050,15,2853998695,159,6,1,1268433427061,0,2,143,3424798434,31,3424798434,191,7,1,1267862627322,0,2,159,3995598173,63,3995598173,223,7,1,1267862627322,0,2] ++ ([159,5841339000270,95,3995598173,255,8,1,1267291827583,0,3,223,4566397912,191,4566397912,127,4566397912,351,7,1,1141599478,0,1,95,10500257335297,383,8,1,570799739,0,2,351,4566397912,127,11767549162880,479,8,1,570799739,0,2,351,4566397912,223,10138334620664,511,9,1,0] ++ [0,3,479,5137197651,383,5137197651,255,11405626448247])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,351,383,479,511],26,511,-13961613805590,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1364075516321,-7600326167064,7902664027798,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,1455722007410,-7600326167064,9445466128386,[(0, -91646491089)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,351,383,479,511]⟩] [⟨2,4566397911,0,6543154909388,[(0, 1359509118410)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,96212889000,0,6726447891566,[(2, -183292982178),(1, 2719018236820)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2629654944688,-7600326167064,15501277795647,[(1, -2347865874556)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1270145826278,0,11422750440417,[(5, 4078527355230),(3, -3521798811834)],[7,15,23,31,55,63,95,127,143,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1455151207671,-7600326167064,10803262847579,[(1, 1141599478)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,95642089261,0,6724735492349,[(9, 4078527355230),(3, 1712399217)],[11,15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2629084144949,-7600326167064,16858503715101,[(9, -3521798811834),(5, 1712399217)],[13,15,31,63,95,127,141,143,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1269575026539,0,11420467241461,[(13, 5438036473640),(11, -4695731749112),(7, 2283198956)],[15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1269575026539,0,11420467241461,[(7, 2283198956)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1269004226800,0,11417613242766,[(23, 2853998695),(15, 2853998695)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,1269004226800,0,11417613242766,[(23, 2853998695)],[55,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1268433427061,0,11414188444332,[(55, 3424798434),(31, 3424798434)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1268433427061,0,10147467416488,[(31, 5840768200531)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,1267862627322,0,11410192846159,[(95, 3995598173),(63, 3995598173)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,2628513345210,-7600326167064,18215158834816,[(13, 2283198956)],[141,143,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1269004226800,0,11417613242766,[(141, 6797545592050),(15, 2853998695)],[143,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,1268433427061,0,11414188444332,[(143, 3424798434),(31, 3424798434)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1267862627322,0,11410192846159,[(159, 3995598173),(63, 3995598173)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1267862627322,0,10143471818315,[(159, 5841339000270),(95, 3995598173)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1267291827583,0,11405626448247,[(223, 4566397912),(191, 4566397912),(127, 4566397912)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨22,1141599478,0,9703595563,[(95, 10500257335297)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,570799739,0,5137197651,[(351, 4566397912),(127, 11767549162880)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,570799739,0,5137197651,[(351, 4566397912),(223, 10138334620664)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 5137197651),(383, 5137197651),(255, 11405626448247)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(25, 171, 97345605330317),(24, 43, 81554055518764),(23, 36, 20313586068659),(22, 11, 21550441881846),(21, 92, -1054245508110259),(20, 32, -264473324601362),(19, 35, -494716476854582),(18, 21, -293233006380514),(17, 10, -135104088135366),(16, 2, -49169417217269),(15, 25, -295475815262219),(14, 11, -93952388806421),(13, 14, -201623316410123),(12, 3, -43470424575937),(11, 11, -158200839012262),(10, 3, -43478986572022),(9, 8, -114753246425885),(8, 2, -49173983615181),(7, 3, -34089806272754),(6, 1, -21652444864265),(5, 3, -43485836168890),(4, 1, -24001452338299),(3, 2, -24119639729217),(2, 1, -12602104687180),(1, 1, -21653586463743),(0, 1, -21561939972654)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,85,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩]
def batchB002 : List Choice := [⟨5,47,[]⟩,⟨7,9,[]⟩]
def batchB004 : List Choice := [⟨9,45,[]⟩,⟨11,14,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨55,4,[]⟩]
def batchB011 : List Choice := [⟨63,3,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,4,[]⟩,⟨143,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB011)))
end NOTTKernel.R06457

namespace NOTTKernel.R06457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06457
