import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,21,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010591923716,[],[[233891588673300000,0,6,7],[22798776065480000,7,5,6],[269060325335900000,4,6,7],[98879669561000000000,5,4,7],[25917235837980000000,32,8,100,997,9970,5],[11768804130000000,1,0],[11768804130000000,1,1],[11768804130000000,1,2],[11768804130000000,1,3],[11768804130000000,1,4],[11768804130000000,1,5],[11768804130000000,1,6],[11768804130000000,1,7],[11768804130000000,1,8]]⟩
def wire : List Int := (([9,7,-24881428176867,25,0,0,0,2602315507512,0,0,1,1,0,2601138627099,0,1,0,1176880413,2,1,0,2601138627099,0,1,0,1176880413,3,2,1,2599961746686,0,2,2,2353760826,1,2353760826,5,2,1,2698841416247,0,1,1,-195405578296,7,3,1,2697664535834] ++ [0,2,5,3530641239,3,-293108367444,11,3,1,2598784866273,0,1,3,3530641239,15,4,1,3459027151374,0,2,11,-3440969140404,7,-3045450462160,21,3,1,2695781113557,0,1,5,9180908070,23,4,1,2694604233144,0,2,21,4707521652,7,12241210760,31,5,1,3455966848684,0,2]) ++ ([23,-3806813077700,15,15301513450,47,5,1,611309085306,0,1,15,14238590330340,63,6,1,608248782616,0,2,47,18361816140,31,17086308396408,79,5,1,2851248707306,0,1,15,3038892220340,95,6,1,2848188404616,0,2,79,18361816140,31,3646670664408,111,6,1,3530641238,0,2,79,17086308396408] ++ ([47,3646670664408,127,7,1,470338548,0,3,111,21422118830,95,19934026462476,63,4254449108476,149,4,1,5288211239220,0,1,21,-8030804615919,151,5,1,5287034358807,0,2,149,5884402065,23,-10623234741582,159,6,1,6048396974347,0,2,151,-4568175693240,31,-13215664867245,191,7,1,3200678908279,0,2] ++ [159,19934026462476,63,-15808094992908,223,7,1,5440618530279,0,2,159,4254449108476,95,-18147010879641,255,8,1,2592900464211,0,3,223,22781744528544,191,4862227552544,127,-20739441005304,447,8,1,607778444068,0,1,191,20743203713688,511,9,1,0,0,2,447,5470005996612,255,23336104177899])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,447,511],25,511,-24881428176867,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2602315507512,0,17069438428247,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,447,511]⟩] [⟨1,2601138627099,0,17068261547834,[(0, 1176880413)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2601138627099,0,17068261547834,[(0, 1176880413)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2599961746686,0,17065907787008,[(2, 2353760826),(1, 2353760826)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2698841416247,0,17461426465252,[(1, -195405578296)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2697664535834,0,17457895824013,[(5, 3530641239),(3, -293108367444)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2598784866273,0,17062377145769,[(3, 3530641239)],[11,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3459027151374,0,20503346286173,[(11, -3440969140404),(7, -3045450462160)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2695781113557,0,20135315121431,[(5, 9180908070)],[21,23,31,63,95,127,149,151,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2694604233144,0,20130607599779,[(21, 4707521652),(7, 12241210760)],[23,31,63,95,127,151,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3455966848684,0,23937420677479,[(23, -3806813077700),(15, 15301513450)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,611309085306,0,6264755955833,[(15, 14238590330340)],[47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,608248782616,0,6851112281071,[(47, 18361816140),(31, 17086308396408)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2851248707306,0,19704393687833,[(15, 3038892220340)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,2848188404616,0,22530689635071,[(79, 18361816140),(31, 3646670664408)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3530641238,0,2618085291425,[(79, 17086308396408),(47, 3646670664408)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,470338548,0,2596663172595,[(111, 21422118830),(95, 19934026462476),(63, 4254449108476)],[127,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨17,5288211239220,0,41584944881601,[(21, -8030804615919)],[149,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,5287034358807,0,41579060479536,[(149, 5884402065),(23, -10623234741582)],[151,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6048396974347,0,46147236172776,[(151, -4568175693240),(31, -13215664867245)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,3200678908279,0,26213209710300,[(159, 19934026462476),(63, -15808094992908)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5440618530279,0,46117848706443,[(159, 4254449108476),(95, -18147010879641)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2592900464211,0,23336104177899,[(223, 22781744528544),(191, 4862227552544),(127, -20739441005304)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨23,607778444068,0,5470005996612,[(191, 20743203713688)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 5470005996612),(255, 23336104177899)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(24, 122, 138975765479431),(23, 28, -108894439092451),(22, 94, -2098883756055760),(21, 28, -1118918278583977),(20, 28, -689704143075715),(19, 14, -574576469362344),(18, 5, -176023517999265),(17, 1, -33097280582599),(16, 38, -276193794464980),(15, 10, -92310014933962),(14, 14, -349845944425323),(13, 5, -125986700394021),(12, 14, -172890714287323),(11, 5, -69988209844021),(10, 9, -256771089091674),(9, 4, -100439182852403),(8, 1, -25066475966680),(7, 5, -141181161495721),(6, 2, -49748733788778),(5, 3, -75414138039655),(4, 1, -25075656874750),(3, 2, -49755795071256),(2, 1, -24880251296454),(1, 1, -24880251296454),(0, 1, -24881428176867)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,75,[]⟩]
def batchB001 : List Choice := [⟨5,57,[]⟩]
def batchB002 : List Choice := [⟨7,43,[]⟩,⟨11,50,[]⟩]
def batchB004 : List Choice := [⟨15,34,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,10,[]⟩]
def batchB011 : List Choice := [⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB011)))
end NOTTKernel.R09261

namespace NOTTKernel.R09261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,21,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09261
