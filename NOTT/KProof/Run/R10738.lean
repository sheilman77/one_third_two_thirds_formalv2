import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053537877882,[],[[833333333333000000000,5,7,8],[5000000000000000,28,5,7,3],[20833333333335000000,32,8,200,1849,9245,3],[59486530980000000,1,0],[59486530980000000,1,1],[59486530980000000,1,2],[59486530980000000,1,3],[59486530980000000,1,4],[59486530980000000,1,5],[59486530980000000,1,6],[59486530980000000,1,7],[59486530980000000,1,8]]⟩
def wire : List Int := ([9,7,-32038334246720,16,0,0,0,4220204544549,0,0,1,1,0,4214255891451,0,1,0,5948653098,2,1,0,4214255891451,0,1,0,5948653098,3,2,1,4208307238353,0,2,2,11897306196,1,11897306196,5,2,1,4208307238353,0,1,1,11897306196,7,3,1,4202358585255] ++ ([0,2,5,17845959294,3,17845959294,15,4,1,4196409932157,0,1,7,23794612392,31,5,1,5023794612392,0,1,15,-4136923401175,63,6,1,17845959294,0,1,31,30035691918588,95,6,1,5017845959294,0,1,31,35691918588,127,7,1,11897306196,0,2,95,35041640571686,63,41640571686] ++ [159,6,1,8351179292628,0,1,31,-19964308081416,191,7,1,3345230639530,0,2,159,35041640571686,63,-23291692761652,223,7,1,8345230639530,0,2,159,41640571686,95,-23291692761652,255,8,1,3339281986432,0,3,223,40047589224784,191,47589224784,127,-26619077441888,511,9,1,0,0,1,255,30053537877888]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,511],16,511,-32038334246720,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4220204544549,0,29434356056079,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨1,4214255891451,0,29428407402981,[(0, 5948653098)],[1,3,5,7,15,31,63,95,127,159,191,223,255,511]⟩] [⟨2,4214255891451,0,29428407402981,[(0, 5948653098)],[2,3,7,15,31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4208307238353,0,29416510096785,[(2, 11897306196),(1, 11897306196)],[3,7,15,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4208307238353,0,29416510096785,[(1, 11897306196)],[5,7,15,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4202358585255,0,29398664137491,[(5, 17845959294),(3, 17845959294)],[7,15,31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4196409932157,0,29374869525099,[(7, 23794612392)],[15,31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5023794612392,0,33511792926274,[(15, -4136923401175)],[31,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,17845959294,0,3476101007686,[(31, 30035691918588)],[63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,5017845959294,0,38476101007686,[(31, 35691918588)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,11897306196,0,3434460436000,[(95, 35041640571686),(63, 41640571686)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,8351179292628,0,65142767674358,[(31, -19964308081416)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3345230639530,0,30101127102672,[(159, 35041640571686),(63, -23291692761652)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,8345230639530,0,70101127102672,[(159, 41640571686),(95, -23291692761652)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3339281986432,0,30053537877888,[(223, 40047589224784),(191, 47589224784),(127, -26619077441888)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,0,0,[(255, 30053537877888)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(15, 18, 103128392568474),(14, 18, -437835289233510),(13, 6, -346230631759872),(12, 6, -151230631759872),(11, 3, -168240237594993),(10, 6, -21230631759846),(9, 3, -108240237594981),(8, 3, -18240237594981),(7, 3, -108347313350745),(6, 3, -95936543147220),(5, 3, -96007926984396),(4, 1, -32020488287426),(3, 2, -64040976574852),(2, 1, -32032385593622),(1, 1, -32032385593622),(0, 1, -32038334246720)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10738

namespace NOTTKernel.R10738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10738

namespace NOTTKernel.R10738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10738

namespace NOTTKernel.R10738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10738

namespace NOTTKernel.R10738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10738

namespace NOTTKernel.R10738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10738

namespace NOTTKernel.R10738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10738
