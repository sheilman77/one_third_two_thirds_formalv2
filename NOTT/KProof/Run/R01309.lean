import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨31416000000000,314193789846681360,[1,1,1,2,1,3,1,3,2,8,3,11,3,14,3,17],[[7812454395784500000000,0,1,2],[8677775107012149600000,0,2,3],[9124219624628539200000,0,3,4],[1323279552189672000000000,11,1],[254216331906490800000000,25,6,20,157],[48271209589680000000,1,0],[48271209589680000000,1,1],[48271209589680000000,1,2],[48271209589680000000,1,3],[48271209589680000000,1,4],[48271209589680000000,1,5],[48271209589680000000,1,6],[1,33,1,1,1323279552189672000000000],[1,34,1,1,51607902535397208000000000],[1,33,3,1,1323279552189672000000000],[1,34,3,0,661639776094836000000000],[1,33,5,1,1323279552189672000000000],[1,34,5,0,1323279552189672000000000],[1,33,7,1,2646559104379344000000000],[1,34,7,0,882186368126448000000000],[1,33,9,1,1323279552189672000000000],[1,34,9,0,1323279552189672000000000],[1,33,11,1,2646559104379344000000000],[1,34,11,0,882186368126448000000000],[1,33,13,1,2646559104379344000000000],[1,34,13,0,1323279552189672000000000],[1,33,15,1,7939677313138032000000000],[1,34,15,0,992459664142254000000000],[1,33,23,1,2646559104379344000000000],[1,34,23,0,882186368126448000000000],[1,33,31,1,10586236417517376000000000],[1,34,31,0,962385128865216000000000],[1,33,55,1,2646559104379344000000000],[1,34,55,0,882186368126448000000000],[1,33,63,1,13232795521896720000000000],[1,34,63,0,945199680135480000000000],[1,33,119,1,2646559104379344000000000],[1,34,119,0,882186368126448000000000],[1,33,127,1,15879354626276064000000000],[1,34,127,0,934079683898592000000000]]⟩
def wire : List Int := (([7,4,-3996959980269,16,0,0,0,162914326612,0,0,1,1,1,162760674939,-1642726716813,1,0,153651673,2,1,1,162760674939,0,1,0,153651673,3,2,1,162607023266,21060598933,2,2,307303346,1,307303346,5,2,1,162607023266,42121197867,1,1,2487082957721,7,3,1,162453371593] ++ [28080798578,2,5,460955019,3,460955019,9,2,1,162607023266,42121197867,1,1,2762522450727,11,3,1,162453371593,28080798578,2,9,460955019,3,2762676102400,13,3,1,162453371593,42121197867,2,9,2487236609394,5,460955019,15,4,1,162299719920,31590898400,3,13,614606692,11,614606692,7,614606692,23,4]) ++ ([1,162299719920,28080798578,1,7,2904937125354,31,5,1,162146068247,30633598448,2,23,768258365,15,768258365,55,5,1,162146068247,28080798578,1,23,768258365,63,6,1,161992416574,30086569905,2,55,921910038,31,921910038,119,6,1,153651673,28080798578,1,55,971954499444,127,7,1,0,29732610259,2] ++ [119,1075561711,63,1133946916018]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,119,127],16,127,-3996959980269,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,162914326612,0,1137173601151,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,119,127]⟩] (HAppend.hAppend [⟨1,162760674939,-1642726716813,1137019949478,[(0, 153651673)],[1,3,5,7,9,11,13,15,23,31,55,63,119,127]⟩] [⟨2,162760674939,0,1137019949478,[(0, 153651673)],[2,3,7,11,15,23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,162607023266,21060598933,1136712646132,[(2, 307303346),(1, 307303346)],[3,7,11,15,23,31,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,162607023266,42121197867,1136712646132,[(1, 2487082957721)],[5,7,13,15,23,31,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,162453371593,28080798578,1136251691113,[(5, 460955019),(3, 460955019)],[7,15,23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,162607023266,42121197867,1136712646132,[(1, 2762522450727)],[9,11,13,15,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,162453371593,28080798578,1136251691113,[(9, 460955019),(3, 2762676102400)],[11,15,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,162453371593,42121197867,1136251691113,[(9, 2487236609394),(5, 460955019)],[13,15,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,162299719920,31590898400,1135637084421,[(13, 614606692),(11, 614606692),(7, 614606692)],[15,31,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,162299719920,28080798578,973798319520,[(7, 2904937125354)],[23,31,55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,162146068247,30633598448,1134868826056,[(23, 768258365),(15, 768258365)],[31,63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,162146068247,28080798578,973030061155,[(23, 768258365)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,161992416574,30086569905,1133946916018,[(55, 921910038),(31, 921910038)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨14,153651673,28080798578,1075561711,[(55, 971954499444)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,29732610259,0,[(119, 1075561711),(63, 1133946916018)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,119]⟩
def initial : Sparse.Cells := [(15, 17, 3511986818426),(14, 3, 2215883488905),(13, 14, -14582380179863),(12, 3, -699980009427),(11, 11, -13895306910976),(10, 3, -702284784522),(9, 8, -13201472968463),(8, 2, -172067288597),(7, 3, -3617226372816),(6, 1, -1192162680002),(5, 3, -9417096160584),(4, 1, -1467602173008),(3, 2, -7950876852634),(2, 1, -3996806328596),(1, 1, -5639533045409),(0, 1, -3996959980269)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[]⟩]
def batchB001 : List Choice := [⟨2,62,[]⟩,⟨3,28,[]⟩]
def batchB003 : List Choice := [⟨5,6,[]⟩,⟨7,8,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01309

namespace NOTTKernel.R01309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01309
