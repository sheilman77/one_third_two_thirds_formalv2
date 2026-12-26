import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,45],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008239842870,[],[[140159477407000000,0,4,5],[60689335612600000,4,1,2],[35522169114050000,7,2,3],[2219647479199000000000,5,3,5],[13337465526160000000,1,6],[887078046994000000000,5,5,6],[11771204100000000,1,0],[11771204100000000,1,1],[11771204100000000,1,2],[11771204100000000,1,3],[11771204100000000,1,4],[11771204100000000,1,5]]⟩
def wire : List Int := (([7,2,-10232716306909,21,0,0,0,1384991111400,0,0,1,1,0,4530546819845,0,1,0,-3145555708445,2,1,1,732738798539,0,1,0,652252312861,3,2,1,3878294506984,0,2,2,-6291111416890,1,1304504625722,5,2,1,656960794501,0,1,1,7747172050688,7,3,1,4708481640] ++ [0,2,5,1956756938583,3,11620758076032,9,2,1,3642291652442,0,1,1,1776510334806,11,3,1,2990039339581,0,2,9,1956756938583,3,2664765502209,13,3,1,655783674092,0,2,9,8959523935050,5,3531361227,15,4,1,3531361231,0,3,13,2609009251444,11,11946031913400,7,4708481636,18,2]) ++ ([1,731561678129,0,1,2,2354240820,19,3,1,3877117386574,0,2,18,-9436667125335,3,3531361230,23,4,1,3531361230,0,2,19,15494344101376,7,4708481640,27,4,1,2988862219171,0,2,19,3553020669612,11,4708481640,31,5,1,2354240821,0,3,27,14932539891750,23,5885602045,15,5885602050] ++ ([45,4,1,1100097938893,0,1,13,-375662285134,47,5,1,447845626032,0,2,45,3261261564305,15,-819976549935,63,6,1,446668505622,0,2,47,7062722460,31,-2665885588806,109,5,1,653429433271,0,1,45,2233342528110,111,6,1,1177120410,0,2,109,3913513877166,47,2680011033732,127,7] ++ [1,0,0,2,111,8239842870,63,3126679539354])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,109,111,127],21,127,-10232716306909,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1384991111400,0,6453287006236,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,109,111,127]⟩] [⟨1,4530546819845,0,10175317023504,[(0, -3145555708445)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,732738798539,0,5801034693375,[(0, 652252312861)],[2,3,7,11,15,18,19,23,27,31,47,63,111,127]⟩] [⟨3,3878294506984,0,12092146110265,[(2, -6291111416890),(1, 1304504625722)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,656960794501,0,2428144972816,[(1, 7747172050688)],[5,7,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4708481640,0,471388034233,[(5, 1956756938583),(3, 11620758076032)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3642291652442,0,12035212739092,[(1, 1776510334806)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2990039339581,0,12412711465998,[(9, 1956756938583),(3, 2664765502209)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,655783674092,0,3075688804042,[(9, 8959523935050),(5, 3531361227)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3531361231,0,466679552598,[(13, 2609009251444),(11, 11946031913400),(7, 4708481636)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,731561678129,0,6524356528634,[(2, 2354240820)],[18,19,23,27,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3877117386574,0,15961023653969,[(18, -9436667125335),(3, 3531361230)],[19,23,27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,3531361230,0,466679552593,[(19, 15494344101376),(7, 4708481640)],[23,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2988862219171,0,15393333842298,[(19, 3553020669612),(11, 4708481640)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2354240821,0,460793950548,[(27, 14932539891750),(23, 5885602045),(15, 5885602050)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨15,1100097938893,0,5949512440907,[(13, -375662285134)],[45,47,63,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,447845626032,0,2688250876602,[(45, 3261261564305),(15, -819976549935)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,446668505622,0,3126679539354,[(47, 7062722460),(31, -2665885588806)],[63,127]⟩] (List.replicate 45 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,653429433271,0,3921753720036,[(45, 2233342528110)],[109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,1177120410,0,8239842870,[(109, 3913513877166),(47, 2680011033732)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 8239842870),(63, 3126679539354)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,109,111]⟩
def initial : Sparse.Cells := [(20, 42, 41395255827038),(19, 12, 13175719164945),(18, 2, -4554445862985),(17, 30, -65679727632967),(16, 10, -16896973063722),(15, 2, -9021130919205),(14, 20, 4464329982275),(13, 6, -68540686041034),(12, 6, -8834068882214),(11, 3, -46953056956673),(10, 1, -9578109753228),(9, 8, -7838552873647),(8, 2, -8269806348937),(7, 3, -32260816538117),(6, 1, -11601761680548),(5, 3, -8378169674589),(4, 1, -5631099964666),(3, 2, -27945342800570),(2, 1, -9580463994048),(1, 1, -13378272015354),(0, 1, -10232716306909)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,13,[]⟩,⟨5,62,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,3,[]⟩,⟨18,1,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R02164

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02164

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02164

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02164

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02164

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02164

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R02164

namespace NOTTKernel.R02164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,45],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02164
