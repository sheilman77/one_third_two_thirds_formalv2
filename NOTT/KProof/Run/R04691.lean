import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,11,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046647600289,[],[[148768376741200000,4,6,7],[39527671318960000,7,7,8],[20991304962360000000,1,9],[1858301395689000000000,5,8,9],[606781968795000,13,5,7,8],[46647600290000000,1,0],[46647600290000000,1,1],[46647600290000000,1,2],[46647600290000000,1,3],[46647600290000000,1,4],[46647600290000000,1,5],[46647600290000000,1,6],[46647600290000000,1,7],[46647600290000000,1,8]]⟩
def wire : List Int := ((([10,2,-21389694049593,40,0,0,0,2141113336495,0,0,1,1,0,2136448576466,0,1,0,4664760029,2,1,1,2136448576466,0,1,0,4664760029,3,2,1,2131783816437,0,2,2,9329520058,1,9329520058,5,2,1,2131783816437,0,1,1,9329520058,7,3,1,2127119056408] ++ [0,2,5,13994280087,3,13994280087,9,2,1,2131783816437,0,1,1,9329520058,11,3,1,4967880722730,0,2,9,-8508290718879,3,-8508290718879,13,3,1,2127119056408,0,2,9,13994280087,5,13994280087,15,4,1,4963215962701,0,3,13,-11344387625172,11,18659040116,7,-11344387625172,23,4]) ++ ([1,2230757674647,0,1,7,-414554472956,31,5,1,5175157959208,0,2,23,-14722001422805,15,-1059709982535,35,3,1,1520337087613,0,1,3,1834340186472,39,4,1,1515672327584,0,2,35,18659040116,7,2445786915296,43,4,1,4356433993906,0,2,35,-11344387625172,11,2445786915296,47,5,1,4351769233877] ++ [0,3,43,23323800145,39,-14180484531465,15,3057233644120,55,5,1,1619310945823,0,2,39,-518193091195,23,3057233644120,63,6,1,4563711230384,0,3,55,-17666401707366,47,-1271651979042,31,3668680372944,87,5,1,630105768939,0,1,23,8003259528540,95,6,1,3574506053500,0,2,87,-17666401707366,31,9603911434248])) ++ (([119,6,1,18659040115,0,2,87,3668680372944,55,9603911434248,127,7,1,2963059324676,0,3,119,-20610801991927,95,4280127101768,63,11204563339956,159,6,1,2221428154590,0,1,31,17722378827708,191,7,1,1609981425766,0,2,159,4280127101768,63,20676108632326,223,7,1,620776248882,0,2,159,11204563339956] ++ [95,20676108632326,255,8,1,9329520058,0,3,223,4891573830592,191,12805215245664,127,23629838436944,267,4,1,5199380303219,0,1,11,-925998321956,271,5,1,5194715543190,0,2,267,23323800145,15,-1157497902445,287,6,1,5406657539697,0,2,271,-1271651979042,31,-1388997482934,299,5,1,4587933574395,0,2]) ++ ([267,3057233644120,43,-1157497902445,303,6,1,4583268814366,0,3,299,27988560174,271,3668680372944,47,-1388997482934,319,7,1,4795210810873,0,3,303,-1483593975549,287,4280127101768,63,-1620497063423,351,7,1,3806005633989,0,2,287,11204563339956,95,-1620497063423,383,8,1,3194558905165,0,3,351,4891573830592,319,12805215245664] ++ ([127,-1851996643912,415,7,1,2452927735079,0,2,287,20676108632326,159,-1620497063423,447,8,1,1841481006255,0,3,415,4891573830592,319,23629838436944,191,-1851996643912,479,8,1,852275829371,0,3,415,12805215245664,351,23629838436944,223,-1851996643912,511,9,1,240829100547,0,4,479,5503020559416,447,14405867151372,383,26583568241562] ++ [255,-2083496224401,991,9,1,611446728824,0,1,479,2167461904923,1023,10,1,0,0,2,991,6114467288240,511,2408291005470]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991,1023],40,1023,-21389694049593,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2141113336495,0,14296543075814,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,2136448576466,0,14291878315785,[(0, 4664760029)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,2136448576466,0,14291878315785,[(0, 4664760029)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,2131783816437,0,14282548795727,[(2, 9329520058),(1, 9329520058)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2131783816437,0,14615210934701,[(1, 9329520058)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2127119056408,0,14601216654614,[(5, 13994280087),(3, 13994280087)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2131783816437,0,21753207451705,[(1, 9329520058)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4967880722730,0,33102259836906,[(9, -8508290718879),(3, -8508290718879)],[11,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2127119056408,0,21739213171618,[(9, 13994280087),(5, 13994280087)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4963215962701,0,33083600796790,[(13, -11344387625172),(11, 18659040116),(7, -11344387625172)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2230757674647,0,15015771127570,[(7, -414554472956)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5175157959208,0,34143310779325,[(23, -14722001422805),(15, -1059709982535)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,1520337087613,0,12448208609255,[(3, 1834340186472)],[35,39,43,47,55,63,119,127,191,255,299,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1515672327584,0,12429549569139,[(35, 18659040116),(7, 2445786915296)],[39,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,4356433993906,0,32557790480162,[(35, -11344387625172),(11, 2445786915296)],[43,47,63,127,191,255,299,303,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4351769233877,0,32534466680017,[(43, 23323800145),(39, -14180484531465),(15, 3057233644120)],[47,63,127,191,255,303,319,383,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1619310945823,0,12947742660334,[(39, -518193091195),(23, 3057233644120)],[55,63,119,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4563711230384,0,33806118659059,[(55, -17666401707366),(47, -1271651979042),(31, 3668680372944)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,630105768939,0,7012511599030,[(23, 8003259528540)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,3574506053500,0,25892477243987,[(87, -17666401707366),(31, 9603911434248)],[95,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,18659040115,0,3343831226086,[(87, 3668680372944),(55, 9603911434248)],[119,127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2963059324676,0,23954633218013,[(119, -20610801991927),(95, 4280127101768),(63, 11204563339956)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2221428154590,0,16420931951617,[(31, 17722378827708)],[159,191,223,255,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,1609981425766,0,13130010026733,[(159, 4280127101768),(63, 20676108632326)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,620776248882,0,5216368611661,[(159, 11204563339956),(95, 20676108632326)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,9329520058,0,324794781069,[(223, 4891573830592),(191, 12805215245664),(127, 23629838436944)],[255,511,1023]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨26,5199380303219,0,40144307263979,[(11, -925998321956)],[267,271,287,299,303,319,351,383,415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,5194715543190,0,40120983463834,[(267, 23323800145),(15, -1157497902445)],[271,287,303,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5406657539697,0,41392635442876,[(271, -1271651979042),(31, -1388997482934)],[287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨29,4587933574395,0,38988391178411,[(267, 3057233644120),(43, -1157497902445)],[299,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,4583268814366,0,38960402618237,[(299, 27988560174),(271, 3668680372944),(47, -1388997482934)],[303,319,383,447,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,4795210810873,0,40443996593786,[(303, -1483593975549),(287, 4280127101768),(63, -1620497063423)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3806005633989,0,31541150001830,[(287, 11204563339956),(95, -1620497063423)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,3194558905165,0,28991859247032,[(351, 4891573830592),(319, 12805215245664),(127, -1851996643912)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,2452927735079,0,20716526810550,[(287, 20676108632326),(159, -1620497063423)],[415,447,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,1841481006255,0,16814158156842,[(415, 4891573830592),(319, 23629838436944),(191, -1851996643912)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,852275829371,0,7911311564886,[(415, 12805215245664),(351, 23629838436944),(223, -1851996643912)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,240829100547,0,2408291005470,[(479, 5503020559416),(447, 14405867151372),(383, 26583568241562),(255, -2083496224401)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨38,611446728824,0,6114467288240,[(479, 2167461904923)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(991, 6114467288240),(511, 2408291005470)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(39, 694, 3852415455165940),(38, 94, -77812870986391),(37, 600, 1910493797775771),(36, 94, -281554290049153),(35, 177, -1782395181232724),(34, 33, -494216340798503),(33, 194, -4085638908595548),(32, 36, -891073176172575),(31, 96, -3076274841872208),(30, 37, -1111634516788799),(29, 8, -233131860146567),(28, 22, -755112506183228),(27, 11, -354746438167910),(26, 3, -92429966431023),(25, 135, 117019510706355),(24, 25, -123211143817171),(23, 48, -552894586010397),(22, 11, -176152756828794),(21, 62, -1408864420113277),(20, 11, -108022869927634),(19, 14, -359774104580457),(18, 3, -41319001301505),(17, 37, -1188839246697113),(16, 8, -154541201218945),(15, 18, -539333656365286),(14, 5, -144086105135679),(13, 5, -95793156808205),(12, 2, -39082719166068),(11, 11, -371098923933582),(10, 3, -65328779887125),(9, 8, -253126459917762),(8, 2, -42723410978838),(7, 3, -89651971465155),(6, 1, -21375699769506),(5, 3, -64085116468257),(4, 1, -21375699769506),(3, 2, -42751399539012),(2, 1, -21385029289564),(1, 1, -21385029289564),(0, 1, -21389694049593)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,55,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩]
def batchB028 : List Choice := [⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB028))⟩
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB028 : batchB028.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB028))
end NOTTKernel.R04691

namespace NOTTKernel.R04691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,11,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04691
