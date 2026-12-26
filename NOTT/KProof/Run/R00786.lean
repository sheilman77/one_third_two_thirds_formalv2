import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,53],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053885881609,[],[[252567745668400000,4,1,2],[23400401636170000,7,4,5],[1397121108041000,12,3,5],[186858063582900000000,25,6,20,157],[76979830870000000,1,0],[76979830870000000,1,1],[76979830870000000,1,2],[76979830870000000,1,3],[76979830870000000,1,4],[76979830870000000,1,5],[76979830870000000,1,6]]⟩
def wire : List Int := (([7,4,-25957212510548,26,0,0,0,3974916472111,0,0,1,1,1,4151087807871,0,1,0,-176171335760,2,1,1,1257671713494,0,1,0,2717244758617,3,2,1,1433843049254,0,2,2,-352342671520,1,5434489517234,5,2,1,7066814945290,0,1,1,-5831454274838,7,3,1,4349570186673] ++ ([0,2,5,8151734275851,3,-8747181412257,9,2,1,2746268716743,0,1,1,2809638182256,11,3,1,29023958126,0,2,9,8151734275851,3,4214457273384,13,3,1,5661995854162,0,2,9,-8747181412257,5,4214457273384,15,4,1,2944751095545,0,3,13,10868979034468,11,-11662908549676,7,5619276364512,21,3] ++ [1,4137459815919,0,1,5,8788065388113,23,4,1,1420215057302,0,2,21,10868979034468,7,11717420517484,29,4,1,2732640724791,0,2,21,5619276364512,13,11717420517484,31,5,1,15395966174,0,3,29,13586223793085,23,7024095455640,15,14646775646855,37,3,1,10796278233861,0,1,5,-11188389865713,39,4])) ++ ([1,8079033475244,0,2,37,10868979034468,7,-14917853154284,45,4,1,9391459142733,0,2,37,5619276364512,13,-14917853154284,47,5,1,6674214384116,0,3,45,13586223793085,39,7024095455640,15,-18647316442855,53,4,1,7866923104490,0,2,37,11717420517484,21,-14917853154284,55,5,1,5149678345873,0,3,53,13586223793085] ++ ([39,14646775646855,23,-18647316442855,61,5,1,6462104013362,0,3,53,7024095455640,45,14646775646855,29,-18647316442855,63,6,1,3744859254745,0,4,61,16303468551702,55,8428914546768,47,17576130776226,31,-22376779731426,117,5,1,4122063849745,0,1,53,18724296273725,119,6,1,1404819091128,0,2,117,16303468551702,55,22469155528470] ++ [125,6,1,2717244758617,0,2,117,8428914546768,61,22469155528470,127,7,1,0,0,3,125,19020713310319,119,9833733637896,63,26214014783215])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,117,119,125,127],26,127,-25957212510548,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3974916472111,0,13400461509449,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,117,119,125,127]⟩] (HAppend.hAppend [⟨1,4151087807871,0,16470048939586,[(0, -176171335760)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,117,119,125,127]⟩] [⟨2,1257671713494,0,10683216750832,[(0, 2717244758617)],[2,3,7,11,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend [⟨3,1433843049254,0,11035559422352,[(2, -352342671520),(1, 5434489517234)],[3,7,11,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7066814945290,0,30518374930010,[(1, -5831454274838)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,117,119,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4349570186673,0,22578751024913,[(5, 8151734275851),(3, -8747181412257)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2746268716743,0,14972836424819,[(1, 2809638182256)],[9,11,13,15,29,31,45,47,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,29023958126,0,6821102148968,[(9, 8151734275851),(3, 4214457273384)],[11,15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5661995854162,0,29140879362358,[(9, -8747181412257),(5, 4214457273384)],[13,15,29,31,45,47,61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2944751095545,0,18484010698644,[(13, 10868979034468),(11, -11662908549676),(7, 5619276364512)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,4137459815919,0,21730309541897,[(5, 8788065388113)],[21,23,29,31,53,55,61,63,117,119,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1420215057302,0,10861330507429,[(21, 10868979034468),(7, 11717420517484)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,2732640724791,0,17423458844874,[(21, 5619276364512),(13, 11717420517484)],[29,31,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,15395966174,0,3837235051789,[(29, 13586223793085),(23, 7024095455640),(15, 14646775646855)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,10796278233861,0,56578918980807,[(5, -11188389865713)],[37,39,45,47,53,55,61,63,117,119,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,8079033475244,0,46949664813221,[(37, 10868979034468),(7, -14917853154284)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,9391459142733,0,56136644485644,[(37, 5619276364512),(13, -14917853154284)],[45,47,61,63,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6674214384116,0,43790145559441,[(45, 13586223793085),(39, 7024095455640),(15, -18647316442855)],[47,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,7866923104490,0,44861498463323,[(37, 11717420517484),(21, -14917853154284)],[53,55,61,63,117,119,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5149678345873,0,32302889166366,[(53, 13586223793085),(39, 14646775646855),(23, -18647316442855)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,6462104013362,0,41489868838789,[(53, 7024095455640),(45, 14646775646855),(29, -18647316442855)],[61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3744859254745,0,26214014783215,[(61, 16303468551702),(55, 8428914546768),(47, 17576130776226),(31, -22376779731426)],[63,127]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨22,4122063849745,0,26137202189598,[(53, 18724296273725)],[117,119,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,1404819091128,0,9833733637896,[(117, 16303468551702),(55, 22469155528470)],[119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨24,2717244758617,0,19020713310319,[(117, 8428914546768),(61, 22469155528470)],[125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,0,0,0,[(125, 19020713310319),(119, 9833733637896),(63, 26214014783215)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,117,119,125]⟩
def initial : Sparse.Cells := [(25, 70, 347684166046496),(24, 10, -84089561433968),(23, 12, -58534180781684),(22, 2, -32081840809242),(21, 48, -1076176738090114),(20, 8, -248618793946022),(19, 10, -283750832360546),(18, 2, -69530433356692),(17, 15, -562998143460507),(16, 3, -127190965854986),(15, 4, -162636479837577),(14, 1, -43153227986859),(13, 15, -123516127876335),(12, 3, -53943963257624),(11, 4, -62754203568447),(10, 1, -23176772733033),(9, 8, -192847219426919),(8, 2, -59821307924071),(7, 3, -51034301593958),(6, 1, -23323745664052),(5, 3, -85598671422334),(4, 1, -31964838121146),(3, 2, -44291204752525),(2, 1, -23239967751931),(1, 1, -26133383846308),(0, 1, -25957212510548)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,42,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,13,[]⟩,⟨11,8,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00786

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00786

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00786

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00786

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00786

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00786

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00786

namespace NOTTKernel.R00786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,53],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00786
