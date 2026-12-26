import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008606009832,[],[[112034155218850000,2,1,2],[60523985083300000,4,4,5],[25284375251260000,7,5,6],[23849564152870000,7,6,7],[224068310437700000,6,7],[10757512290000000,1,0],[10757512290000000,1,1],[10757512290000000,1,2],[10757512290000000,1,3],[10757512290000000,1,4],[10757512290000000,1,5],[10757512290000000,1,6],[10757512290000000,1,7]]⟩
def wire : List Int := (([8,7,-18386203999032,32,0,0,0,2249289114205,0,0,1,1,0,2248213362976,0,1,0,1075751229,2,1,0,7530258599,0,1,0,2241758855606,3,2,1,6454507370,0,2,2,2151502458,1,4483517711212,5,2,1,5917428308722,0,1,1,-7338429891492,7,3,1,3719730914257] ++ ([0,2,5,6593092183395,3,-11139829220661,15,4,1,3762716624169,0,1,7,-171942839648,23,4,1,3069353851055,0,1,7,2601508252808,31,5,1,3112339560967,0,2,23,-214928549560,15,3251885316010,47,5,1,1165938590637,0,1,15,12983890167660,63,6,1,515561527435,0,2,47,3902262379212] ++ [31,15580668201192,69,3,1,5467052750313,0,1,5,1351126675227,71,4,1,3269355355848,0,2,69,8790789577860,7,1801502233636,79,5,1,3312341065760,0,2,71,-214928549560,15,2251877792045,87,5,1,2618978292646,0,2,71,3251885316010,23,2251877792045,95,6,1,2661964002558,0,3,87,-257914259472])) ++ (([79,3902262379212,31,2702253350454,111,6,1,715563032228,0,2,79,15580668201192,47,2702253350454,127,7,1,65185969026,0,3,111,4552639442414,95,18177446234724,63,3152628908863,133,3,1,5852242339696,0,1,5,195557907078,135,4,1,3654544945231,0,2,133,8790789577860,7,260743876104,143,5,1,3697530655143] ++ [0,2,135,-214928549560,15,325929845130,151,5,1,3004167882029,0,2,135,3251885316010,23,325929845130,159,6,1,3047153591941,0,3,151,-257914259472,143,3902262379212,31,391115814156,175,6,1,1100752621611,0,2,143,15580668201192,47,391115814156,191,7,1,450375558409,0,3,175,4552639442414,159,18177446234724]) ++ ([63,456301783182,197,4,1,5401866781287,0,2,133,1801502233636,69,260743876104,199,5,1,3204169386822,0,3,197,10988486972325,135,2251877792045,71,325929845130,207,6,1,3247155096734,0,3,199,-257914259472,143,2702253350454,79,391115814156,215,6,1,2553792323620,0,3,199,3902262379212,151,2702253350454,87,391115814156] ++ [223,7,1,2596778033532,0,4,215,-300899969384,207,4552639442414,159,3152628908863,95,456301783182,239,7,1,650377063202,0,3,207,18177446234724,175,3152628908863,111,456301783182,255,8,1,0,0,4,239,5203016505616,223,20774224268256,191,3603004467272,127,521487752208])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,133,135,143,151,159,175,191,197,199,207,215,223,239,255],32,255,-18386203999032,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2249289114205,0,11492407505698,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,133,135,143,151,159,175,191,197,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2248213362976,0,13732014858846,[(0, 1075751229)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,133,135,143,151,159,175,191,197,199,207,215,223,239,255]⟩] [⟨2,7530258599,0,9250648650092,[(0, 2241758855606)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6454507370,0,9248497147634,[(2, 2151502458),(1, 4483517711212)],[3,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5917428308722,0,26981418551690,[(1, -7338429891492)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,133,135,143,151,159,175,191,197,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3719730914257,0,20388326368295,[(5, 6593092183395),(3, -11139829220661)],[7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3762716624169,0,20560269207943,[(7, -171942839648)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3069353851055,0,19039856312703,[(7, 2601508252808)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3112339560967,0,19254784862263,[(23, -214928549560),(15, 3251885316010)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1165938590637,0,7576379040283,[(15, 12983890167660)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,515561527435,0,3674116661071,[(47, 3902262379212),(31, 15580668201192)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5467052750313,0,29230656424114,[(5, 1351126675227)],[69,71,79,87,95,111,127,197,199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,3269355355848,0,20439866846254,[(69, 8790789577860),(7, 1801502233636)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3312341065760,0,20654795395814,[(71, -214928549560),(15, 2251877792045)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2618978292646,0,18441019727460,[(71, 3251885316010),(23, 2251877792045)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2661964002558,0,18698933986932,[(87, -257914259472),(79, 3902262379212),(31, 2702253350454)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,715563032228,0,5074127194622,[(79, 15580668201192),(47, 2702253350454)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,65185969026,0,521487752208,[(111, 4552639442414),(95, 18177446234724),(63, 3152628908863)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,5852242339696,0,32312173139178,[(5, 195557907078)],[133,135,143,151,159,175,191,197,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3654544945231,0,23521383561318,[(133, 8790789577860),(7, 260743876104)],[135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3697530655143,0,23736312110878,[(135, -214928549560),(15, 325929845130)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,3004167882029,0,21522536442524,[(135, 3251885316010),(23, 325929845130)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3047153591941,0,21780450701996,[(151, -257914259472),(143, 3902262379212),(31, 391115814156)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,1100752621611,0,8155643909686,[(143, 15580668201192),(47, 391115814156)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,450375558409,0,3603004467272,[(175, 4552639442414),(159, 18177446234724),(63, 456301783182)],[191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨25,5401866781287,0,34111035453193,[(133, 1801502233636),(69, 260743876104)],[197,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,3204169386822,0,23122548480868,[(197, 10988486972325),(135, 2251877792045),(71, 325929845130)],[199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3247155096734,0,23380462740340,[(199, -257914259472),(143, 2702253350454),(79, 391115814156)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,2553792323620,0,20473324298872,[(199, 3902262379212),(151, 2702253350454),(87, 391115814156)],[215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,2596778033532,0,20774224268256,[(215, -300899969384),(207, 4552639442414),(159, 3152628908863),(95, 456301783182)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,650377063202,0,5203016505616,[(207, 18177446234724),(175, 3152628908863),(111, 456301783182)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 5203016505616),(223, 20774224268256),(191, 3603004467272),(127, 521487752208)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,133,135,143,151,159,175,191,197,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(31, 210, 477808948891497),(30, 44, -145726387280322),(29, 88, -1437758315944744),(28, 24, -386504618063728),(27, 24, -472481601929864),(26, 10, -184590152454102),(25, 2, -47838185586545),(24, 39, -118180125649535),(23, 10, -82040951097334),(22, 20, -394985328862770),(21, 7, -137073180617753),(20, 7, -159260789357401),(19, 4, -87409007600826),(18, 1, -25528000232217),(17, 39, -38445880647254),(16, 10, -63551850806950),(15, 20, -358007128282002),(14, 7, -125517492936263),(13, 7, -147705101675911),(12, 4, -81631163760081),(11, 1, -24372431464068),(10, 9, -54335880856689),(9, 3, -33018186590745),(8, 6, -126508490610732),(7, 3, -63649503816357),(6, 3, -71969857093725),(5, 3, -71454028574781),(4, 1, -25723558139295),(3, 2, -30043904177559),(2, 1, -16144445143426),(1, 1, -18385128247803),(0, 1, -18386203999032)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,0,[]⟩,⟨7,3,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩]
def batchB006 : List Choice := [⟨47,72,(steps [(4,62,0,7089218512820827336480951637296633193)])⟩]
def batchB007 : List Choice := [⟨63,37,[1,2,4,5,6,7,8,9,10,11,12,13,15,16,17,18,19,20,21,22,23,24,25,27,28,29,30,31,32,33,34,35,36]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,8,[2,3,4,5,6,7]⟩,⟨127,7,[1,2,3,4,5,6]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨197,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB006 batchB007))⟩
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB006 passB007))
end NOTTKernel.R10201

namespace NOTTKernel.R10201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10201
