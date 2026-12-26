import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,159],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021855687155,[],[[94848018300300000,3,5,6,5],[45257599084980000,7,6,7],[34078377233470000000,1,8],[1120350594835000000000,5,7,8],[24284096840000000,1,0],[24284096840000000,1,1],[24284096840000000,1,2],[24284096840000000,1,3],[24284096840000000,1,4],[24284096840000000,1,5],[24284096840000000,1,6],[24284096840000000,1,7]]⟩
def wire : List Int := (([9,2,-33492436907553,31,0,0,0,3427265000817,0,0,1,1,0,3424836591133,0,1,0,2428409684,2,1,1,3513045248153,0,1,0,-85780247336,3,2,1,3510616838469,0,2,2,4856819368,1,-171560494672,5,2,1,3422408181449,0,1,1,4856819368,7,3,1,3508188428785] ++ ([0,2,5,-257340742008,3,7285229052,9,2,1,3422408181449,0,1,1,4856819368,11,3,1,3508188428785,0,2,9,-257340742008,3,7285229052,13,3,1,3419979771765,0,2,9,7285229052,5,7285229052,15,4,1,3505760019101,0,3,13,-343120989344,11,9713638736,7,9713638736,23,4] ++ [1,5750988239194,0,1,7,-8971199241636,31,5,1,5748559829510,0,2,23,12142048420,15,-11213999052045,34,2,1,2473927998447,0,1,2,2078234499412,35,3,1,2471499588763,0,2,34,7285229052,3,3117351749118,39,4,1,2469071179079,0,2,35,9713638736,7,4156468998824,43,4,1,2469071179079])) ++ (([0,2,35,9713638736,11,4156468998824,47,5,1,2466642769395,0,3,43,12142048420,39,12142048420,15,5195586248530,55,5,1,4711870989488,0,2,39,-11213999052045,23,5195586248530,63,6,1,4709442579804,0,3,55,14570458104,47,-13456798862454,31,6234703498236,95,6,1,1043974069074,0,1,31,28227514562616] ++ [127,7,1,4856819368,0,2,95,7273820747942,63,32932100323052,151,5,1,8033618548338,0,1,23,-11413151545720,159,6,1,8031190138654,0,2,151,14570458104,31,-13695781854864,183,6,1,6994501298632,0,2,151,6234703498236,55,-13695781854864,191,7,1,6992072888948,0,3,183,16998867788,159,7273820747942]) ++ ([63,-15978412164008,223,7,1,3326604378218,0,2,159,32932100323052,95,-15978412164008,255,8,1,2287487128512,0,3,223,8312937997648,191,37636686083488,127,-18261042473152,415,7,1,5743703010142,0,1,159,16012409899584,447,8,1,4704585760436,0,2,415,8312937997648,191,18299897028096,479,8,1,1039117249706,0,2] ++ [415,37636686083488,223,18299897028096,511,9,1,0,0,3,479,9352055247354,447,42341271843924,255,20587384156608])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511],31,511,-33492436907553,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3427265000817,0,23823238312338,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3424836591133,0,24769290085656,[(0, 2428409684)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] [⟨2,3513045248153,0,23909018559674,[(0, -85780247336)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3510616838469,0,24940850580328,[(2, 4856819368),(1, -171560494672)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3422408181449,0,25712913449290,[(1, 4856819368)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3508188428785,0,25970254191298,[(5, -257340742008),(3, 7285229052)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3422408181449,0,25712913449290,[(1, 4856819368)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3508188428785,0,25970254191298,[(9, -257340742008),(3, 7285229052)],[11,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3419979771765,0,26270556952625,[(9, 7285229052),(5, 7285229052)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3505760019101,0,26613677941969,[(13, -343120989344),(11, 9713638736),(7, 9713638736)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5750988239194,0,37839819042434,[(7, -8971199241636)],[23,31,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5748559829510,0,37827676994014,[(23, 12142048420),(15, -11213999052045)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2473927998447,0,21830784060262,[(2, 2078234499412)],[34,35,39,43,47,55,63,127,183,191,255,447,511]⟩] (HAppend.hAppend [⟨13,2471499588763,0,21823498831210,[(34, 7285229052),(3, 3117351749118)],[35,39,43,47,55,63,127,183,191,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2469071179079,0,21813785192474,[(35, 9713638736),(7, 4156468998824)],[39,47,55,63,127,183,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,2469071179079,0,21813785192474,[(35, 9713638736),(11, 4156468998824)],[43,47,63,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2466642769395,0,21801643144054,[(43, 12142048420),(39, 12142048420),(15, 5195586248530)],[47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4711870989488,0,35273012464612,[(39, -11213999052045),(23, 5195586248530)],[55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4709442579804,0,35258442006508,[(55, 14570458104),(47, -13456798862454),(31, 6234703498236)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1043974069074,0,9600162431398,[(31, 28227514562616)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,4856819368,0,2326341683456,[(95, 7273820747942),(63, 32932100323052)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,8033618548338,0,60598623056606,[(23, -11413151545720)],[151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,8031190138654,0,60584052598502,[(151, 14570458104),(31, -13695781854864)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6994501298632,0,58241069107884,[(151, 6234703498236),(55, -13695781854864)],[183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6992072888948,0,58224070240096,[(183, 16998867788),(159, 7273820747942),(63, -15978412164008)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3326604378218,0,27651952275450,[(159, 32932100323052),(95, -15978412164008)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2287487128512,0,20587384156608,[(223, 8312937997648),(191, 37636686083488),(127, -18261042473152)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨27,5743703010142,0,46988741330842,[(159, 16012409899584)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,4704585760436,0,42341271843924,[(415, 8312937997648),(191, 18299897028096)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1039117249706,0,9352055247354,[(415, 37636686083488),(223, 18299897028096)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 9352055247354),(447, 42341271843924),(255, 20587384156608)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(30, 261, 590581025666083),(29, 39, -282261517728367),(28, 80, -2853258964615520),(27, 14, -575613465000130),(26, 142, -2949338944389092),(25, 25, -691059083599469),(24, 66, -3601819835436798),(23, 12, -627204741067696),(22, 14, -799787203594306),(21, 3, -162115903652535),(20, 51, -416991590673481),(19, 11, -176558750723803),(18, 40, -1637728881099120),(17, 9, -360530911216093),(16, 20, -589713454324900),(15, 6, -180957226634038),(14, 6, -180957226634038),(13, 3, -92492923256251),(12, 1, -31499982655477),(11, 11, -487061410912579),(10, 3, -127876449015375),(9, 8, -269509395626104),(8, 2, -66955732898898),(7, 3, -100962851290467),(6, 1, -33485151678501),(5, 3, -100962851290467),(4, 1, -33485151678501),(3, 2, -67234929328062),(2, 1, -33578217154889),(1, 1, -33490008497869),(0, 1, -33492436907553)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨9,12,[]⟩]
def batchB005 : List Choice := [⟨11,10,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨34,27,[]⟩,⟨35,14,[]⟩,⟨39,5,[]⟩]
def batchB013 : List Choice := [⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB013))⟩
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB013))
end NOTTKernel.R04073

namespace NOTTKernel.R04073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,159],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04073
