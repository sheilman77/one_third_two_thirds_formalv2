import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,27,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002982388400,[],[[407511913980400000,0,2,3],[553362568320800000,0,3,4],[3916279755380000000,1,7],[3727985500000000,1,0],[3727985500000000,1,1],[3727985500000000,1,2],[3727985500000000,1,3],[3727985500000000,1,4],[3727985500000000,1,5],[3727985500000000,1,6]]⟩
def wire : List Int := (([8,2,-6886063410074,22,0,0,0,394237565388,0,0,1,1,0,393864766838,0,1,0,372798550,2,1,1,393864766838,0,1,0,372798550,3,2,1,393491968288,0,2,2,745597100,1,745597100,5,2,1,393491968288,0,1,1,745597100,7,3,1,393119169738] ++ [0,2,5,1118395650,3,1118395650,9,2,1,393491968288,0,1,1,4075864736904,11,3,1,393119169738,0,2,9,1118395650,3,4076237535454,13,3,1,393119169738,0,2,9,1118395650,5,1118395650,15,4,1,392746371188,0,3,13,1491194200,11,1491194200,7,1491194200,19,3]) ++ ([1,393119169738,0,1,3,5534744078858,23,4,1,392746371188,0,2,19,1491194200,7,5535116877408,27,4,1,392746371188,0,2,19,4076610334004,11,1491194200,31,5,1,392373572638,0,3,27,1863992750,23,1863992750,15,1863992750,39,4,1,392746371188,0,1,7,1491194200,47,5] ++ ([1,392373572638,0,2,39,1863992750,15,1863992750,55,5,1,392373572638,0,2,39,5535489675958,23,1863992750,63,6,1,392000774088,0,3,55,2236791300,47,2236791300,31,2236791300,91,5,1,392373572638,0,1,27,1863992750,95,6,1,392000774088,0,2,91,2236791300,31,2236791300] ++ [127,7,1,391627975538,0,2,95,2609589850,63,2609589850,255,8,1,0,0,1,127,3133023804304])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,255],22,255,-6886063410074,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,394237565388,0,3143462163704,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,255]⟩] [⟨1,393864766838,0,3143089365154,[(0, 372798550)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,255]⟩]) (HAppend.hAppend [⟨2,393864766838,0,3143089365154,[(0, 372798550)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,255]⟩] (HAppend.hAppend [⟨3,393491968288,0,3142343768054,[(2, 745597100),(1, 745597100)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,393491968288,0,3142343768054,[(1, 745597100)],[5,7,13,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,393119169738,0,3141225372404,[(5, 1118395650),(3, 1118395650)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,393491968288,0,3142343768054,[(1, 4075864736904)],[9,11,13,15,27,31,47,63,91,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,393119169738,0,3141225372404,[(9, 1118395650),(3, 4076237535454)],[11,15,27,31,47,63,91,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,393119169738,0,3141225372404,[(9, 1118395650),(5, 1118395650)],[13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,392746371188,0,3139734178204,[(13, 1491194200),(11, 1491194200),(7, 1491194200)],[15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,393119169738,0,3141225372404,[(3, 5534744078858)],[19,23,27,31,55,63,91,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,392746371188,0,3139734178204,[(19, 1491194200),(7, 5535116877408)],[23,31,55,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,392746371188,0,3139734178204,[(19, 4076610334004),(11, 1491194200)],[27,31,63,91,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,392373572638,0,3137870185454,[(27, 1863992750),(23, 1863992750),(15, 1863992750)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,392746371188,0,3139734178204,[(7, 1491194200)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,392373572638,0,3137870185454,[(39, 1863992750),(15, 1863992750)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,392373572638,0,3137870185454,[(39, 5535489675958),(23, 1863992750)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,392000774088,0,3135633394154,[(55, 2236791300),(47, 2236791300),(31, 2236791300)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 27 (default : Site)) (HAppend.hAppend [⟨18,392373572638,0,3137870185454,[(27, 1863992750)],[91,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,392000774088,0,3135633394154,[(91, 2236791300),(31, 2236791300)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,391627975538,0,3133023804304,[(95, 2609589850),(63, 2609589850)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 3133023804304)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127]⟩
def initial : Sparse.Cells := [(21, 60, 18279158389500),(20, 60, -169702269868740),(19, 23, -51345097625924),(18, 5, -2959510093684),(17, 37, -118513747633816),(16, 8, -10774765988928),(15, 11, -59384709190848),(14, 3, -20647006273722),(13, 18, -48437033732140),(12, 5, -2968830057434),(11, 5, -6743548706830),(10, 2, -2700401871132),(9, 8, -38758206837376),(8, 2, -9692534097744),(7, 3, -8426122436910),(6, 1, -2809825874620),(5, 3, -20651479856322),(4, 1, -6884945014424),(3, 2, -13769890028848),(2, 1, -6885690611524),(1, 1, -6885690611524),(0, 1, -6886063410074)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,52,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,46,[]⟩,⟨7,16,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,12,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB012 : List Choice := [⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB012))⟩
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB012))
end NOTTKernel.R02971

namespace NOTTKernel.R02971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,27,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02971
