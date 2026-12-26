import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051336968969,[],[[165909985303200000,4,4,5],[34583375507290000,7,5,6],[17355858964860000000,1,7],[1729168775365000000000,5,6,7],[1424225045510000,13,3,5,6],[64171211210000000,1,0],[64171211210000000,1,1],[64171211210000000,1,2],[64171211210000000,1,3],[64171211210000000,1,4],[64171211210000000,1,5],[64171211210000000,1,6]]⟩
def wire : List Int := (([8,7,-12744987800648,27,0,0,0,1780505744331,0,0,1,1,0,1774088623210,0,1,0,6417121121,2,1,0,1774088623210,0,1,0,6417121121,3,2,1,1767671502089,0,2,2,12834242242,1,12834242242,5,2,1,4477192544989,0,1,1,-5406207843558,7,3,1,4591557893169] ++ ([0,2,5,-343096044540,3,-8471659173240,11,3,1,337029335458,0,1,3,4291926499893,15,4,1,3160915726538,0,2,11,-11295545564320,7,5722568666524,21,3,1,2690893101536,0,1,5,5358898330359,23,4,1,2805258449716,0,2,21,-457461392720,7,7145197773812,31,5,1,1374616283085,0,2] ++ [23,7153210833155,15,8931497217265,39,4,1,3229775852327,0,1,7,5447128163368,47,5,1,1799133685696,0,2,39,7153210833155,15,6808910204210,55,5,1,1443476408874,0,2,39,8931497217265,23,6808910204210,63,6,1,12834242243,0,3,55,8583852999786,47,10717796660718,31,8170692245052,69,3,1,4470775423867])) ++ ([0,1,5,19251363366,71,4,1,4585140772047,0,2,69,-457461392720,7,25668484488,79,5,1,3154498605416,0,2,71,7153210833155,15,32085605610,85,4,1,2684475980414,0,2,69,7145197773812,21,25668484488,87,5,1,2798841328594,0,3,85,-571826740900,71,8931497217265,23,32085605610,95,6] ++ ([1,1368199161963,0,3,87,8583852999786,79,10717796660718,31,38502726732,103,5,1,3223358731205,0,2,71,6808910204210,39,32085605610,111,6,1,1792716564574,0,3,103,8583852999786,79,8170692245052,47,38502726732,119,6,1,1437059287752,0,3,103,10717796660718,87,8170692245052,55,38502726732,127,7,1,6417121121] ++ [0,4,119,10014495166417,111,12504096104171,95,9532474285894,63,44919847854,239,7,1,1786299443453,0,1,111,44919847847,255,8,1,0,0,2,239,14290395547624,127,51336968968])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,239,255],27,255,-12744987800648,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1780505744331,0,10214078578075,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1774088623210,0,10207661456954,[(0, 6417121121)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,239,255]⟩] [⟨2,1774088623210,0,10207661456954,[(0, 6417121121)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,1767671502089,0,10194827214712,[(2, 12834242242),(1, 12834242242)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4477192544989,0,20321596832668,[(1, -5406207843558)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4591557893169,0,22565357668841,[(5, -343096044540),(3, -8471659173240)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,337029335458,0,5902900714819,[(3, 4291926499893)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3160915726538,0,17198446279139,[(11, -11295545564320),(7, 5722568666524)],[15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2690893101536,0,14962698502309,[(5, 5358898330359)],[21,23,31,55,63,85,87,95,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2805258449716,0,15420159895029,[(21, -457461392720),(7, 7145197773812)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1374616283085,0,8266949061874,[(23, 7153210833155),(15, 8931497217265)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3229775852327,0,17611607033873,[(7, 5447128163368)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1799133685696,0,10814053477540,[(39, 7153210833155),(15, 6808910204210)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1443476408874,0,8680109816608,[(39, 8931497217265),(23, 6808910204210)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,12834242243,0,96256816822,[(55, 8583852999786),(47, 10717796660718),(31, 8170692245052)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,4470775423867,0,24741035287560,[(5, 19251363366)],[69,71,79,85,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4585140772047,0,27099161471913,[(69, -457461392720),(7, 25668484488)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3154498605416,0,20301607915580,[(71, 7153210833155),(15, 32085605610)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,2684475980414,0,17595837513748,[(69, 7145197773812),(21, 25668484488)],[85,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,2798841328594,0,18167664254648,[(85, -571826740900),(71, 8931497217265),(23, 32085605610)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1368199161963,0,9583811254862,[(87, 8583852999786),(79, 10717796660718),(31, 38502726732)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3223358731205,0,20783628796103,[(71, 6808910204210),(39, 32085605610)],[103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1792716564574,0,12555433073139,[(103, 8583852999786),(79, 8170692245052),(47, 38502726732)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1437059287752,0,10065832135385,[(103, 10717796660718),(87, 8170692245052),(55, 38502726732)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6417121121,0,51336968968,[(119, 10014495166417),(111, 12504096104171),(95, 9532474285894),(63, 44919847854)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨25,1786299443453,0,14290395547624,[(111, 44919847847)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 14290395547624),(127, 51336968968)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(26, 124, 622887039013431),(25, 24, -167588550076487),(24, 100, 442372399050142),(23, 24, -103907503497282),(22, 24, -168666626424815),(21, 7, -96598032552551),(20, 28, -134846505485644),(19, 10, -121108926224780),(18, 2, -23740541094145),(17, 9, -133789048319507),(16, 4, -79388648887650),(15, 1, -18125527159719),(14, 24, 41359487610243),(13, 7, -43201562882621),(12, 8, -72210768570583),(11, 3, -44541281298571),(10, 9, -62593755426267),(9, 4, -52690414052685),(8, 1, -12785880192726),(7, 5, -83173670792527),(6, 2, -16867619874784),(5, 3, -60882665788675),(4, 1, -18144778523085),(3, 2, -25451472874570),(2, 1, -12738570679527),(1, 1, -12738570679527),(0, 1, -12744987800648)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08455

namespace NOTTKernel.R08455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08455

namespace NOTTKernel.R08455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08455

namespace NOTTKernel.R08455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08455

namespace NOTTKernel.R08455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08455

namespace NOTTKernel.R08455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08455

namespace NOTTKernel.R08455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08455
