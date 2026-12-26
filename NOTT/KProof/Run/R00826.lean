import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨2280000000000,22802355359127720,[1,1,1,2,1,3,1,3,2,8,1,4,3,15,4,19],[[436557508964052000000,0,1,2],[539200749658356000000,0,2,3],[738254968814664000000,0,3,4],[6712108036083600000000,1,5],[124726237046841000000000,11,1],[3925598550000000000,1,0],[3925598550000000000,1,1],[3925598550000000000,1,2],[3925598550000000000,1,3],[3925598550000000000,1,4],[1,33,1,1,124726237046841000000000],[1,34,1,1,4864323244826799000000000],[1,33,3,1,124726237046841000000000],[1,34,3,0,62363118523420500000000],[1,33,5,1,124726237046841000000000],[1,34,5,0,124726237046841000000000],[1,33,7,1,249452474093682000000000],[1,34,7,0,83150824697894000000000],[1,33,9,1,124726237046841000000000],[1,34,9,0,124726237046841000000000],[1,33,11,1,249452474093682000000000],[1,34,11,0,83150824697894000000000],[1,33,13,1,249452474093682000000000],[1,34,13,0,124726237046841000000000],[1,33,15,1,748357422281046000000000],[1,34,15,0,93544677785130750000000],[1,33,21,1,124726237046841000000000],[1,34,21,0,124726237046841000000000],[1,33,23,1,374178711140523000000000],[1,34,23,0,93544677785130750000000],[1,33,29,1,374178711140523000000000],[1,34,29,0,124726237046841000000000],[1,33,31,1,1496714844562092000000000],[1,34,31,0,99780989637472800000000],[1,33,55,1,374178711140523000000000],[1,34,55,0,93544677785130750000000],[1,33,63,1,1870893555702615000000000],[1,34,63,0,98468081879085000000000]]⟩
def wire : List Int := (([6,4,-4679092755332,16,0,0,0,295251580212,0,0,1,1,1,295079404837,-2133475107381,1,0,172175375,2,1,1,295079404837,0,1,0,172175375,3,2,1,294907229462,27352244966,2,2,344350750,1,344350750,5,2,1,294907229462,54704489932,1,1,1915070267259,7,3,1,294735054087] ++ [36469659955,2,5,516526125,3,516526125,9,2,1,294907229462,54704489932,1,1,2365259919427,11,3,1,294735054087,36469659955,2,9,516526125,3,2365432094802,13,3,1,294735054087,54704489932,2,9,1915242442634,5,516526125,15,4,1,294562878712,41028367449,3,13,688701500,11,688701500,7,688701500,21,3]) ++ ([1,294735054087,54704489932,1,5,3238476915663,23,4,1,294562878712,41028367449,2,21,688701500,7,3238649091038,29,4,1,294562878712,54704489932,2,21,688701500,13,688701500,31,5,1,294390703337,43763591946,3,29,860876875,23,860876875,15,860876875,55,5,1,172175375,41028367449,1,23,1471953516685,63,6] ++ [1,0,43187755210,2,55,1033052250,31,1766344220022]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,55,63],16,63,-4679092755332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,295251580212,0,1768926850647,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,55,63]⟩] (HAppend.hAppend [⟨1,295079404837,-2133475107381,1768754675272,[(0, 172175375)],[1,3,5,7,9,11,13,15,21,23,29,31,55,63]⟩] [⟨2,295079404837,0,1768754675272,[(0, 172175375)],[2,3,7,11,15,23,31,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,294907229462,27352244966,1768410324522,[(2, 344350750),(1, 344350750)],[3,7,11,15,23,31,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,294907229462,54704489932,1768410324522,[(1, 1915070267259)],[5,7,13,15,21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,294735054087,36469659955,1767893798397,[(5, 516526125),(3, 516526125)],[7,15,23,31,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,294907229462,54704489932,1768410324522,[(1, 2365259919427)],[9,11,13,15,29,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,294735054087,36469659955,1767893798397,[(9, 516526125),(3, 2365432094802)],[11,15,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,294735054087,54704489932,1767893798397,[(9, 1915242442634),(5, 516526125)],[13,15,29,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,294562878712,41028367449,1767205096897,[(13, 688701500),(11, 688701500),(7, 688701500)],[15,31,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,294735054087,54704489932,1473675270435,[(5, 3238476915663)],[21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,294562878712,41028367449,1472986568935,[(21, 688701500),(7, 3238649091038)],[23,31,55,63]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,294562878712,54704489932,1767205096897,[(21, 688701500),(13, 688701500)],[29,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,294390703337,43763591946,1766344220022,[(29, 860876875),(23, 860876875),(15, 860876875)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,172175375,41028367449,1033052250,[(23, 1471953516685)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,43187755210,0,[(55, 1033052250),(31, 1766344220022)],[63]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,55]⟩
def initial : Sparse.Cells := [(15, 19, 4464021562444),(14, 4, 4123736921378),(13, 15, -26159010868268),(12, 3, -2520945827208),(11, 4, -1764077145362),(10, 1, 529331092897),(9, 8, -21886901048829),(8, 2, -3052343024605),(7, 3, -6830023423350),(6, 1, -2258956170598),(5, 3, -12010044212872),(4, 1, -2709145822766),(3, 2, -9302447968482),(2, 1, -4678920579957),(1, 1, -6812395687338),(0, 1, -4679092755332)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,55,[44,49]⟩,⟨2,25,[17,21]⟩]
def batchB002 : List Choice := [⟨3,17,[9,13]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00826

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00826

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00826

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00826

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00826

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00826

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00826

namespace NOTTKernel.R00826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00826
