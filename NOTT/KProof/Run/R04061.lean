import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,31,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024861256200,[],[[64645692937900000,3,5,6,5],[33473212802060000,7,6,7],[311784769020700000,4,7,8],[17326745209410000000,1,9],[1158185704887000000000,5,8,9],[24861256200000000,1,0],[24861256200000000,1,1],[24861256200000000,1,2],[24861256200000000,1,3],[24861256200000000,1,4],[24861256200000000,1,5],[24861256200000000,1,6],[24861256200000000,1,7],[24861256200000000,1,8]]⟩
def wire : List Int := ((([10,2,-17212321967168,37,0,0,0,1755049651518,0,0,1,1,0,1752563525898,0,1,0,2486125620,2,1,1,1812684020331,0,1,0,-57634368813,3,2,1,1810197894711,0,2,2,4972251240,1,-115268737626,5,2,1,1750077400278,0,1,1,4972251240,7,3,1,1807711769091] ++ [0,2,5,-172903106439,3,7458376860,9,2,1,1750077400278,0,1,1,4972251240,11,3,1,1807711769091,0,2,9,-172903106439,3,7458376860,13,3,1,1747591274658,0,2,9,7458376860,5,7458376860,15,4,1,1805225643471,0,3,13,-230537475252,11,9944502480,7,9944502480,23,4]) ++ ([1,2864181659514,0,1,7,-4225879561692,31,5,1,4246860550629,0,2,23,-6913394455575,15,-12208174535790,34,2,1,1103620470900,0,1,2,1418127098862,35,3,1,1101134345280,0,2,34,7458376860,3,2127190648293,39,4,1,1098648219660,0,2,35,9944502480,7,2836254197724,43,4,1,1098648219660] ++ [0,2,35,9944502480,11,2836254197724,47,5,1,1096162094040,0,3,43,12430628100,39,12430628100,15,3545317747155,55,5,1,2155118110083,0,2,39,-5282349452115,23,3545317747155,63,6,1,3537797001198,0,3,55,-8296073346690,47,-14649809442948,31,4254381296586,95,6,1,711533369987,0,1,31,21211963083852])) ++ (([127,7,1,2469820556,0,2,95,4963444846017,63,24747290264494,151,5,1,2864189812046,0,1,23,-40762660,159,6,1,4246868703161,0,2,151,-8296073346690,31,-48915192,183,6,1,2155126262615,0,2,151,4254381296586,55,-48915192,191,7,1,3537805153730,0,3,183,-9678752237805,159,4963444846017] ++ [63,-57067724,223,7,1,711541522519,0,2,159,24747290264494,95,-57067724,255,8,1,2477973088,0,3,223,5672508395448,191,28282617445136,127,-65220256,287,6,1,4818871393595,0,1,31,-3432065057796,319,7,1,4109807844164,0,2,287,4963444846017,63,-4004075900762,351,7,1,1283544212953,0,2]) ++ ([287,24747290264494,95,-4004075900762,383,8,1,574480663522,0,3,351,5672508395448,319,28282617445136,127,-4576086743728,415,7,1,4818879546127,0,2,287,-57067724,159,-4004075900762,447,8,1,4109815996696,0,3,415,5672508395448,319,-65220256,191,-4576086743728,479,8,1,1283552365485,0,3,415,28282617445136,351,-65220256] ++ [223,-4576086743728,511,9,1,574488816054,0,4,479,6381571944879,447,31817944625778,383,-73372788,255,-5148097586694,991,9,1,709063549431,0,1,479,5170399344486,1023,10,1,0,0,2,991,7090635494310,511,5744888160540])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023],37,1023,-17212321967168,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1755049651518,0,12084532412625,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,1752563525898,0,12728503216383,[(0, 2486125620)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,1812684020331,0,12142166781438,[(0, -57634368813)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,1810197894711,0,12843771954009,[(2, 4972251240),(1, -115268737626)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1750077400278,0,13369987894521,[(1, 4972251240)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1807711769091,0,13542891000960,[(5, -172903106439),(3, 7458376860)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1750077400278,0,13369987894521,[(1, 4972251240)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1807711769091,0,13542891000960,[(9, -172903106439),(3, 7458376860)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1747591274658,0,14008986447039,[(9, 7458376860),(5, 7458376860)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1805225643471,0,14239523922291,[(13, -230537475252),(11, 9944502480),(7, 9944502480)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2864181659514,0,19858738827884,[(7, -4225879561692)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4246860550629,0,26772133283459,[(23, -6913394455575),(15, -12208174535790)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1103620470900,0,10724039682576,[(2, 1418127098862)],[34,35,39,43,47,55,63,127,183,191,255,319,383,447,511,1023]⟩] [⟨13,1101134345280,0,10716581305716,[(34, 7458376860),(3, 2127190648293)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1098648219660,0,10706636803236,[(35, 9944502480),(7, 2836254197724)],[39,47,55,63,127,183,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1098648219660,0,10706636803236,[(35, 9944502480),(11, 2836254197724)],[43,47,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1096162094040,0,10694206175136,[(43, 12430628100),(39, 12430628100),(15, 3545317747155)],[47,63,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2155118110083,0,17047942271394,[(39, -5282349452115),(23, 3545317747155)],[55,63,127,183,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3537797001198,0,25344015618084,[(55, -8296073346690),(47, -14649809442948),(31, 4254381296586)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,711533369987,0,5560170199607,[(31, 21211963083852)],[95,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2469820556,0,596725353590,[(95, 4963444846017),(63, 24747290264494)],[127,255,383,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2864189812046,0,22720515887098,[(23, -40762660)],[151,159,183,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,4246868703161,0,31016589233788,[(151, -8296073346690),(31, -48915192)],[159,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,2155126262615,0,19200655781177,[(151, 4254381296586),(55, -48915192)],[183,191,255,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,3537805153730,0,28879408018982,[(183, -9678752237805),(159, 4963444846017),(63, -57067724)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,711541522519,0,6269298969294,[(159, 24747290264494),(95, -57067724)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨26,2477973088,0,596790573846,[(223, 5672508395448),(191, 28282617445136),(127, -65220256)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4818871393595,0,36164613447694,[(31, -3432065057796)],[287,319,351,383,415,447,479,511,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,4109807844164,0,34027432232888,[(287, 4963444846017),(63, -4004075900762)],[319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1283544212953,0,11417323183200,[(287, 24747290264494),(95, -4004075900762)],[351,383,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,574480663522,0,5744814787752,[(351, 5672508395448),(319, 28282617445136),(127, -4576086743728)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,4818879546127,0,40409077550555,[(287, -57067724),(159, -4004075900762)],[415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,4109815996696,0,37562832786318,[(415, 5672508395448),(319, -65220256),(191, -4576086743728)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,1283552365485,0,12126460105419,[(415, 28282617445136),(351, -65220256),(223, -4576086743728)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,574488816054,0,5744888160540,[(479, 6381571944879),(447, 31817944625778),(383, -73372788),(255, -5148097586694)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨35,709063549431,0,7090635494310,[(479, 5170399344486)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,0,0,0,[(991, 7090635494310),(511, 5744888160540)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(36, 552, 1623468137795802),(35, 72, -234800984833998),(34, 480, -1409802950019720),(33, 72, -607069737636990),(32, 142, -4351669302917384),(31, 25, -826806368721502),(30, 124, -609393836408570),(29, 22, -219722268755266),(28, 51, -1572319387146668),(27, 11, -359490968157223),(26, 142, -88252434412280),(25, 25, -153202932849790),(24, 66, -1792331205616310),(23, 12, -227151137424129),(22, 14, -411257710208647),(21, 3, -64630699579998),(20, 51, -151180430978300),(19, 11, -88406658599095),(18, 40, -1107263276265152),(17, 9, -175283141497161),(16, 20, -289379227529800),(15, 6, -89594420733918),(14, 6, -89594420733918),(13, 3, -46180078227588),(12, 1, -15851829237119),(11, 11, -321738252521467),(10, 3, -64630577292018),(9, 8, -138702095576404),(8, 2, -34394810426896),(7, 3, -51952938606942),(6, 1, -17204863590308),(5, 3, -51952938606942),(4, 1, -17204863590308),(3, 2, -34590088663915),(2, 1, -17269956335981),(1, 1, -17209835841548),(0, 1, -17212321967168)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,12,[]⟩,⟨11,10,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨34,19,[]⟩,⟨35,13,[]⟩]
def batchB012 : List Choice := [⟨39,7,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,12,[]⟩,⟨127,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB012))
end NOTTKernel.R04061

namespace NOTTKernel.R04061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,31,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04061
