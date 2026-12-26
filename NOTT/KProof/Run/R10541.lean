import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038097385452,[],[[50000000000000000,7,6,7],[25000000000000000000,32,8,200,1849,9245,3],[42330428280000000,1,0],[42330428280000000,1,1],[42330428280000000,1,2],[42330428280000000,1,3],[42330428280000000,1,4],[42330428280000000,1,5],[42330428280000000,1,6],[42330428280000000,1,7],[42330428280000000,1,8]]⟩
def wire : List Int := (([9,7,-44801549381513,19,0,0,0,5038097385452,0,0,1,1,0,5033864342624,0,1,0,4233042828,2,1,0,5033864342624,0,1,0,4233042828,3,2,1,5029631299796,0,2,2,8466085656,1,8466085656,5,2,1,5029631299796,0,1,1,8466085656,7,3,1,5025398256968] ++ [0,2,5,12699128484,3,12699128484,15,4,1,5021165214140,0,1,7,16932171312,31,5,1,6259682171312,0,1,15,-6192584785860,39,4,1,5021165214140,0,1,7,16932171312,47,5,1,5016932171312,0,2,39,21165214140,15,21165214140,63,6,1,6255449128484,0,2,47,-7431101743032]) ++ ([31,25398256968,95,6,1,12699128484,0,1,31,37481898256968,127,7,1,8466085656,0,2,95,29631299796,63,43728881299796,159,6,1,11255449128484,0,1,31,-29974601743032,191,7,1,11251216085656,0,2,159,29631299796,63,-34970368700204,223,7,1,5008466085656,0,2,159,43728881299796,95,-34970368700204] ++ [255,8,1,5004233042828,0,3,223,33864342624,191,49975864342624,127,-39966135657376,447,8,1,6246983042828,0,1,191,40033864342624,511,9,1,0,0,2,447,56222847385452,255,45038097385452]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,447,511],19,511,-44801549381513,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5038097385452,0,36433236927260,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,447,511]⟩] [⟨1,5033864342624,0,36429003884432,[(0, 4233042828)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,5033864342624,0,36429003884432,[(0, 4233042828)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,447,511]⟩] [⟨3,5029631299796,0,36420537798776,[(2, 8466085656),(1, 8466085656)],[3,7,15,31,39,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5029631299796,0,36420537798776,[(1, 8466085656)],[5,7,15,31,39,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5025398256968,0,36407838670292,[(5, 12699128484),(3, 12699128484)],[7,15,31,39,47,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5021165214140,0,36390906498980,[(7, 16932171312)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6259682171312,0,42583491284840,[(15, -6192584785860)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5021165214140,0,41390906498980,[(7, 16932171312)],[39,47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,5016932171312,0,41369741284840,[(39, 21165214140),(15, 21165214140)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6255449128484,0,48800843027872,[(47, -7431101743032),(31, 25398256968)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,12699128484,0,5101593027872,[(31, 37481898256968)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,8466085656,0,5071961728076,[(95, 29631299796),(63, 43728881299796)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,11255449128484,0,88800843027872,[(31, -29974601743032)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,11251216085656,0,95013961728076,[(159, 29631299796),(63, -34970368700204)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,5008466085656,0,45071961728076,[(159, 43728881299796),(95, -34970368700204)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5004233042828,0,45038097385452,[(223, 33864342624),(191, 49975864342624),(127, -39966135657376)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,6246983042828,0,56222847385452,[(191, 40033864342624)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 56222847385452),(255, 45038097385452)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(18, 42, 210639376921374),(17, 12, -542811418076460),(16, 30, -1272366295191150),(15, 6, -256913395093974),(14, 12, -1023217790187948),(13, 3, -242779216446375),(12, 12, -112555040187948),(11, 3, -40409716446375),(10, 9, -465794149339125),(9, 6, -268428322434558),(8, 3, -134277656859699),(7, 3, -152855411217279),(6, 3, -134277656859699),(5, 3, -134328453373635),(4, 1, -44788850253029),(3, 2, -89577700506058),(2, 1, -44797316338685),(1, 1, -44797316338685),(0, 1, -44801549381513)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨31,6,[]⟩,⟨39,4,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10541

namespace NOTTKernel.R10541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10541

namespace NOTTKernel.R10541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10541

namespace NOTTKernel.R10541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10541

namespace NOTTKernel.R10541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10541

namespace NOTTKernel.R10541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10541

namespace NOTTKernel.R10541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10541
