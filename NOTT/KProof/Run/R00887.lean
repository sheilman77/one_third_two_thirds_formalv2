import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071904602552,[],[[48841384797450000,7,4,5],[2292354411824000000000,5,5,7],[11586152025500000,25,6,20000,159707],[129589203396050000000,25,7,20,173],[89880753190000000,1,0],[89880753190000000,1,1],[89880753190000000,1,2],[89880753190000000,1,3],[89880753190000000,1,4],[89880753190000000,1,5],[89880753190000000,1,6],[89880753190000000,1,7]]⟩
def wire : List Int := (([8,4,-23063532015553,25,0,0,0,2895411710982,0,0,1,1,1,2886423635663,0,1,0,8988075319,2,1,1,6392730666628,0,1,0,-3497318955646,3,2,1,6383742591309,0,2,2,17976150638,1,-6994637911292,5,2,1,2877435560344,0,1,1,17976150638,7,3,1,6374754515990] ++ [0,2,5,-10491956866938,3,26964225957,9,2,1,2877435560344,0,1,1,17976150638,11,3,1,6374754515990,0,2,9,-10491956866938,3,26964225957,13,3,1,2868447485025,0,2,9,26964225957,5,26964225957,15,4,1,6365766440671,0,3,13,-13989275822584,11,35952301276,7,35952301276,23,4]) ++ ([1,267675341786,0,1,7,24428316696816,31,5,1,258687266467,0,2,23,44940376595,15,30535395871020,34,2,1,6683172247406,0,1,2,-580883161556,35,3,1,6674184172087,0,2,34,26964225957,3,-871324742334,39,4,1,6665196096768,0,2,35,35952301276,7,-1161766323112,43,4,1,6665196096768] ++ ([0,2,35,35952301276,11,-1161766323112,47,5,1,6656208021449,0,3,43,44940376595,39,44940376595,15,-1452207903890,55,5,1,558116922564,0,2,39,30535395871020,23,-1452207903890,63,6,1,549128847245,0,3,55,53928451914,47,36642475045224,31,-1742649484668,95,6,1,17976150638,0,1,31,1444266694974] ++ [127,7,1,308417731416,0,2,95,-2033091065446,63,1684977810803,171,5,1,6356778365352,0,1,43,1542088657080,175,6,1,6347790290033,0,2,171,53928451914,47,1850506388496,191,7,1,240711115829,0,2,175,42749554219428,63,2158924119912,255,8,1,0,0,2,191,1925688926632,127,2467341851328])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191,255],25,255,-23063532015553,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2895411710982,0,15886781913286,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191,255]⟩] [⟨1,2886423635663,0,15877793837967,[(0, 8988075319)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,6392730666628,0,26396714930862,[(0, -3497318955646)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (HAppend.hAppend [⟨3,6383742591309,0,26378738780224,[(2, 17976150638),(1, -6994637911292)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2877435560344,0,15859817687329,[(1, 17976150638)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6374754515990,0,26351774554267,[(5, -10491956866938),(3, 26964225957)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2877435560344,0,18451601755249,[(1, 17976150638)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6374754515990,0,32449865653152,[(9, -10491956866938),(3, 26964225957)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2868447485025,0,18424637529292,[(9, 26964225957),(5, 26964225957)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6365766440671,0,32413913351876,[(13, -13989275822584),(11, 35952301276),(7, 35952301276)],[15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,267675341786,0,1923457857451,[(7, 24428316696816)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,258687266467,0,1878517480856,[(23, 44940376595),(15, 30535395871020)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6683172247406,0,34736853896711,[(2, -580883161556)],[34,35,39,43,47,55,63,127,171,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6674184172087,0,34709889670754,[(34, 26964225957),(3, -871324742334)],[35,39,43,47,55,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6665196096768,0,34673937369478,[(35, 35952301276),(7, -1161766323112)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6665196096768,0,40772028468363,[(35, 35952301276),(11, -1161766323112)],[43,47,63,127,171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6656208021449,0,40727088091768,[(43, 44940376595),(39, 44940376595),(15, -1452207903890)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,558116922564,0,4138541498458,[(39, 30535395871020),(23, -1452207903890)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,549128847245,0,4084613046544,[(55, 53928451914),(47, 36642475045224),(31, -1742649484668)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,17976150638,0,434250785882,[(31, 1444266694974)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,308417731416,0,2467341851328,[(95, -2033091065446),(63, 1684977810803)],[127,255]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨21,6356778365352,0,44729171597974,[(43, 1542088657080)],[171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,6347790290033,0,44675243146060,[(171, 53928451914),(47, 1850506388496)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,240711115829,0,1925688926632,[(175, 42749554219428),(63, 2158924119912)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 1925688926632),(127, 2467341851328)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191]⟩
def initial : Sparse.Cells := [(24, 117, 826902552032940),(23, 66, 491043415992547),(22, 26, -755088212023604),(21, 6, -169641039063288),(20, 51, 82929232464953),(19, 11, -10392131761804),(18, 40, 48286253514543),(17, 9, -16819522277577),(16, 20, -622780871441720),(15, 6, -178893571005768),(14, 6, -178893571005768),(13, 3, -85449476063553),(12, 1, -27141734132755),(11, 11, -26279065406518),(10, 3, -16781702786259),(9, 8, -253915350718204),(8, 2, -46019207127278),(7, 3, -90066652876707),(6, 1, -23036567789596),(5, 3, -90066652876707),(4, 1, -23036567789596),(3, 2, -56592056672087),(2, 1, -26560850971199),(1, 1, -23054543940234),(0, 1, -23063532015553)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,2,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00887

namespace NOTTKernel.R00887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00887

namespace NOTTKernel.R00887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00887

namespace NOTTKernel.R00887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00887

namespace NOTTKernel.R00887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00887

namespace NOTTKernel.R00887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00887

namespace NOTTKernel.R00887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00887
