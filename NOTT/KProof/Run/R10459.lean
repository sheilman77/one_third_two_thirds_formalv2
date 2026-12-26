import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066051851588,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[6154035508784000000,32,8,500,4721,9442,3],[73390946210000000,1,0],[73390946210000000,1,1],[73390946210000000,1,2],[73390946210000000,1,3],[73390946210000000,1,4],[73390946210000000,1,5],[73390946210000000,1,6],[73390946210000000,1,7],[73390946210000000,1,8]]⟩
def wire : List Int := (([9,7,-25885014291538,25,0,0,0,3143069605979,0,0,1,1,0,3135730511358,0,1,0,7339094621,2,1,0,3135730511358,0,1,0,7339094621,3,2,1,3128391416737,0,2,2,14678189242,1,14678189242,5,2,1,3128391416737,0,1,1,14678189242,7,3,1,3885845084971] ++ [0,2,5,-2272361004702,3,-2272361004702,15,4,1,3878505990350,0,1,7,29356378484,23,4,1,3878505990350,0,1,7,29356378484,31,5,1,4827081370021,0,2,23,-4742876898355,15,-4742876898355,47,5,1,3871166895729,0,1,15,36695473105,63,6,1,4819742275400,0,2,47,-5691452278026]) ++ ([31,44034567726,127,7,1,10524215273,0,1,63,33664526420889,159,6,1,4823896249369,0,1,31,19110723912,191,7,1,4816557154748,0,2,159,51373662347,63,22295844564,255,8,1,7339094621,0,2,191,38473744481016,127,25480965216,263,4,1,3878505990350,0,1,7,29356378484,271,5] ++ ([1,3871166895729,0,2,263,36695473105,15,36695473105,279,5,1,3871166895729,0,2,263,36695473105,23,36695473105,287,6,1,4819742275400,0,3,279,-5691452278026,271,-5691452278026,31,44034567726,303,6,1,3863827801108,0,2,271,44034567726,47,44034567726,319,7,1,4812403180779,0,3,303,-6640027657697] ++ [287,51373662347,63,51373662347,383,8,1,3185120652,0,2,319,38473744481016,127,58712756968,415,7,1,4816557154748,0,2,287,22295844564,159,51373662347,447,8,1,4809218060127,0,3,415,58712756968,319,25480965216,191,58712756968,511,9,1,0,0,3,447,43282962541143,383,28666085868,255,66051851589])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511],25,511,-25885014291538,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3143069605979,0,25876161116449,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] [⟨1,3135730511358,0,25868822021828,[(0, 7339094621)],[1,3,5,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3135730511358,0,25868822021828,[(0, 7339094621)],[2,3,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,3128391416737,0,25854143832586,[(2, 14678189242),(1, 14678189242)],[3,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3128391416737,0,25854143832586,[(1, 14678189242)],[5,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3885845084971,0,28126504837288,[(5, -2272361004702),(3, -2272361004702)],[7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3878505990350,0,28097148458804,[(7, 29356378484)],[15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3878505990350,0,29053062933096,[(7, 29356378484)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4827081370021,0,33795939831451,[(23, -4742876898355),(15, -4742876898355)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3871166895729,0,28060452985699,[(15, 36695473105)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4819742275400,0,33751905263725,[(47, -5691452278026),(31, 44034567726)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,10524215273,0,87378842836,[(63, 33664526420889)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,4823896249369,0,38591169994952,[(31, 19110723912)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4816557154748,0,38539796332605,[(159, 51373662347),(63, 22295844564)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,7339094621,0,66051851589,[(191, 38473744481016),(127, 25480965216)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3878505990350,0,31943112950018,[(7, 29356378484)],[263,271,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3871166895729,0,31906417476913,[(263, 36695473105),(15, 36695473105)],[271,287,303,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,3871166895729,0,32862331951205,[(263, 36695473105),(23, 36695473105)],[279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4819742275400,0,38553784229231,[(279, -5691452278026),(271, -5691452278026),(31, 44034567726)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3863827801108,0,31862382909187,[(271, 44034567726),(47, 44034567726)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,4812403180779,0,38502410566884,[(303, -6640027657697),(287, 51373662347),(63, 51373662347)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,3185120652,0,28666085868,[(319, 38473744481016),(127, 58712756968)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,4816557154748,0,43341675298111,[(287, 22295844564),(159, 51373662347)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,4809218060127,0,43282962541143,[(415, 58712756968),(319, 25480965216),(191, 58712756968)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 43282962541143),(383, 28666085868),(255, 66051851589)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447]⟩
def initial : Sparse.Cells := [(24, 144, 1016232526014357),(23, 75, -2500271242365522),(22, 24, -798227204726682),(21, 45, 179782506283779),(20, 36, -1210670108529936),(19, 9, -252227444337558),(18, 18, -601958165052900),(17, 6, -168415836964728),(16, 6, -168415836964728),(15, 3, -84318004901679),(14, 24, 87623853208179),(13, 15, -494581041378432),(12, 6, -196978606850016),(11, 9, 4869398684427),(10, 9, -298111339103574),(9, 3, -84207918482364),(8, 6, -197093271193488),(7, 3, -84318004901679),(6, 3, -84318004901679),(5, 3, -84406074037131),(4, 1, -25862997007675),(3, 2, -51725994015350),(2, 1, -25877675196917),(1, 1, -25877675196917),(0, 1, -25885014291538)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10459

namespace NOTTKernel.R10459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10459

namespace NOTTKernel.R10459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10459

namespace NOTTKernel.R10459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10459

namespace NOTTKernel.R10459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10459

namespace NOTTKernel.R10459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10459

namespace NOTTKernel.R10459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10459
