import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033337312695,[],[[50000000000000000,7,4,5],[154102034505200000,32,7,20000,171607,9245,3],[9589796549480000000,32,8,200,1849,9245,3],[37041458550000000,1,0],[37041458550000000,1,1],[37041458550000000,1,2],[37041458550000000,1,3],[37041458550000000,1,4],[37041458550000000,1,5],[37041458550000000,1,6],[37041458550000000,1,7],[37041458550000000,1,8]]⟩
def wire : List Int := (([9,7,-42722796974096,19,0,0,0,5033337312695,0,0,1,1,0,5029633166840,0,1,0,3704145855,2,1,0,5029633166840,0,1,0,3704145855,3,2,1,5025929020985,0,2,2,7408291710,1,7408291710,5,2,1,5025929020985,0,1,1,7408291710,7,3,1,5022224875130] ++ [0,2,5,11112437565,3,11112437565,15,4,1,6261270729275,0,1,7,-4956183416580,31,5,1,14816583420,0,1,15,31232270729275,47,5,1,11257566583420,0,1,15,-24981479270725,63,6,1,5011112437565,0,2,47,37478724875130,31,-29977775124870,79,5,1,6257566583420,0,1,15,18520729275]) ++ ([95,6,1,11112437565,0,2,79,37478724875130,31,22224875130,111,6,1,11253862437565,0,2,79,-29977775124870,47,22224875130,127,7,1,5007408291710,0,3,111,43725179020985,95,-34974070979015,63,25929020985,191,7,1,1925367601606,0,1,63,21600213851713,255,8,1,1921663455751,0,2,191,29633166840] ++ [127,24685958687672,367,7,1,9332198981814,0,1,111,13451644190257,383,8,1,3085744835959,0,2,367,49971633166840,127,15373307646008,511,9,1,0,0,2,383,27771703523631,255,17294971101759]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,367,383,511],19,511,-42722796974096,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5033337312695,0,33327395873371,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩] [⟨1,5029633166840,0,33323691727516,[(0, 3704145855)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,5029633166840,0,33323691727516,[(0, 3704145855)],[2,3,7,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩] [⟨3,5025929020985,0,33316283435806,[(2, 7408291710),(1, 7408291710)],[3,7,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5025929020985,0,33316283435806,[(1, 7408291710)],[5,7,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5022224875130,0,33305170998241,[(5, 11112437565),(3, 11112437565)],[7,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6261270729275,0,38261354414821,[(7, -4956183416580)],[15,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,14816583420,0,7029083685546,[(15, 31232270729275)],[31,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,11257566583420,0,76403542995442,[(15, -24981479270725)],[47,63,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5011112437565,0,38924818120312,[(47, 37478724875130),(31, -29977775124870)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6257566583420,0,44485583685546,[(15, 18520729275)],[79,95,111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,11112437565,0,7006858810416,[(79, 37478724875130),(31, 22224875130)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,11253862437565,0,85706108810416,[(79, -29977775124870),(47, 22224875130)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5007408291710,0,41980929789431,[(111, 43725179020985),(95, -34974070979015),(63, 25929020985)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1925367601606,0,17324604268599,[(63, 21600213851713)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,1921663455751,0,17294971101759,[(191, 29633166840),(127, 24685958687672)],[255,511]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,9332198981814,0,77743336690471,[(111, 13451644190257)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,3085744835959,0,27771703523631,[(367, 49971633166840),(127, 15373307646008)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 27771703523631),(255, 17294971101759)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,367,383]⟩
def initial : Sparse.Cells := [(18, 48, 172795450290192),(17, 24, -515841313718928),(16, 6, -369986194325304),(15, 24, -392963427000240),(14, 6, -115084026356568),(13, 18, -722404456022808),(12, 6, -450696059466846),(11, 6, -79685309466846),(10, 3, -142914704358813),(9, 6, -244685309466846),(8, 3, -217914704358813),(7, 3, -49273454358813),(6, 3, -142970266546638),(5, 3, -128101716296898),(4, 1, -42711684536531),(3, 2, -85423369073062),(2, 1, -42719092828241),(1, 1, -42719092828241),(0, 1, -42722796974096)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10595

namespace NOTTKernel.R10595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10595

namespace NOTTKernel.R10595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10595

namespace NOTTKernel.R10595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10595

namespace NOTTKernel.R10595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10595

namespace NOTTKernel.R10595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10595

namespace NOTTKernel.R10595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10595
