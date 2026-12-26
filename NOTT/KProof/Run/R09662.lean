import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034254114120,[],[[50000000000000000,7,6,7],[1319410380400000000000,5,7,8],[36805896196000000000,32,8,100,953,9530,5],[38060126800000000,1,0],[38060126800000000,1,1],[38060126800000000,1,2],[38060126800000000,1,3],[38060126800000000,1,4],[38060126800000000,1,5],[38060126800000000,1,6],[38060126800000000,1,7],[38060126800000000,1,8]]⟩
def wire : List Int := (([9,7,-33628125250626,18,0,0,0,3714843733720,0,0,1,1,0,3711037721040,0,1,0,3806012680,2,1,0,3711037721040,0,1,0,3806012680,3,2,1,3707231708360,0,2,2,7612025360,1,7612025360,5,2,1,3707231708360,0,1,1,7612025360,7,3,1,3703425695680] ++ [0,2,5,11418038040,3,11418038040,11,3,1,3703425695680,0,1,3,11418038040,15,4,1,3699619683000,0,2,11,15224050720,7,15224050720,21,3,1,3703425695680,0,1,5,11418038040,23,4,1,3699619683000,0,2,21,15224050720,7,15224050720,31,5,1,3695813670320,0,2]) ++ ([23,19030063400,15,19030063400,47,5,1,6257974050720,0,1,15,-12791771838600,63,6,1,6254168038040,0,2,47,22836076080,31,-15350126206320,127,7,1,7612025360,0,1,63,43725892088760,175,6,1,8615347277240,0,1,47,-14144239359120,191,7,1,8611541264560,0,2,175,26642088760,63,-16501612585640] ++ [255,8,1,2364985251880,0,2,191,49972448101440,127,-18858985812160,511,9,1,0,0,1,255,21284867266920]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,511],18,511,-33628125250626,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3714843733720,0,30858737527400,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,511]⟩] [⟨1,3711037721040,0,30854931514720,[(0, 3806012680)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,511]⟩]) (HAppend.hAppend [⟨2,3711037721040,0,30854931514720,[(0, 3806012680)],[2,3,7,11,15,23,31,47,63,127,175,191,255,511]⟩] [⟨3,3707231708360,0,30847319489360,[(2, 7612025360),(1, 7612025360)],[3,7,11,15,23,31,47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3707231708360,0,30847319489360,[(1, 7612025360)],[5,7,15,21,23,31,47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3703425695680,0,30835901451320,[(5, 11418038040),(3, 11418038040)],[7,15,23,31,47,63,127,175,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3703425695680,0,30835901451320,[(3, 11418038040)],[11,15,31,47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3699619683000,0,30820677400600,[(11, 15224050720),(7, 15224050720)],[15,31,47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3703425695680,0,30835901451320,[(5, 11418038040)],[21,23,31,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3699619683000,0,30820677400600,[(21, 15224050720),(7, 15224050720)],[23,31,63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3695813670320,0,30801647337200,[(23, 19030063400),(15, 19030063400)],[31,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6257974050720,0,46174609619600,[(15, -12791771838600)],[47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6254168038040,0,46151773543520,[(47, 22836076080),(31, -15350126206320)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,7612025360,0,2425881454760,[(63, 43725892088760)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,8615347277240,0,71283957457120,[(47, -14144239359120)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,8611541264560,0,71257315368360,[(175, 26642088760),(63, -16501612585640)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,2364985251880,0,21284867266920,[(191, 49972448101440),(127, -18858985812160)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 21284867266920)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255]⟩
def initial : Sparse.Cells := [(17, 33, 122323162580342),(16, 33, -580077457228018),(15, 19, -1205605203195334),(14, 5, -302630381607730),(13, 14, -59922966589804),(12, 14, -672085455832444),(11, 5, -231909184812130),(10, 9, -302139315543834),(9, 4, -134360260495304),(8, 1, -33605289174546),(7, 5, -167950325619130),(6, 2, -67210578349092),(5, 3, -100815867523638),(4, 1, -33616707212586),(3, 2, -67233414425172),(2, 1, -33624319237946),(1, 1, -33624319237946),(0, 1, -33628125250626)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09662

namespace NOTTKernel.R09662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09662

namespace NOTTKernel.R09662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09662

namespace NOTTKernel.R09662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09662

namespace NOTTKernel.R09662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09662

namespace NOTTKernel.R09662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09662

namespace NOTTKernel.R09662
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09662
