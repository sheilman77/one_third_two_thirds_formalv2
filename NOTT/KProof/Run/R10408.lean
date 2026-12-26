import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10408
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007029429864,[],[[309507880175300000,4,4,5],[34415828967900000,7,6,7],[346333830145700000,6,7],[8786787330000000,1,0],[8786787330000000,1,1],[8786787330000000,1,2],[8786787330000000,1,3],[8786787330000000,1,4],[8786787330000000,1,5],[8786787330000000,1,6],[8786787330000000,1,7]]⟩
def wire : List Int := (([8,7,-30607964155312,21,0,0,0,3470367731318,0,0,1,1,0,3469489052585,0,1,0,878678733,2,1,0,3469489052585,0,1,0,878678733,3,2,1,3468610373852,0,2,2,1757357466,1,1757357466,5,2,1,3468610373852,0,1,1,1757357466,7,3,1,4870549322920] ++ [0,2,5,-4205816847204,3,-4205816847204,15,4,1,5094992380955,0,1,7,-897772232140,23,4,1,1549270105667,0,1,7,13285116869012,31,5,1,1773713163702,0,2,23,-1122215290175,15,16606396086265,47,5,1,7963870767208,0,1,15,-14344391931265,63,6,1,4642591549955,0,2,47,19927675303518]) ++ ([31,-17213270317518,111,6,1,3666003762688,0,1,47,25787202027120,127,7,1,344724545435,0,2,111,23248954520771,63,30085069031640,135,4,1,4525824777485,0,1,7,1378898181740,143,5,1,4750267835520,0,2,135,-1122215290175,15,1723622727175,151,5,1,1204545560232,0,2,135,16606396086265,23,1723622727175] ++ ([159,6,1,1428988618267,0,3,151,-1346658348210,143,19927675303518,31,2068347272610,175,6,1,7619146221773,0,2,143,-17213270317518,47,2068347272610,191,7,1,4297867004520,0,3,175,23248954520771,159,-20082148703771,63,2413071818045,239,7,1,3321279217253,0,2,175,30085069031640,111,2413071818045,255,8,1,0] ++ [0,3,239,26570233738024,191,34382936036160,127,2757796363480])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255],21,255,-30607964155312,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3470367731318,0,23589315845434,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] [⟨1,3469489052585,0,23588437166701,[(0, 878678733)],[1,3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3469489052585,0,23588437166701,[(0, 878678733)],[2,3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] [⟨3,3468610373852,0,23586679809235,[(2, 1757357466),(1, 1757357466)],[3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3468610373852,0,23586679809235,[(1, 1757357466)],[5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4870549322920,0,27792496656439,[(5, -4205816847204),(3, -4205816847204)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5094992380955,0,32235991163867,[(7, -897772232140)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,1549270105667,0,14507379787427,[(7, 13285116869012)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1773713163702,0,15629595077602,[(23, -1122215290175),(15, 16606396086265)],[31,63,127,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,7963870767208,0,51793952911371,[(15, -14344391931265)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4642591549955,0,32842865395120,[(47, 19927675303518),(31, -17213270317518)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3666003762688,0,26006750884251,[(47, 25787202027120)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,344724545435,0,2757796363480,[(111, 23248954520771),(63, 30085069031640)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4525824777485,0,29560525070444,[(7, 1378898181740)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4750267835520,0,34228462635907,[(135, -1122215290175),(15, 1723622727175)],[143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1204545560232,0,12954128984179,[(135, 16606396086265),(23, 1723622727175)],[151,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1428988618267,0,14300787332389,[(151, -1346658348210),(143, 19927675303518),(31, 2068347272610)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,7619146221773,0,56655302769664,[(143, -17213270317518),(47, 2068347272610)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4297867004520,0,34382936036160,[(175, 23248954520771),(159, -20082148703771),(63, 2413071818045)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,3321279217253,0,26570233738024,[(175, 30085069031640),(111, 2413071818045)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 26570233738024),(191, 34382936036160),(127, 2757796363480)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(20, 60, 71736963902130),(19, 12, -247647261683457),(18, 36, -1219143179590752),(17, 9, -452853777114546),(16, 18, -316860145974936),(15, 6, -109884768205326),(14, 6, -205619269638102),(13, 3, -100296740353731),(12, 12, -51194653343469),(11, 3, -72798321307806),(10, 9, -318908816882736),(9, 3, -150159927389166),(8, 6, -125252293499016),(7, 3, -64578084291915),(6, 3, -107126751595371),(5, 3, -104433434898951),(4, 1, -30605328119113),(3, 2, -61210656238226),(2, 1, -30607085476579),(1, 1, -30607085476579),(0, 1, -30607964155312)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,8,[]⟩,⟨15,2,[]⟩,⟨23,13,[8,9,10]⟩,⟨31,5,[3]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,4,[1,2,3]⟩,⟨135,4,[]⟩,⟨143,2,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10408

namespace NOTTKernel.R10408
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10408

namespace NOTTKernel.R10408
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10408

namespace NOTTKernel.R10408
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10408

namespace NOTTKernel.R10408
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10408

namespace NOTTKernel.R10408
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10408

namespace NOTTKernel.R10408
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10408
