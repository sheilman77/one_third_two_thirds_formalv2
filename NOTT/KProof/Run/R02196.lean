import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002153329073,[],[[397883456543200000,0,2,3],[497358183898300000,0,3,4],[58196757156200000,0,5,6],[4659236424620000000,1,6],[3076184390000000,1,0],[3076184390000000,1,1],[3076184390000000,1,2],[3076184390000000,1,3],[3076184390000000,1,4],[3076184390000000,1,5]]⟩
def wire : List Int := (([7,2,-7085715747450,27,0,0,0,467769353096,0,0,1,1,0,467461734657,0,1,0,307618439,2,1,1,467461734657,0,1,0,307618439,3,2,1,467154116218,0,2,2,615236878,1,615236878,5,2,1,467154116218,0,1,1,615236878,7,3,1,466846497779] ++ ([0,2,5,922855317,3,922855317,9,2,1,467154116218,0,1,1,3979449802310,11,3,1,466846497779,0,2,9,922855317,3,3979757420749,13,3,1,466846497779,0,2,9,922855317,5,922855317,15,4,1,466538879340,0,3,13,1230473756,11,1230473756,7,1230473756,19,3] ++ [1,466846497779,0,1,3,4974504694300,23,4,1,466538879340,0,2,19,1230473756,7,4974812312739,27,4,1,466538879340,0,2,19,3980065039188,11,1230473756,31,5,1,466231260901,0,3,27,1538092195,23,1538092195,15,1538092195,34,2,1,467154116218,0,1,2,615236878,35,3])) ++ ([1,466846497779,0,2,34,922855317,3,922855317,39,4,1,466538879340,0,2,35,1230473756,7,1230473756,43,4,1,466538879340,0,2,35,3980065039188,11,1230473756,47,5,1,466231260901,0,3,43,1538092195,39,1538092195,15,1538092195,51,4,1,466538879340,0,2,35,4974812312739] ++ ([19,1230473756,55,5,1,466231260901,0,3,51,1538092195,39,4975119931178,23,1538092195,59,5,1,466231260901,0,3,51,3980372657627,43,1538092195,27,1538092195,63,6,1,465923642462,0,4,59,1845710634,55,1845710634,47,1845710634,31,1845710634,87,5,1,615236878,0,1,23,2911585783872] ++ [95,6,1,307618439,0,2,87,1845710634,31,3377509426334,119,6,1,307618439,0,2,87,1845710634,55,2795541854772,127,7,1,0,0,3,119,2153329073,95,2153329073,63,3261465497234])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,87,95,119,127],27,127,-7085715747450,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,467769353096,0,3267925484453,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,467461734657,0,3267617866014,[(0, 307618439)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] [⟨2,467461734657,0,3267617866014,[(0, 307618439)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,467154116218,0,3267002629136,[(2, 615236878),(1, 615236878)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,467154116218,0,3267002629136,[(1, 615236878)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,466846497779,0,3266079773819,[(5, 922855317),(3, 922855317)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,467154116218,0,3267002629136,[(1, 3979449802310)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,466846497779,0,3266079773819,[(9, 922855317),(3, 3979757420749)],[11,15,27,31,43,47,59,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,466846497779,0,3266079773819,[(9, 922855317),(5, 922855317)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,466538879340,0,3264849300063,[(13, 1230473756),(11, 1230473756),(7, 1230473756)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,466846497779,0,2800463749796,[(3, 4974504694300)],[19,23,27,31,51,55,59,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,466538879340,0,2799233276040,[(19, 1230473756),(7, 4974812312739)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,466538879340,0,3264849300063,[(19, 3980065039188),(11, 1230473756)],[27,31,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,466231260901,0,3263311207868,[(27, 1538092195),(23, 1538092195),(15, 1538092195)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,467154116218,0,3267002629136,[(2, 615236878)],[34,35,39,43,47,51,55,59,63,119,127]⟩] [⟨15,466846497779,0,3266079773819,[(34, 922855317),(3, 922855317)],[35,39,43,47,51,55,59,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,466538879340,0,3264849300063,[(35, 1230473756),(7, 1230473756)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,466538879340,0,3264849300063,[(35, 3980065039188),(11, 1230473756)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,466231260901,0,3263311207868,[(43, 1538092195),(39, 1538092195),(15, 1538092195)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,466538879340,0,2799233276040,[(35, 4974812312739),(19, 1230473756)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,466231260901,0,2797695183845,[(51, 1538092195),(39, 4975119931178),(23, 1538092195)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,466231260901,0,3263311207868,[(51, 3980372657627),(43, 1538092195),(27, 1538092195)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,465923642462,0,3261465497234,[(59, 1845710634),(55, 1845710634),(47, 1845710634),(31, 1845710634)],[63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,615236878,0,3999039707,[(23, 2911585783872)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,307618439,0,2153329073,[(87, 1845710634),(31, 3377509426334)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,307618439,0,2153329073,[(87, 1845710634),(55, 2795541854772)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 2153329073),(95, 2153329073),(63, 3261465497234)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,87,95,119]⟩
def initial : Sparse.Cells := [(26, 114, 44328113459773),(25, 21, 15030224418385),(24, 23, 7981796012356),(23, 5, 4012640298975),(22, 70, -207081238256560),(21, 16, -14821197614047),(20, 16, -33720314110112),(19, 5, -10545288620385),(18, 20, -101833683762980),(17, 6, -18622829985768),(16, 6, -42495837378360),(15, 3, -21251610110448),(14, 1, -7084792892133),(13, 18, -56835242513801),(12, 5, -5571861310174),(11, 5, -10545288620385),(10, 2, -4220576395666),(9, 8, -40745778242752),(8, 2, -10188905508200),(7, 3, -9315106414152),(6, 1, -3105958326701),(5, 3, -21251610110448),(4, 1, -7084792892133),(3, 2, -14169585784266),(2, 1, -7085408129011),(1, 1, -7085408129011),(0, 1, -7085715747450)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,62,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,38,[23,29]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,16,[]⟩]
def batchB013 : List Choice := [⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R02196

namespace NOTTKernel.R02196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02196
