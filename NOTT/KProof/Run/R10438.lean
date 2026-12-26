import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨324000000000,3240209206686276,[1,1,1,2,1,3,3,3,6,3,9,3,12,12],[[57165409170046800000,0,3,4],[109567034242614000000,0,4,5],[658154381891400000,2,1,2],[833923725422040000000,1,7],[16401625072549200000,31],[261508357440000000,1,0],[261508357440000000,1,1],[261508357440000000,1,2],[261508357440000000,1,3],[261508357440000000,1,4],[261508357440000000,1,5],[261508357440000000,1,6],[1,34,3,1,738073128264714000000000],[1,34,5,1,1476146256529428000000000]]⟩
def wire : List Int := ([8,7,-4002805896742,14,0,0,0,257948853063,0,0,1,1,0,257868140607,0,1,0,80712456,2,1,0,217241326910,0,1,0,40707526153,3,2,1,217160614454,-2278003482299,2,2,161424912,1,81415052306,5,2,1,298414241848,-4556006964597,1,1,-81092202482,7,3,1,257706715695] ++ ([0,2,5,122122578459,3,-121638303723,15,4,1,257626003239,0,1,7,322849824,23,4,1,257626003239,0,1,7,1764687330381,31,5,1,257545290783,0,2,23,403562280,15,403562280,47,5,1,257545290783,0,1,15,3382102150015,63,6,1,257464578327,0,2,47,484274736] ++ [31,484274736,111,6,1,257464578327,0,1,47,484274736,127,7,1,257383865871,0,2,111,564987192,63,564987192,255,8,1,0,0,1,127,2059070926968]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,255],14,255,-4002805896742,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,257948853063,0,1980077248342,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,255]⟩] (HAppend.hAppend [⟨1,257868140607,0,2020623349583,[(0, 80712456)],[1,3,5,7,15,23,31,47,63,111,127,255]⟩] [⟨2,217241326910,0,1939369722189,[(0, 40707526153)],[2,3,7,15,23,31,47,63,111,127,255]⟩])) (HAppend.hAppend [⟨3,217160614454,-2278003482299,1939208297277,[(2, 161424912),(1, 81415052306)],[3,7,15,23,31,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,298414241848,-4556006964597,2182969179459,[(1, -81092202482)],[5,7,15,23,31,47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,257706715695,0,2060846601000,[(5, 122122578459),(3, -121638303723)],[7,15,23,31,47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,257626003239,0,2060523751176,[(7, 322849824)],[15,31,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,257626003239,0,2060523751176,[(7, 1764687330381)],[23,31,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,257545290783,0,2060120188896,[(23, 403562280),(15, 403562280)],[31,63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,257545290783,0,2060120188896,[(15, 3382102150015)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,257464578327,0,2059635914160,[(47, 484274736),(31, 484274736)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨11,257464578327,0,2059635914160,[(47, 484274736)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,257383865871,0,2059070926968,[(111, 564987192),(63, 564987192)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(127, 2059070926968)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127]⟩
def initial : Sparse.Cells := [(13, 12, 1960570206433),(12, 12, -22748280917183),(11, 3, -1939490669687),(10, 9, -20815570093800),(9, 3, -1940943493895),(8, 6, -18878985072529),(7, 3, -6794156502269),(6, 3, -12087249943940),(5, 3, -12088218493412),(4, 1, -8639824351365),(3, 2, -12439254042255),(2, 1, -3962098370589),(1, 1, -4002725184286),(0, 1, -4002805896742)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,58,[48]⟩]
def batchB001 : List Choice := [⟨5,80,[70]⟩,⟨7,12,[]⟩]
def batchB003 : List Choice := [⟨15,8,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10438

namespace NOTTKernel.R10438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10438
