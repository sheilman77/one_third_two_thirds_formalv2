import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058609918751,[],[[333333333333300000,3,4,5,4],[33333333333330000,7,6,7],[166666666666650000000,25,7,20,173],[73262398440000000,1,0],[73262398440000000,1,1],[73262398440000000,1,2],[73262398440000000,1,3],[73262398440000000,1,4],[73262398440000000,1,5],[73262398440000000,1,6],[73262398440000000,1,7]]⟩
def wire : List Int := (([8,1,-25205620800610,25,0,0,0,3391943252083,0,0,1,1,1,3384617012239,0,1,0,7326239844,2,1,1,3384617012239,0,1,0,7326239844,3,2,1,4205790772395,0,2,2,-1642347520312,1,-1642347520312,5,2,1,3687290772395,0,1,1,-605347520312,7,3,1,4508464532551] ++ ([0,2,5,-2463521280468,3,-908021280468,11,3,1,4198464532551,0,1,3,21978719532,15,4,1,4501138292707,0,2,11,-1210695040624,7,29304959376,21,3,1,36631199219,0,1,5,10951978719528,23,4,1,857804959375,0,2,21,-3284695040624,7,14602638292704,31,5,1,850478719531,0,2] ++ [23,36631199220,15,18253297865880,47,5,1,7827145386196,0,1,15,-16630035467445,63,6,1,4176485813020,0,2,47,21903957439056,31,-19956042560934,111,6,1,3657985813020,0,1,47,25014957439056,127,7,1,7326239844,0,2,111,25554617012232,63,29184117012232,131,3,1,4198464532551,0,1,3,21978719532])) ++ ([135,4,1,4501138292707,0,2,131,-1210695040624,7,29304959376,139,4,1,4191138292707,0,2,131,29304959376,11,29304959376,143,5,1,4493812052863,0,3,139,-1513368800780,135,36631199220,15,36631199220,151,5,1,850478719531,0,2,135,18253297865880,23,36631199220,159,6,1,843152479687,0,3] ++ ([151,43957439064,143,21903957439056,31,43957439064,175,6,1,7819819146352,0,2,143,-19956042560934,47,43957439064,191,7,1,4169159573176,0,3,175,25554617012232,159,-23282049654423,63,51283678908,239,7,1,3650659573176,0,2,175,29184117012232,111,51283678908,255,8,1,0,0,3,239,29205276585408,191,33353276585408] ++ [127,58609918752])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255],25,255,-25205620800610,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3391943252083,0,16392577967706,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] [⟨1,3384617012239,0,16385251727862,[(0, 7326239844)],[1,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3384617012239,0,21375585061194,[(0, 7326239844)],[2,3,7,11,15,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,4205790772395,0,23017932581506,[(2, -1642347520312),(1, -1642347520312)],[3,7,11,15,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3687290772395,0,16990599248174,[(1, -605347520312)],[5,7,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4508464532551,0,23925953861974,[(5, -2463521280468),(3, -908021280468)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4198464532551,0,26329287195306,[(3, 21978719532)],[11,15,31,47,63,111,127,139,143,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4501138292707,0,27539982235930,[(11, -1210695040624),(7, 29304959376)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,36631199219,0,6038620528646,[(5, 10951978719528)],[21,23,31,63,127,151,159,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,857804959375,0,9323315569270,[(21, -3284695040624),(7, 14602638292704)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,850478719531,0,9286684370050,[(23, 36631199220),(15, 18253297865880)],[31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7827145386196,0,50628184370040,[(15, -16630035467445)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,4176485813020,0,29242726930984,[(47, 21903957439056),(31, -19956042560934)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3657985813020,0,25613226930984,[(47, 25014957439056)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,7326239844,0,58609918752,[(111, 25554617012232),(63, 29184117012232)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4198464532551,0,27157787195305,[(3, 21978719532)],[131,135,139,143,151,159,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4501138292707,0,28368482235929,[(131, -1210695040624),(7, 29304959376)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,4191138292707,0,30461815569261,[(131, 29304959376),(11, 29304959376)],[139,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4493812052863,0,31975184370041,[(139, -1513368800780),(135, 36631199220),(15, 36631199220)],[143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,850478719531,0,10115184370049,[(135, 18253297865880),(23, 36631199220)],[151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,843152479687,0,10071226930985,[(151, 43957439064),(143, 21903957439056),(31, 43957439064)],[159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7819819146352,0,58389393597640,[(143, -19956042560934),(47, 43957439064)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4169159573176,0,33353276585408,[(175, 25554617012232),(159, -23282049654423),(63, 51283678908)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,3650659573176,0,29205276585408,[(175, 29184117012232),(111, 51283678908)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 29205276585408),(191, 33353276585408),(127, 58609918752)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(24, 108, 621516874045842),(23, 24, -437421499372978),(22, 65, -1850219595523922),(21, 19, -894365458847131),(20, 32, -297698965777904),(19, 9, -106415211493270),(18, 14, -392315180841300),(17, 4, -107157433608680),(16, 5, -139735292010850),(15, 2, -53637326723092),(14, 19, 39154764385142),(13, 5, -97810682152795),(12, 14, -399385276694471),(11, 5, -222885469348075),(10, 9, -106415211493270),(9, 4, -58092933608700),(8, 1, -14851663361550),(7, 5, -139735292010850),(6, 2, -53637326723092),(5, 3, -83764490084638),(4, 1, -25803642081078),(3, 2, -53681284162156),(2, 1, -25198294560766),(1, 1, -25198294560766),(0, 1, -25205620800610)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,12,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,14,[]⟩,⟨23,5,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07284

namespace NOTTKernel.R07284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07284

namespace NOTTKernel.R07284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07284

namespace NOTTKernel.R07284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07284

namespace NOTTKernel.R07284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07284

namespace NOTTKernel.R07284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07284

namespace NOTTKernel.R07284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07284
