import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072144831608,[],[[34132153683850000,7,4,5],[341904211347800000,4,5,6],[18090850478370000000,1,7],[1367675574251000000000,5,6,7],[90181039510000000,1,0],[90181039510000000,1,1],[90181039510000000,1,2],[90181039510000000,1,3],[90181039510000000,1,4],[90181039510000000,1,5],[90181039510000000,1,6]]⟩
def wire : List Int := (([8,2,-14804617140159,33,0,0,0,1872211775492,0,0,1,1,0,1863193671541,0,1,0,9018103951,2,1,1,1863193671541,0,1,0,9018103951,3,2,1,2951436513264,0,2,2,-2176485683446,1,-2176485683446,5,2,1,3470757407703,0,1,1,-3215127472324,7,3,1,4559000249426] ++ ([0,2,5,-3264728525169,3,-4822691208486,9,2,1,1854175567590,0,1,1,18036207902,11,3,1,2942418409313,0,2,9,-3264728525169,3,27054311853,13,3,1,3461739303752,0,2,9,-4822691208486,5,27054311853,15,4,1,4549982145475,0,3,13,-4352971366892,11,-6430254944648,7,36072415804,23,4] ++ [1,288412097278,0,1,7,17082352608592,31,5,1,279393993327,0,2,23,45090519755,15,21352940760740,35,3,1,2687685398359,0,1,3,791253344715,39,4,1,4295249134521,0,2,35,-6430254944648,7,1055004459620,43,4,1,2678667294408,0,2,35,36072415804,11,1055004459620,47,5,1,4286231030570])) ++ (([0,3,43,-8037818680810,39,45090519755,15,1318755574525,55,5,1,24660982373,0,2,39,21352940760740,23,1318755574525,63,6,1,15642878422,0,3,55,54108623706,47,25623528912888,31,1582506689430,69,3,1,3896524002867,0,1,5,-1277299785492,71,4,1,4984766844590,0,2,69,-4352971366892,7,-1703066380656] ++ [77,4,1,3887505898916,0,2,69,36072415804,13,-1703066380656,79,5,1,4975748740639,0,3,77,-5441214208615,71,45090519755,15,-2128832975820,87,5,1,714178692442,0,2,71,21352940760740,23,-2128832975820,95,6,1,705160588491,0,3,87,54108623706,79,25623528912888,31,-2554599570984,103,5,1,4721015729685]) ++ ([0,2,71,1318755574525,39,-2128832975820,111,6,1,4711997625734,0,3,103,54108623706,79,1582506689430,47,-2554599570984,119,6,1,450427577537,0,3,103,25623528912888,87,1582506689430,55,-2554599570984,127,7,1,441409473586,0,4,119,63126727657,111,29894117065036,95,1846257804335,63,-2980366166148,205,5,1,3446096425330] ++ [0,1,77,2207047367930,207,6,1,4534339267053,0,2,205,-6529457050338,79,2648456841516,223,7,1,263751114905,0,2,207,29894117065036,95,3089866315102,239,7,1,4270588152148,0,2,207,1846257804335,111,3089866315102,255,8,1,0,0,3,239,34164705217184,223,2110008919240,127,3531275788688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255],33,255,-14804617140159,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1872211775492,0,12015967641382,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1863193671541,0,12006949537431,[(0, 9018103951)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] [⟨2,1863193671541,0,12006949537431,[(0, 9018103951)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2951436513264,0,14183435220877,[(2, -2176485683446),(1, -2176485683446)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3470757407703,0,15741397904194,[(1, -3215127472324)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4559000249426,0,19006126429363,[(5, -3264728525169),(3, -4822691208486)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1854175567590,0,13791373602893,[(1, 18036207902)],[9,11,13,15,31,43,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2942418409313,0,17056102128062,[(9, -3264728525169),(3, 27054311853)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3461739303752,0,19133385705818,[(9, -4822691208486),(5, 27054311853)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4549982145475,0,23486357072710,[(13, -4352971366892),(11, -6430254944648),(7, 36072415804)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,288412097278,0,1923773820771,[(7, 17082352608592)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,279393993327,0,2133416311970,[(23, 45090519755),(15, 21352940760740)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2687685398359,0,15527704062338,[(3, 791253344715)],[35,39,43,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4295249134521,0,21957959006986,[(35, -6430254944648),(7, 1055004459620)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2678667294408,0,18136619854618,[(35, 36072415804),(11, 1055004459620)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,4286231030570,0,26174438535428,[(43, -8037818680810),(39, 45090519755),(15, 1318755574525)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,24660982373,0,605018246246,[(39, 21352940760740),(23, 1318755574525)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,15642878422,0,550909622540,[(55, 54108623706),(47, 25623528912888),(31, 1582506689430)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,3896524002867,0,22176878599623,[(5, -1277299785492)],[69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4984766844590,0,26529849966515,[(69, -4352971366892),(7, -1703066380656)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3887505898916,0,25382189938615,[(69, 36072415804),(13, -1703066380656)],[77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4975748740639,0,30823404147230,[(77, -5441214208615),(71, 45090519755),(15, -2128832975820)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,714178692442,0,5176909205775,[(71, 21352940760740),(23, -2128832975820)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,705160588491,0,5199875234342,[(87, 54108623706),(79, 25623528912888),(31, -2554599570984)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4721015729685,0,29217931429233,[(71, 1318755574525),(39, -2128832975820)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4711997625734,0,33425392853724,[(103, 54108623706),(79, 1582506689430),(47, -2554599570984)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,450427577537,0,3594402516345,[(103, 25623528912888),(87, 1582506689430),(55, -2554599570984)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,441409473586,0,3531275788688,[(119, 63126727657),(111, 29894117065036),(95, 1846257804335),(63, -2980366166148)],[127,255]⟩]) (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨28,3446096425330,0,25474668933938,[(77, 2207047367930)],[205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,4534339267053,0,32004125984276,[(205, -6529457050338),(79, 2648456841516)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,263751114905,0,2110008919240,[(207, 29894117065036),(95, 3089866315102)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,4270588152148,0,34164705217184,[(207, 1846257804335),(111, 3089866315102)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 34164705217184),(223, 2110008919240),(127, 3531275788688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(32, 247, 1740070300939684),(31, 60, -1236404358077139),(30, 51, 171469716312334),(29, 18, -402783325829585),(28, 3, -53620870769213),(27, 136, 167258667530641),(26, 24, -22681035278825),(25, 42, -996628057959868),(24, 9, -205906512424160),(23, 33, -65806653427095),(22, 7, -28207888641570),(21, 15, -369300936532098),(20, 3, -60242012873003),(19, 4, -93615203692865),(18, 1, -19288026294024),(17, 37, 44653496605570),(16, 8, -9819144687225),(15, 18, -399662394680702),(14, 5, -81056856708487),(13, 5, -106922166150295),(12, 2, -32361662749878),(11, 11, -24928927031865),(10, 3, -13617949064205),(9, 8, -182269775612845),(8, 2, -37583926233471),(7, 3, -51932352169077),(6, 1, -14777562828306),(5, 3, -64865006889981),(4, 1, -18010726508532),(3, 2, -33944169439308),(2, 1, -14795599036208),(1, 1, -14795599036208),(0, 1, -14804617140159)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,17,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04225

namespace NOTTKernel.R04225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04225

namespace NOTTKernel.R04225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04225

namespace NOTTKernel.R04225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04225

namespace NOTTKernel.R04225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04225

namespace NOTTKernel.R04225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04225

namespace NOTTKernel.R04225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04225
