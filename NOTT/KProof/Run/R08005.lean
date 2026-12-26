import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065274978728,[],[[52239946508740000,7,6,7],[477600534912600000,6,7],[81593723410000000,1,0],[81593723410000000,1,1],[81593723410000000,1,2],[81593723410000000,1,3],[81593723410000000,1,4],[81593723410000000,1,5],[81593723410000000,1,6],[81593723410000000,1,7]]⟩
def wire : List Int := (([8,3,-41659836679136,18,0,0,0,4841280327852,0,0,1,1,1,6575713323455,0,1,0,-1734432995603,2,1,1,4833120955511,0,1,0,8159372341,3,2,1,6567553951114,0,2,2,-3468865991206,1,16318744682,5,2,1,6567553951114,0,1,1,16318744682,7,3,1,6559394578773] ++ [0,2,5,24478117023,3,24478117023,15,4,1,6551235206432,0,1,7,32637489364,31,5,1,6543075834091,0,1,15,40796861705,63,6,1,6534916461750,0,1,31,48956234046,127,7,1,4338568061,0,1,63,45714045255823,129,2,1,6571374755394,0,1,1,8677136122,131,3]) ++ ([1,6563215383053,0,2,129,24478117023,3,13015704183,133,3,1,6563215383053,0,2,129,24478117023,5,13015704183,135,4,1,6555056010712,0,3,133,32637489364,131,32637489364,7,17354272244,143,5,1,6546896638371,0,2,135,40796861705,15,21692840305,159,6,1,6538737266030,0,2,143,48956234046] ++ [31,26031408366,191,7,1,6530577893689,0,2,159,57115606387,63,30369976427,255,8,1,0,0,2,191,52244623149512,127,34708544488]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,129,131,133,135,143,159,191,255],18,255,-41659836679136,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4841280327852,0,42434915883584,[],[0,1,2,3,5,7,15,31,63,127,129,131,133,135,143,159,191,255]⟩] [⟨1,6575713323455,0,45911941247131,[(0, -1734432995603)],[1,3,5,7,15,31,63,127,129,131,133,135,143,159,191,255]⟩]) (HAppend.hAppend [⟨2,4833120955511,0,42426756511243,[(0, 8159372341)],[2,3,7,15,31,63,127,131,135,143,159,191,255]⟩] [⟨3,6567553951114,0,45895622502449,[(2, -3468865991206),(1, 16318744682)],[3,7,15,31,63,127,131,135,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6567553951114,0,45895622502449,[(1, 16318744682)],[5,7,15,31,63,127,133,135,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6559394578773,0,45871144385426,[(5, 24478117023),(3, 24478117023)],[7,15,31,63,127,135,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6551235206432,0,45838506896062,[(7, 32637489364)],[15,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6543075834091,0,45797710034357,[(15, 40796861705)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,6534916461750,0,45748753800311,[(31, 48956234046)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,4338568061,0,34708544488,[(63, 45714045255823)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,6571374755394,0,52448607458037,[(1, 8677136122)],[129,131,133,135,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,6563215383053,0,52424129341014,[(129, 24478117023),(3, 13015704183)],[131,135,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6563215383053,0,52424129341014,[(129, 24478117023),(5, 13015704183)],[133,135,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,6555056010712,0,52391491851650,[(133, 32637489364),(131, 32637489364),(7, 17354272244)],[135,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6546896638371,0,52350694989945,[(135, 40796861705),(15, 21692840305)],[143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6538737266030,0,52301738755899,[(143, 48956234046),(31, 26031408366)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6530577893689,0,52244623149512,[(159, 57115606387),(63, 30369976427)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(191, 52244623149512),(127, 34708544488)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,129,131,133,135,143,159,191]⟩
def initial : Sparse.Cells := [(17, 20, 150996777947052),(16, 17, -742972237943884),(15, 14, -612427127310882),(14, 11, -481461032356647),(13, 8, -350147387432248),(12, 2, -86726049647468),(11, 3, -131833577241286),(10, 1, -43385592538617),(9, 3, 5706296715768),(8, 3, -131435839051701),(7, 3, -131582707753839),(6, 3, -131705098338954),(5, 3, -131803010807046),(4, 1, -43377950930057),(3, 2, -88498494228058),(2, 1, -41651677306795),(1, 1, -43394269674739),(0, 1, -41659836679136)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08005

namespace NOTTKernel.R08005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08005

namespace NOTTKernel.R08005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08005

namespace NOTTKernel.R08005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08005

namespace NOTTKernel.R08005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08005

namespace NOTTKernel.R08005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08005

namespace NOTTKernel.R08005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08005
