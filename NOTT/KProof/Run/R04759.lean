import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,15,447],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044516927330,[],[[239516008590200000,4,6,7],[38024199570490000,7,7,8],[23996117786350000000,1,9],[1407259871147000000000,5,8,9],[44516927330000000,1,0],[44516927330000000,1,1],[44516927330000000,1,2],[44516927330000000,1,3],[44516927330000000,1,4],[44516927330000000,1,5],[44516927330000000,1,6],[44516927330000000,1,7],[44516927330000000,1,8]]⟩
def wire : List Int := ((([10,2,-25316150741277,38,0,0,0,2439677013230,0,0,1,1,0,2435225320497,0,1,0,4451692733,2,1,1,2435225320497,0,1,0,4451692733,3,2,1,2430773627764,0,2,2,8903385466,1,8903385466,5,2,1,2430773627764,0,1,1,8903385466,7,3,1,2426321935031] ++ [0,2,5,13355078199,3,13355078199,9,2,1,2430773627764,0,1,1,8903385466,11,3,1,2426321935031,0,2,9,13355078199,3,13355078199,13,3,1,2426321935031,0,2,9,13355078199,5,13355078199,15,4,1,4774221593770,0,3,13,-9391598634956,11,-9391598634956,7,-9391598634956,23,4]) ++ ([1,2596237896552,0,1,7,-679663846084,31,5,1,5118505209545,0,2,23,-12611336564965,15,-1721418078875,35,3,1,2426321935031,0,1,3,13355078199,39,4,1,2421870242298,0,2,35,17806770932,7,17806770932,43,4,1,2421870242298,0,2,35,17806770932,11,17806770932,47,5,1,4769769901037] ++ [0,3,43,-11739498293695,39,-11739498293695,15,22258463665,55,5,1,2591786203819,0,2,39,-849579807605,23,22258463665,63,6,1,5114053516812,0,3,55,-15133603877958,47,-2065701694650,31,26710156398,87,5,1,22258463664,0,1,23,12869897164440,95,6,1,2544525776657,0,2,87,-15133603877958,31,15443876597328])) ++ (([119,6,1,17806770931,0,2,87,26710156398,55,15443876597328,127,7,1,2540074083924,0,3,119,-17655871190951,95,31161849131,63,18017856030216,159,6,1,2587334511087,0,1,31,15187024190748,191,7,1,2582882818354,0,2,159,31161849131,63,17718194889206,223,7,1,13355078199,0,2,159,18017856030216] ++ [95,17718194889206,255,8,1,8903385466,0,3,223,35613541864,191,20591835463104,127,20249365587664,271,5,1,5757670115792,0,1,15,-4917242610110,287,6,1,6101953731567,0,2,271,-2065701694650,31,-5900691132132,303,6,1,5753218423059,0,2,271,26710156398,47,-5900691132132,319,7,1,6097502038834,0,3]) ++ ([303,-2409985310425,287,31161849131,63,-6884139654154,351,7,1,3527974298679,0,2,287,18017856030216,95,-6884139654154,383,8,1,3523522605946,0,3,351,35613541864,319,20591835463104,127,-7867588176176,415,7,1,3570783033109,0,2,287,17718194889206,159,-6884139654154,447,8,1,3566331340376,0,3,415,35613541864,319,20249365587664] ++ [191,-7867588176176,479,8,1,996803600221,0,3,415,20591835463104,351,20249365587664,223,-7867588176176,511,9,1,992351907488,0,4,479,40065234597,447,23165814895992,383,22780536286122,255,-8851036698198,959,9,1,2573979432888,0,1,447,8931167167392,1023,10,1,0,0,2,959,25739794328880,511,9923519074880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023],38,1023,-25316150741277,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2439677013230,0,15909630404547,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨1,2435225320497,0,15905178711814,[(0, 4451692733)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,2435225320497,0,15905178711814,[(0, 4451692733)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨3,2430773627764,0,15896275326348,[(2, 8903385466),(1, 8903385466)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2430773627764,0,15896275326348,[(1, 8903385466)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2426321935031,0,15882920248149,[(5, 13355078199),(3, 13355078199)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2430773627764,0,23170505769448,[(1, 8903385466)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2426321935031,0,23157150691249,[(9, 13355078199),(3, 13355078199)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2426321935031,0,23157150691249,[(9, 13355078199),(5, 13355078199)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4774221593770,0,32548749326205,[(13, -9391598634956),(11, -9391598634956),(7, -9391598634956)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2596237896552,0,16562584094233,[(7, -679663846084)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5118505209545,0,34270167405080,[(23, -12611336564965),(15, -1721418078875)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2426321935031,0,18278080334050,[(3, 13355078199)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2421870242298,0,18260273563118,[(35, 17806770932),(7, 17806770932)],[39,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2421870242298,0,25534504006217,[(35, 17806770932),(11, 17806770932)],[43,47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4769769901037,0,37274002299912,[(43, -11739498293695),(39, -11739498293695),(15, 22258463665)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2591786203819,0,19109853370723,[(39, -849579807605),(23, 22258463665)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5114053516812,0,39339703994562,[(55, -15133603877958),(47, -2065701694650),(31, 26710156398)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,22258463664,0,3692686929793,[(23, 12869897164440)],[87,95,119,127,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2544525776657,0,18826290807752,[(87, -15133603877958),(31, 15443876597328)],[95,127,223,255,351,383,479,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,17806770931,0,3665976773395,[(87, 26710156398),(55, 15443876597328)],[119,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2540074083924,0,21321847964346,[(119, -17655871190951),(95, 31161849131),(63, 18017856030216)],[127,255,383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2587334511087,0,19125951948762,[(31, 15187024190748)],[159,191,223,255,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2582882818354,0,21664317839786,[(159, 31161849131),(63, 17718194889206)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,13355078199,0,1108095918546,[(159, 18017856030216),(95, 17718194889206)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,8903385466,0,1072482376682,[(223, 35613541864),(191, 20591835463104),(127, 20249365587664)],[255,511,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,5757670115792,0,46165104232707,[(15, -4917242610110)],[271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,6101953731567,0,48230805927357,[(271, -2065701694650),(31, -5900691132132)],[287,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5753218423059,0,50885905513681,[(271, 26710156398),(47, -5900691132132)],[303,319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,6097502038834,0,53295890824106,[(303, -2409985310425),(287, 31161849131),(63, -6884139654154)],[319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3527974298679,0,30212949897141,[(287, 18017856030216),(95, -6884139654154)],[351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3523522605946,0,32704055361002,[(351, 35613541864),(319, 20591835463104),(127, -7867588176176)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3570783033109,0,30555419772581,[(287, 17718194889206),(159, -6884139654154)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,3566331340376,0,33089333970872,[(415, 35613541864),(319, 20249365587664),(191, -7867588176176)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,996803600221,0,9963584309477,[(415, 20591835463104),(351, 20249365587664),(223, -7867588176176)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,992351907488,0,9923519074880,[(479, 40065234597),(447, 23165814895992),(383, 22780536286122),(255, -8851036698198)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨36,2573979432888,0,25739794328880,[(447, 8931167167392)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨37,0,0,0,[(959, 25739794328880),(511, 9923519074880)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959]⟩
def initial : Sparse.Cells := [(37, 720, 3769880382073450),(36, 160, -2688914177576460),(35, 560, -3216743214903690),(34, 88, -691294834316362),(33, 160, -4117900924359180),(32, 30, -784164000607692),(31, 177, -4685709479516473),(30, 33, -880995914852027),(29, 82, -3612874547381351),(28, 26, -1070166580892532),(27, 19, -805180452027676),(26, 8, -316786254639560),(25, 135, -269159069101795),(24, 25, -115429342738275),(23, 48, -1004734528358057),(22, 11, -239903715279236),(21, 62, -1393754305216223),(20, 11, -124113084561405),(19, 14, -321776772240299),(18, 3, -39297621799569),(17, 37, -1420746804319884),(16, 8, -208446606009654),(15, 18, -647381567125780),(14, 5, -126358169069735),(13, 5, -126358169069735),(12, 2, -50578881169758),(11, 11, -406960981377464),(10, 3, -77907313292889),(9, 8, -277448313758680),(8, 2, -50578881169758),(7, 3, -75868321754637),(6, 1, -25302795663078),(5, 3, -75868321754637),(4, 1, -25302795663078),(3, 2, -50605591326156),(2, 1, -25311699048544),(1, 1, -25311699048544),(0, 1, -25316150741277)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,45,[]⟩,⟨7,34,[]⟩,⟨9,10,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,8,[]⟩,⟨15,7,[]⟩,⟨23,24,[]⟩,⟨31,6,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨87,20,[]⟩,⟨95,6,[]⟩,⟨119,3,[]⟩,⟨127,2,[]⟩,⟨159,6,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB016)))⟩
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB016)))
end NOTTKernel.R04759

namespace NOTTKernel.R04759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,15,447],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04759
