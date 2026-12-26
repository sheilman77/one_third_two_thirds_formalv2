import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037192071015,[],[[164010390544400000,4,6,7],[41799480472780000,7,7,8],[20899740236390000000,32,8,200,1849,9245,3],[41324523350000000,1,0],[41324523350000000,1,1],[41324523350000000,1,2],[41324523350000000,1,3],[41324523350000000,1,4],[41324523350000000,1,5],[41324523350000000,1,6],[41324523350000000,1,7],[41324523350000000,1,8]]⟩
def wire : List Int := (([9,7,-35108408821504,22,0,0,0,4217140118291,0,0,1,1,0,4213007665956,0,1,0,4132452335,2,1,0,4213007665956,0,1,0,4132452335,3,2,1,4208875213621,0,2,2,8264904670,1,8264904670,5,2,1,4208875213621,0,1,1,8264904670,7,3,1,4204742761286] ++ [0,2,5,12397357005,3,12397357005,15,4,1,5239536396102,0,1,7,-4139174539264,31,5,1,5354803508084,0,1,15,-576335559910,47,5,1,5235403943767,0,1,15,20662261675,63,6,1,5470070620066,0,2,47,-1408000057794,31,-691602671892,95,6,1,3591167585989,0,1,31,10581815532570]) ++ ([127,7,1,3706434697971,0,2,95,-806869783874,63,12345451454665,191,7,1,1767768374430,0,1,63,25916115719452,255,8,1,4132452335,0,2,191,14109087376760,127,29618417965088,271,5,1,5235403943767,0,1,15,20662261675,287,6,1,5350671055749,0,2,271,-691602671892,31,24794714010,303,6] ++ ([1,5231271491432,0,2,271,24794714010,47,24794714010,319,7,1,5465938167731,0,3,303,-1642666734093,287,-806869783874,63,28927166345,351,7,1,3587035133654,0,2,287,12345451454665,95,28927166345,383,8,1,3702302245636,0,3,351,-922136895856,319,14109087376760,127,33059618680,447,8,1,1763635922095,0,2] ++ [319,29618417965088,191,33059618680,511,9,1,0,0,3,447,15872723298855,383,33320720210724,255,37192071015])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511],22,511,-35108408821504,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4217140118291,0,34560677545854,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] [⟨1,4213007665956,0,34556545093519,[(0, 4132452335)],[1,3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4213007665956,0,34556545093519,[(0, 4132452335)],[2,3,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4208875213621,0,34548280188849,[(2, 8264904670),(1, 8264904670)],[3,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4208875213621,0,34548280188849,[(1, 8264904670)],[5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4204742761286,0,34535882831844,[(5, 12397357005),(3, 12397357005)],[7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5239536396102,0,38675057371108,[(7, -4139174539264)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5354803508084,0,39370792495335,[(15, -576335559910)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,5235403943767,0,38654395109433,[(15, 20662261675)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5470070620066,0,40062395167227,[(47, -1408000057794),(31, -691602671892)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,3591167585989,0,28848740252229,[(31, 10581815532570)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,3706434697971,0,29655610036103,[(95, -806869783874),(63, 12345451454665)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,1767768374430,0,14146279447775,[(63, 25916115719452)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨13,4132452335,0,37192071015,[(191, 14109087376760),(127, 29618417965088)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5235403943767,0,43873269243860,[(15, 20662261675)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,5350671055749,0,44684271480069,[(271, -691602671892),(31, 24794714010)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5231271491432,0,43848474529850,[(271, 24794714010),(47, 24794714010)],[303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,5465938167731,0,45491141263943,[(303, -1642666734093),(287, -806869783874),(63, 28927166345)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,3587035133654,0,32398583314868,[(287, 12345451454665),(95, 28927166345)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3702302245636,0,33320720210724,[(351, -922136895856),(319, 14109087376760),(127, 33059618680)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,1763635922095,0,15872723298855,[(319, 29618417965088),(191, 33059618680)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 15872723298855),(383, 33320720210724),(255, 37192071015)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 75, 301059332682321),(20, 24, -286370366313315),(19, 36, -997731502516689),(18, 9, -252496611444168),(17, 18, -731894381749380),(16, 6, -235063990026438),(15, 6, -239004175648899),(14, 3, -117606379155249),(13, 15, 4112033688516),(12, 6, -87805865647599),(11, 9, -259302386610237),(10, 3, -87651926022294),(9, 6, -243302559964311),(8, 3, -117606379155249),(7, 3, -119397372620004),(6, 3, -117668365940274),(5, 3, -105250842322482),(4, 1, -35096011464499),(3, 2, -70192022928998),(2, 1, -35104276369169),(1, 1, -35104276369169),(0, 1, -35108408821504)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10649

namespace NOTTKernel.R10649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10649

namespace NOTTKernel.R10649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10649

namespace NOTTKernel.R10649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10649

namespace NOTTKernel.R10649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10649

namespace NOTTKernel.R10649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10649

namespace NOTTKernel.R10649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10649
