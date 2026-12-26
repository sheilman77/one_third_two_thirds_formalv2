import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,151],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023399664805,[],[[98613294379900000,3,5,6,5],[45069335281010000,7,6,7],[34673993852140000000,1,8],[1042134105643000000000,5,7,8],[25999627560000000,1,0],[25999627560000000,1,1],[25999627560000000,1,2],[25999627560000000,1,3],[25999627560000000,1,4],[25999627560000000,1,5],[25999627560000000,1,6],[25999627560000000,1,7]]⟩
def wire : List Int := (([9,2,-34107182681974,33,0,0,0,3488199087260,0,0,1,1,0,3485599124504,0,1,0,2599962756,2,1,1,3577309488278,0,1,0,-89110401018,3,2,1,3574709525522,0,2,2,5199925512,1,-178220802036,5,2,1,3482999161748,0,1,1,5199925512,7,3,1,3572109562766] ++ ([0,2,5,-267331203054,3,7799888268,9,2,1,3482999161748,0,1,1,5199925512,11,3,1,3572109562766,0,2,9,-267331203054,3,7799888268,13,3,1,3480399198992,0,2,9,7799888268,5,7799888268,15,4,1,3569509600010,0,3,13,-356441604072,11,10399851024,7,10399851024,23,4] ++ [1,5731842034063,0,1,7,-8638929885188,31,5,1,5729242071307,0,2,23,12999813780,15,-10798662356485,34,2,1,2496866217950,0,1,2,2160886540656,35,3,1,2494266255194,0,2,34,7799888268,3,3241329810984,39,4,1,2491666292438,0,2,35,10399851024,7,4321773081312,43,4,1,2491666292438])) ++ (([0,2,35,10399851024,11,4321773081312,47,5,1,2489066329682,0,3,43,12999813780,39,12999813780,15,5402216351640,55,5,1,4651398763735,0,2,39,-10798662356485,23,5402216351640,63,6,1,4648798800979,0,3,55,15599776536,47,-12958394827782,31,6482659621968,95,6,1,1085643195840,0,1,31,27861593252802] ++ [127,7,1,5199925512,0,2,95,7563102892296,63,32505192128269,151,5,1,8151907388122,0,1,23,-12100326770295,159,6,1,8149307425366,0,2,151,15599776536,31,-14520392124354,183,6,1,7071464117794,0,2,151,6482659621968,55,-14520392124354,191,7,1,7068864155038,0,3,183,18199739292,159,7563102892296]) ++ ([63,-16940457478413,223,7,1,3505708549899,0,2,159,32505192128269,95,-16940457478413,255,8,1,2425265279571,0,3,223,8643546162624,191,37148791003736,127,-19360522832472,407,6,1,5726642108551,0,1,151,14551591677426,415,7,1,5724042145795,0,2,407,18199739292,159,16976856956997,439,7,1,4646198838223,0,2] ++ [407,7563102892296,183,16976856956997,447,8,1,4643598875467,0,3,439,20799702048,415,8643546162624,191,19402122236568,479,8,1,1080443270328,0,2,415,37148791003736,223,19402122236568,511,9,1,0,0,3,479,9723989432952,447,41792389879203,255,21827387516139])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511],33,511,-34107182681974,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3488199087260,0,24116637676864,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (HAppend.hAppend [⟨1,3485599124504,0,25100170657906,[(0, 2599962756)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] [⟨2,3577309488278,0,24205748077882,[(0, -89110401018)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3574709525522,0,25278391459942,[(2, 5199925512),(1, -178220802036)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3482999161748,0,26081103676192,[(1, 5199925512)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3572109562766,0,26348434879246,[(5, -267331203054),(3, 7799888268)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3482999161748,0,26081103676192,[(1, 5199925512)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3572109562766,0,26348434879246,[(9, -267331203054),(3, 7799888268)],[11,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3480399198992,0,26736456868208,[(9, 7799888268),(5, 7799888268)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3569509600010,0,27092898472280,[(13, -356441604072),(11, 10399851024),(7, 10399851024)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5731842034063,0,37904560642545,[(7, -8638929885188)],[23,31,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5729242071307,0,37891560828765,[(23, 12999813780),(15, -10798662356485)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2496866217950,0,22044861537226,[(2, 2160886540656)],[34,35,39,43,47,55,63,127,183,191,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2494266255194,0,22037061648958,[(34, 7799888268),(3, 3241329810984)],[35,39,43,47,55,63,127,183,191,255,439,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2491666292438,0,22026661797934,[(35, 10399851024),(7, 4321773081312)],[39,47,55,63,127,183,191,255,439,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2491666292438,0,22026661797934,[(35, 10399851024),(11, 4321773081312)],[43,47,63,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,2489066329682,0,22013661984154,[(43, 12999813780),(39, 12999813780),(15, 5402216351640)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4651398763735,0,34987656588472,[(39, -10798662356485),(23, 5402216351640)],[55,63,127,183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4648798800979,0,34972056811936,[(55, 15599776536),(47, -12958394827782),(31, 6482659621968)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1085643195840,0,10029967575963,[(31, 27861593252802)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5199925512,0,2466864683667,[(95, 7563102892296),(63, 32505192128269)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,8151907388122,0,61442571853406,[(23, -12100326770295)],[151,159,183,191,223,255,407,415,439,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,8149307425366,0,61631303797789,[(151, 15599776536),(31, -14520392124354)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨23,7071464117794,0,58790046538248,[(151, 6482659621968),(55, -14520392124354)],[183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,7068864155038,0,58976178519875,[(183, 18199739292),(159, 7563102892296),(63, -16940457478413)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3505708549899,0,29126111669520,[(159, 32505192128269),(95, -16940457478413)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2425265279571,0,21827387516139,[(223, 8643546162624),(191, 37148791003736),(127, -19360522832472)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 151 (default : Site)) [⟨27,5726642108551,0,46890980175980,[(151, 14551591677426)],[407,415,439,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,5724042145795,0,46872780436688,[(407, 18199739292),(159, 16976856956997)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,4646198838223,0,41813189581251,[(407, 7563102892296),(183, 16976856956997)],[439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,4643598875467,0,41792389879203,[(439, 20799702048),(415, 8643546162624),(191, 19402122236568)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1080443270328,0,9723989432952,[(415, 37148791003736),(223, 19402122236568)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 9723989432952),(447, 41792389879203),(255, 21827387516139)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479]⟩
def initial : Sparse.Cells := [(32, 282, 684732028037172),(31, 42, -310037627760486),(30, 98, -3463128745662890),(29, 15, -532429206242262),(28, 17, -697953475796842),(27, 3, -121388005833129),(26, 142, -3145652390177068),(25, 25, -728666654941356),(24, 66, -3660538411532602),(23, 12, -637452792569985),(22, 14, -814296066579547),(21, 3, -165042780865407),(20, 51, -436969519559214),(19, 11, -183098245895032),(18, 40, -1637273090610198),(17, 9, -361174461451296),(16, 20, -598804614757880),(15, 6, -183847335812784),(14, 6, -183847335812784),(13, 3, -94018843710834),(12, 1, -32035406542336),(11, 11, -489575771675854),(10, 3, -128741800554522),(9, 8, -274483671710792),(8, 2, -68183165810876),(7, 3, -102825010898958),(6, 1, -34099382793706),(5, 3, -102825010898958),(4, 1, -34099382793706),(3, 2, -68473896678734),(2, 1, -34196293082992),(1, 1, -34104582719218),(0, 1, -34107182681974)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,41,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,12,[]⟩,⟨11,10,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨34,35,[]⟩]
def batchB011 : List Choice := [⟨35,23,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB011))
end NOTTKernel.R04072

namespace NOTTKernel.R04072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,151],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04072
