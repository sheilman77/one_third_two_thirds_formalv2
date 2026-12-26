import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035397048088,[],[[91913861472500000,4,4,5],[38118198196680000,7,5,6],[23807849916760000000,1,7],[1435459459003000000000,5,6,7],[1457221745939000,13,3,5,6],[44246310110000000,1,0],[44246310110000000,1,1],[44246310110000000,1,2],[44246310110000000,1,3],[44246310110000000,1,4],[44246310110000000,1,5],[44246310110000000,1,6]]⟩
def wire : List Int := (([8,2,-18834274112959,33,0,0,0,2411757408751,0,0,1,1,0,2407332777740,0,1,0,4424631011,2,1,1,2474246068892,0,1,0,-62488660141,3,2,1,2469821437881,0,2,2,8849262022,1,-124977320282,5,2,1,4785795421911,0,1,1,-4756925288342,7,3,1,4915197373204] ++ ([0,2,5,-388205853879,3,-7336127805969,9,2,1,945686400790,0,1,1,2923292753900,11,3,1,1008175060931,0,2,9,-187465980423,3,4384939130850,13,3,1,3324149044961,0,2,9,-7135387932513,5,4384939130850,15,4,1,3453550996254,0,3,13,-517607805172,11,-9781503741292,7,5846585507800,18,2] ++ [1,1483769532005,0,1,2,1980953073774,19,3,1,1479344900994,0,2,18,13273893033,3,2971429610661,23,4,1,3924720836317,0,2,19,-9781503741292,7,3961906147548,27,4,1,17698524044,0,2,19,5846585507800,11,3961906147548,31,5,1,2463074459367,0,3,27,-12226879676615,23,7308231884750,15,4952382684435])) ++ (([39,4,1,2460972175859,0,1,7,9816900789380,47,5,1,999325798909,0,2,39,7308231884750,15,12271125986725,55,5,1,1470495638972,0,2,39,4952382684435,23,12271125986725,63,6,1,8849262022,0,3,55,8769878261700,47,5942859221322,31,14725351184070,69,3,1,5722271692562,0,1,5,-2809428811953] ++ [71,4,1,5851673643855,0,2,69,-517607805172,7,-3745905082604,77,4,1,4260625315612,0,2,69,5846585507800,13,-3745905082604,79,5,1,4390027266905,0,3,77,-647009756465,71,7308231884750,15,-4682381353255,87,5,1,4861197106968,0,2,71,4952382684435,23,-4682381353255,95,6,1,3399550730018,0,3]) ++ ([87,8769878261700,79,5942859221322,31,-5618857623906,103,5,1,3397448446510,0,2,71,12271125986725,39,-4682381353255,111,6,1,1935802069560,0,3,103,8769878261700,79,14725351184070,47,-5618857623906,119,6,1,2406971909623,0,3,103,5942859221322,87,14725351184070,55,-5618857623906,127,7,1,945325532673,0,4,119,10231524638650] ++ [111,6933335758209,95,17179576381415,63,-6555333894557,215,6,1,3915871574295,0,1,87,5671953196038,223,7,1,2454225197345,0,2,215,10231524638650,95,6617278728711,247,7,1,1461646376950,0,2,215,17179576381415,119,6617278728711,255,8,1,0,0,3,247,11693171015600,223,19633801578760,127,7562604261384])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255],33,255,-18834274112959,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2411757408751,0,10207899426318,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2407332777740,0,10203474795307,[(0, 4424631011)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,2474246068892,0,11346554348889,[(0, -62488660141)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2469821437881,0,11852587152680,[(2, 8849262022),(1, -124977320282)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4785795421911,0,23088586900552,[(1, -4756925288342)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4915197373204,0,24075262262279,[(5, -388205853879),(3, -7336127805969)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,945686400790,0,7280182041407,[(1, 2923292753900)],[9,11,13,15,27,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1008175060931,0,7467648021830,[(9, -187465980423),(3, 4384939130850)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3324149044961,0,18703647769702,[(9, -7135387932513),(5, 4384939130850)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3453550996254,0,19221255574874,[(13, -517607805172),(11, -9781503741292),(7, 5846585507800)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1483769532005,0,9365601275115,[(2, 1980953073774)],[18,19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨11,1479344900994,0,9352327382082,[(18, 13273893033),(3, 2971429610661)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,3924720836317,0,22048274615252,[(19, -9781503741292),(7, 3961906147548)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,17698524044,0,3505741874282,[(19, 5846585507800),(11, 3961906147548)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2463074459367,0,15732621550897,[(27, -12226879676615),(23, 7308231884750),(15, 4952382684435)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2460972175859,0,14258361472899,[(7, 9816900789380)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,999325798909,0,6950129588149,[(39, 7308231884750),(15, 12271125986725)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1470495638972,0,9777148628527,[(39, 4952382684435),(23, 12271125986725)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8849262022,0,1007270366827,[(55, 8769878261700),(47, 5942859221322),(31, 14725351184070)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,5722271692562,0,34420866954998,[(5, -2809428811953)],[69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,5851673643855,0,35536944268018,[(69, -517607805172),(7, -3745905082604)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,4260625315612,0,28574281447198,[(69, 5846585507800),(13, -3745905082604)],[77,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,4390027266905,0,29221291203663,[(77, -647009756465),(71, 7308231884750),(15, -4682381353255)],[79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4861197106968,0,32519480084104,[(71, 4952382684435),(23, -4682381353255)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3399550730018,0,24742180642799,[(87, 8769878261700),(79, 5942859221322),(31, -5618857623906)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3397448446510,0,23265818281293,[(71, 12271125986725),(39, -4682381353255)],[103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1935802069560,0,14495940019593,[(103, 8769878261700),(79, 14725351184070),(47, -5618857623906)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2406971909623,0,17794128900034,[(103, 5942859221322),(87, 14725351184070),(55, -5618857623906)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,945325532673,0,7562604261384,[(119, 10231524638650),(111, 6933335758209),(95, 17179576381415),(63, -6555333894557)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨29,3915871574295,0,28872747397015,[(87, 5671953196038)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,2454225197345,0,19633801578760,[(215, 10231524638650),(95, 6617278728711)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨31,1461646376950,0,11693171015600,[(215, 17179576381415),(119, 6617278728711)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,0,0,0,[(247, 11693171015600),(223, 19633801578760),(127, 7562604261384)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(32, 235, 795082689987886),(31, 36, -220456517010228),(30, 55, -755840980311440),(29, 10, -208957914834978),(28, 144, -818448069723142),(27, 26, -355343612935886),(26, 33, -381702094503382),(25, 7, -126643417478782),(24, 45, -946975854654957),(23, 10, -265677446795358),(22, 15, -371834476201044),(21, 3, -70285208539652),(20, 4, -114641503184642),(19, 1, -26396203582243),(18, 40, -140113809636109),(17, 9, -101306556436546),(16, 11, -103686182553540),(15, 3, -47039274181275),(14, 20, -373928450117265),(13, 6, -64543826692314),(12, 6, -142751186228926),(11, 3, -48802416898279),(10, 1, -16915809699326),(9, 8, -176740611920315),(8, 2, -42243780300001),(7, 3, -45166884760079),(6, 1, -15906556728048),(5, 3, -76489976549415),(4, 1, -23586774770290),(3, 2, -37842740313308),(2, 1, -18896762773100),(1, 1, -18829849481948),(0, 1, -18834274112959)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,31,[]⟩,⟨3,20,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,23,[]⟩,⟨11,13,[]⟩]
def batchB006 : List Choice := [⟨13,5,[]⟩,⟨15,4,[]⟩,⟨18,15,[]⟩,⟨19,11,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R01993

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01993

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01993

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01993

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01993

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01993

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R01993

namespace NOTTKernel.R01993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01993
