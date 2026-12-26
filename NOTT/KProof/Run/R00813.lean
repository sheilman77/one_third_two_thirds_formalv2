import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004974091199,[],[[670636151393100000,0,1,2],[194208296634400000,0,4,5],[5861276205660000,7,5,6],[38271394957950000000,25,6,20,157],[7105844570000000,1,0],[7105844570000000,1,1],[7105844570000000,1,2],[7105844570000000,1,3],[7105844570000000,1,4],[7105844570000000,1,5],[7105844570000000,1,6]]⟩
def wire : List Int := (([7,4,-8725987653506,26,0,0,0,770401990357,0,0,1,1,1,769691405900,0,1,0,710584457,2,1,1,769691405900,0,1,0,710584457,3,2,1,768980821443,0,2,2,1421168914,1,1421168914,5,2,1,914662841535,0,1,1,6416418642661,7,3,1,913952257078] ++ ([0,2,5,2131753371,3,-434914306905,9,2,1,768980821443,0,1,1,1421168914,11,3,1,768270236986,0,2,9,2131753371,3,2131753371,13,3,1,913952257078,0,2,9,6271447207026,5,2131753371,15,4,1,913241672621,0,3,13,2842337828,11,-579885742540,7,2842337828,21,3] ++ [1,913952257078,0,1,5,2131753371,23,4,1,913241672621,0,2,21,2842337828,7,2842337828,29,4,1,913241672621,0,2,21,2842337828,13,2842337828,31,5,1,912531088164,0,3,29,3552922285,23,3552922285,15,3552922285,47,5,1,180721447507,0,1,15,5604684091914,63,6])) ++ ([1,180010863050,0,2,47,4263506742,31,4395121350684,69,3,1,734651978485,0,1,5,540032589150,71,4,1,733941394028,0,2,69,2842337828,7,720043452200,77,4,1,733941394028,0,2,69,2842337828,13,720043452200,79,5,1,733230809571,0,3,77,3552922285,71,3552922285,15,900054315250] ++ ([85,4,1,733941394028,0,2,69,2842337828,21,720043452200,87,5,1,733230809571,0,3,85,3552922285,71,3552922285,23,900054315250,93,5,1,733230809571,0,3,85,3552922285,77,3552922285,29,900054315250,95,6,1,732520225114,0,4,93,4263506742,87,4263506742,79,4263506742,31,1080065178300] ++ [111,6,1,710584457,0,2,79,6337204317028,47,1080065178300,127,7,1,0,0,3,111,4974091199,95,5127641575798,63,1260076041350])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,69,71,77,79,85,87,93,95,111,127],26,127,-8725987653506,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,770401990357,0,5083128078521,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,69,71,77,79,85,87,93,95,111,127]⟩] (HAppend.hAppend [⟨1,769691405900,0,5082417494064,[(0, 710584457)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,69,71,77,79,85,87,93,95,111,127]⟩] [⟨2,769691405900,0,5082417494064,[(0, 710584457)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend [⟨3,768980821443,0,5080996325150,[(2, 1421168914),(1, 1421168914)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,914662841535,0,5663724405518,[(1, 6416418642661)],[5,7,13,15,21,23,29,31,47,63,69,71,77,79,85,87,93,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,913952257078,0,5661592652147,[(5, 2131753371),(3, -434914306905)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,768980821443,0,5080996325150,[(1, 1421168914)],[9,11,13,15,29,31,47,63,77,79,93,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,768270236986,0,5078864571779,[(9, 2131753371),(3, 2131753371)],[11,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,913952257078,0,5661592652147,[(9, 6271447207026),(5, 2131753371)],[13,15,29,31,47,63,77,79,93,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,913241672621,0,5658750314319,[(13, 2842337828),(11, -579885742540),(7, 2842337828)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,913952257078,0,5661592652147,[(5, 2131753371)],[21,23,29,31,63,85,87,93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,913241672621,0,5658750314319,[(21, 2842337828),(7, 2842337828)],[23,31,63,87,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,913241672621,0,5658750314319,[(21, 2842337828),(13, 2842337828)],[29,31,63,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,912531088164,0,5655197392034,[(29, 3552922285),(23, 3552922285),(15, 3552922285)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,180721447507,0,1085039269499,[(15, 5604684091914)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,180010863050,0,1260076041350,[(47, 4263506742),(31, 4395121350684)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,734651978485,0,5138300342653,[(5, 540032589150)],[69,71,77,79,85,87,93,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,733941394028,0,5135458004825,[(69, 2842337828),(7, 720043452200)],[71,79,87,95,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,733941394028,0,5135458004825,[(69, 2842337828),(13, 720043452200)],[77,79,93,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,733230809571,0,5131905082540,[(77, 3552922285),(71, 3552922285),(15, 900054315250)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,733941394028,0,5135458004825,[(69, 2842337828),(21, 720043452200)],[85,87,93,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,733230809571,0,5131905082540,[(85, 3552922285),(71, 3552922285),(23, 900054315250)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,733230809571,0,5131905082540,[(85, 3552922285),(77, 3552922285),(29, 900054315250)],[93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,732520225114,0,5127641575798,[(93, 4263506742),(87, 4263506742),(79, 4263506742),(31, 1080065178300)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,710584457,0,4974091199,[(79, 6337204317028),(47, 1080065178300)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 4974091199),(95, 5127641575798),(63, 1260076041350)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,69,71,77,79,85,87,93,95,111]⟩
def initial : Sparse.Cells := [(25, 94, 79569951118046),(24, 23, 23898170840094),(23, 48, -193877862994311),(22, 8, -12777106149847),(21, 10, -42880876564226),(20, 2, -3352666720227),(19, 15, -71363867645043),(18, 3, -5085031961136),(17, 4, -20230120229907),(16, 1, -1768825837238),(15, 23, -25673305414668),(14, 8, -8436547696683),(13, 15, -83197686032181),(12, 3, -7057335025659),(11, 4, -22919624408802),(10, 1, -2306726673017),(9, 8, -53274020431995),(8, 2, -4759135366126),(7, 3, -26165172440292),(6, 1, -8723855900135),(5, 3, -20624267087097),(4, 1, -2308858426388),(3, 2, -17447711800270),(2, 1, -8725277069049),(1, 1, -8725277069049),(0, 1, -8725987653506)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,27,[]⟩,⟨3,13,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00813

namespace NOTTKernel.R00813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00813

namespace NOTTKernel.R00813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00813

namespace NOTTKernel.R00813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00813

namespace NOTTKernel.R00813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00813

namespace NOTTKernel.R00813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00813

namespace NOTTKernel.R00813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00813
