import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004307883064,[],[[651787011231200000,0,1,2],[284761229114500000,0,6,7],[634517596543000000,27,8688],[5384853830000000,1,0],[5384853830000000,1,1],[5384853830000000,1,2],[5384853830000000,1,3],[5384853830000000,1,4],[5384853830000000,1,5],[5384853830000000,1,6],[5384853830000000,1,7]]⟩
def wire : List Int := (([8,6,-8663194561559,24,0,0,0,638825479607,-3807105579258,0,1,1,0,638286994224,-3807105579258,1,0,538485383,2,1,1,638286994224,0,1,0,538485383,3,2,1,637748508841,0,2,2,1076970766,1,1076970766,5,2,1,637748508841,-3807105579258,1,1,6518947083078,7,3,1,637210023458] ++ [0,2,5,1615456149,3,1615456149,9,2,1,637748508841,-3807105579258,1,1,1076970766,11,3,1,637210023458,0,2,9,1615456149,3,1615456149,13,3,1,637210023458,-3807105579258,2,9,6519485568461,5,1615456149,15,4,1,636671538075,0,3,13,2153941532,11,2153941532,7,2153941532,21,3]) ++ ([1,637210023458,-3807105579258,1,5,1615456149,23,4,1,636671538075,0,2,21,2153941532,7,2153941532,29,4,1,636671538075,-3807105579258,2,21,2153941532,13,2153941532,31,5,1,636133052692,0,3,29,2692426915,23,2692426915,15,2692426915,47,5,1,636133052692,0,1,15,2692426915,63,6] ++ ([1,635594567309,0,2,47,3230912298,31,3230912298,85,4,1,636671538075,-3807105579258,1,21,2153941532,87,5,1,636133052692,0,2,85,2692426915,23,2692426915,93,5,1,636133052692,-3807105579258,2,85,2692426915,29,2692426915,95,6,1,635594567309,0,3,93,3230912298,87,3230912298,31,3230912298] ++ [127,7,1,635056081926,0,2,95,3769397681,63,3769397681,175,6,1,1076970766,0,1,47,6657948782701,191,7,1,538485383,0,2,175,3769397681,63,7293004864627,255,8,1,0,0,2,191,4307883064,127,5080448655408])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,175,191,255],24,255,-8663194561559,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,638825479607,-3807105579258,5095526246132,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,175,191,255]⟩] [⟨1,638286994224,-3807105579258,5094987760749,[(0, 538485383)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,638286994224,0,5094987760749,[(0, 538485383)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,637748508841,0,5093910789983,[(2, 1076970766),(1, 1076970766)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,637748508841,-3807105579258,5093910789983,[(1, 6518947083078)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,637210023458,0,5092295333834,[(5, 1615456149),(3, 1615456149)],[7,15,23,31,47,63,87,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,637748508841,-3807105579258,5093910789983,[(1, 1076970766)],[9,11,13,15,29,31,47,63,93,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,637210023458,0,5092295333834,[(9, 1615456149),(3, 1615456149)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,637210023458,-3807105579258,5092295333834,[(9, 6519485568461),(5, 1615456149)],[13,15,29,31,47,63,93,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,636671538075,0,5090141392302,[(13, 2153941532),(11, 2153941532),(7, 2153941532)],[15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,637210023458,-3807105579258,5092295333834,[(5, 1615456149)],[21,23,29,31,63,85,87,93,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,636671538075,0,5090141392302,[(21, 2153941532),(7, 2153941532)],[23,31,63,87,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,636671538075,-3807105579258,5090141392302,[(21, 2153941532),(13, 2153941532)],[29,31,63,93,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,636133052692,0,5087448965387,[(29, 2692426915),(23, 2692426915),(15, 2692426915)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,636133052692,0,5087448965387,[(15, 2692426915)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,635594567309,0,5084218053089,[(47, 3230912298),(31, 3230912298)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨16,636671538075,-3807105579258,5090141392302,[(21, 2153941532)],[85,87,93,95,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,636133052692,0,5087448965387,[(85, 2692426915),(23, 2692426915)],[87,95,127,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,636133052692,-3807105579258,5087448965387,[(85, 2692426915),(29, 2692426915)],[93,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,635594567309,0,5084218053089,[(93, 3230912298),(87, 3230912298),(31, 3230912298)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,635056081926,0,5080448655408,[(95, 3769397681),(63, 3769397681)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,1076970766,0,8077280745,[(47, 6657948782701)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,538485383,0,4307883064,[(175, 3769397681),(63, 7293004864627)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 4307883064),(127, 5080448655408)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,175,191]⟩
def initial : Sparse.Cells := [(23, 78, 45966470649492),(22, 31, 44048714179465),(21, 8, 3576262352032),(20, 47, -236996874709133),(19, 24, -109877221159704),(18, 4, -23777410991040),(17, 5, -23721976067134),(16, 1, -5947045174675),(15, 23, -127296815240436),(14, 8, -49687327909576),(13, 15, -77683798313714),(12, 3, -17841135524025),(11, 4, -21595498606292),(10, 1, -5949199116207),(9, 8, -49708867324896),(8, 2, -11898398232414),(7, 3, -25979890947783),(6, 1, -12468684684668),(5, 3, -19462020835471),(4, 1, -5950814572356),(3, 2, -17323158210820),(2, 1, -8662656076176),(1, 1, -12469761655434),(0, 1, -12470300140817)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,51,[]⟩,⟨3,32,[]⟩]
def batchB002 : List Choice := [⟨5,12,[]⟩,⟨7,6,[]⟩,⟨9,20,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,0,[]⟩,⟨29,2,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,0,[]⟩,⟨93,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R03595

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03595

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03595

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03595

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03595

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03595

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R03595

namespace NOTTKernel.R03595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03595
