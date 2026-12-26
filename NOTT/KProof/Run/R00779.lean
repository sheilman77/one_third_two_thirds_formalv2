import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005318117266,[],[[536109926676000000,0,1,2],[294609551105700000,0,3,4],[116683054653200000,0,5,6],[26298733782550000000,25,6,20,157],[7597310380000000,1,0],[7597310380000000,1,1],[7597310380000000,1,2],[7597310380000000,1,3],[7597310380000000,1,4],[7597310380000000,1,5],[7597310380000000,1,6]]⟩
def wire : List Int := (([7,4,-7318888573147,26,0,0,0,531292792917,0,0,1,1,1,530533061879,0,1,0,759731038,2,1,1,530533061879,0,1,0,759731038,3,2,1,529773330841,0,2,2,1519462076,1,1519462076,5,2,1,529773330841,0,1,1,5362618728836,7,3,1,529013599803] ++ ([0,2,5,2279193114,3,2279193114,9,2,1,529773330841,0,1,1,1519462076,11,3,1,529013599803,0,2,9,2279193114,3,2279193114,13,3,1,529013599803,0,2,9,5363378459874,5,2279193114,15,4,1,528253868765,0,3,13,3038924152,11,3038924152,7,3038924152,21,3] ++ [1,529013599803,0,1,5,2948374704171,23,4,1,528253868765,0,2,21,3038924152,7,2949134435209,29,4,1,528253868765,0,2,21,3038924152,13,3038924152,31,5,1,527494137727,0,3,29,3798655190,23,3798655190,15,3798655190,37,3,1,529013599803,0,1,5,2279193114,39,4])) ++ ([1,528253868765,0,2,37,3038924152,7,3038924152,45,4,1,528253868765,0,2,37,3038924152,13,3038924152,47,5,1,527494137727,0,3,45,3798655190,39,3798655190,15,3798655190,53,4,1,528253868765,0,2,37,2949134435209,21,3038924152,55,5,1,527494137727,0,3,53,3798655190] ++ ([39,2949894166247,23,3798655190,61,5,1,527494137727,0,3,53,3798655190,45,3798655190,29,3798655190,63,6,1,526734406689,0,4,61,4558386228,55,4558386228,47,4558386228,31,4558386228,87,5,1,1519462076,0,1,23,3800502579977,95,6,1,759731038,0,2,87,4558386228,31,4327236986666] ++ [119,6,1,759731038,0,2,87,4558386228,55,3160406440134,127,7,1,0,0,3,119,5318117266,95,5318117266,63,3687140846823])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,87,95,119,127],26,127,-7318888573147,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,531292792917,0,3703095198621,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,530533061879,0,3702335467583,[(0, 759731038)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,87,95,119,127]⟩] [⟨2,530533061879,0,3702335467583,[(0, 759731038)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,529773330841,0,3700816005507,[(2, 1519462076),(1, 1519462076)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,529773330841,0,3700816005507,[(1, 5362618728836)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,529013599803,0,3698536812393,[(5, 2279193114),(3, 2279193114)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,529773330841,0,3700816005507,[(1, 1519462076)],[9,11,13,15,29,31,45,47,61,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,529013599803,0,3698536812393,[(9, 2279193114),(3, 2279193114)],[11,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,529013599803,0,3698536812393,[(9, 5363378459874),(5, 2279193114)],[13,15,29,31,45,47,61,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,528253868765,0,3695497888241,[(13, 3038924152),(11, 3038924152),(7, 3038924152)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,529013599803,0,3172562136742,[(5, 2948374704171)],[21,23,29,31,53,55,61,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,528253868765,0,3169523212590,[(21, 3038924152),(7, 2949134435209)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,528253868765,0,3695497888241,[(21, 3038924152),(13, 3038924152)],[29,31,61,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,527494137727,0,3691699233051,[(29, 3798655190),(23, 3798655190),(15, 3798655190)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,529013599803,0,3698536812393,[(5, 2279193114)],[37,39,45,47,53,55,61,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,528253868765,0,3695497888241,[(37, 3038924152),(7, 3038924152)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,528253868765,0,3695497888241,[(37, 3038924152),(13, 3038924152)],[45,47,61,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,527494137727,0,3691699233051,[(45, 3798655190),(39, 3798655190),(15, 3798655190)],[47,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,528253868765,0,3169523212590,[(37, 2949134435209),(21, 3038924152)],[53,55,61,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,527494137727,0,3165724557400,[(53, 3798655190),(39, 2949894166247),(23, 3798655190)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,527494137727,0,3691699233051,[(53, 3798655190),(45, 3798655190),(29, 3798655190)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,526734406689,0,3687140846823,[(61, 4558386228),(55, 4558386228),(47, 4558386228),(31, 4558386228)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,1519462076,0,9876503494,[(23, 3800502579977)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,759731038,0,5318117266,[(87, 4558386228),(31, 4327236986666)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,759731038,0,5318117266,[(87, 4558386228),(55, 3160406440134)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 5318117266),(95, 5318117266),(63, 3687140846823)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,87,95,119]⟩
def initial : Sparse.Cells := [(25, 81, 90515558289756),(24, 14, 28638348428200),(23, 19, 21397096767200),(22, 4, 8463425846588),(21, 48, -136678145422926),(20, 8, -6732860193365),(19, 10, -11447375364640),(18, 2, 1991807030100),(17, 15, -66723594979575),(16, 3, -5850575988021),(15, 4, -18522966517548),(14, 1, -1953230920159),(13, 15, -51993117424290),(12, 3, -2904480476964),(11, 4, -6738584473320),(10, 1, 992864590898),(9, 8, -42407032301856),(8, 2, -3906461840318),(7, 3, -21942990560757),(6, 1, -7316609380033),(5, 3, -16581891293997),(4, 1, -1955510113273),(3, 2, -14633218760066),(2, 1, -7318128842109),(1, 1, -7318128842109),(0, 1, -7318888573147)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,65,[]⟩]
def batchB002 : List Choice := [⟨3,28,[]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,2,[]⟩,⟨45,0,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00779

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00779

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00779

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00779

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00779

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00779

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00779

namespace NOTTKernel.R00779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00779
