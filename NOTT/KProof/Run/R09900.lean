import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004471210018,[],[[751257889885800000,0,1,2],[90904095859600000,0,6,7],[26589424589400000,2,1,2],[782102157700000,3,6,7,6],[5069821373940000,7,7,8],[5317884917880000000,32,8,100,997,9970,3],[4968011130000000,1,0],[4968011130000000,1,1],[4968011130000000,1,2],[4968011130000000,1,3],[4968011130000000,1,4],[4968011130000000,1,5],[4968011130000000,1,6],[4968011130000000,1,7],[4968011130000000,1,8]]⟩
def wire : List Int := (([9,7,-7509250252785,31,0,0,0,536259701803,0,0,1,1,0,535762900690,0,1,0,496801113,2,1,0,3974408902,0,1,0,532285292901,3,2,1,3477607789,0,2,2,993602226,1,1064570585802,5,2,1,1067054591365,0,1,1,6449995517508,7,3,1,660779708714] ++ ([0,2,5,1218824647953,3,-1971906302775,13,3,1,1066557790252,0,1,5,1490403339,15,4,1,661010262608,0,2,13,1622190110576,7,-922215576,19,3,1,2980806676,0,1,3,1490403339,23,4,1,660282907601,0,2,19,-2629208403700,7,1987204452,31,5,1,660513461495,0,2] ++ [23,-1152769470,15,2484005565,47,5,1,660513461495,0,1,15,2484005565,63,6,1,660016660382,0,2,47,2980806678,31,2980806678,79,5,1,651965084912,0,1,15,45225888480,95,6,1,651468283799,0,2,79,2980806678,31,54271066176,111,6,1,651468283799,0,2,79,2980806678])) ++ (([47,54271066176,127,7,1,650971482686,0,3,111,3477607791,95,3477607791,63,63316243872,191,7,1,34348333203,0,1,63,5288719248849,255,8,1,25303155507,0,2,191,72361421568,127,5005346617432,263,4,1,635476553207,0,1,7,101212622028,271,5,1,635707107101,0,2,263,-1152769470] ++ [15,126515777535,279,5,1,634979752094,0,2,263,2484005565,23,126515777535,287,6,1,635210305988,0,3,279,-1383323364,271,2980806678,31,151818933042,303,6,1,635210305988,0,2,271,2980806678,47,151818933042,319,7,1,634713504875,0,3,303,3477607791,287,3477607791,63,177122088549,335,6]) ++ ([1,626661929405,0,2,271,54271066176,79,151818933042,351,7,1,626165128292,0,3,335,3477607791,287,63316243872,95,177122088549,367,7,1,626165128292,0,3,335,3477607791,303,63316243872,111,177122088549,383,8,1,625668327179,0,4,367,3974408904,351,3974408904,319,72361421568,127,202425244056,447,8] ++ [1,9045177696,0,2,319,5914387576028,191,202425244056,511,9,1,0,0,3,447,81406599264,383,5631014944611,255,227728399563])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511],31,511,-7509250252785,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,536259701803,0,3195231816258,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,535762900690,0,3726523506933,[(0, 496801113)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,3974408902,0,2662946523357,[(0, 532285292901)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3477607789,0,2661952921131,[(2, 993602226),(1, 1064570585802)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1067054591365,0,6502661752321,[(1, 6449995517508)],[5,7,13,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,660779708714,0,5283837104368,[(5, 1218824647953),(3, -1971906302775)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,1066557790252,0,6906949430520,[(5, 1490403339)],[13,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,661010262608,0,5284759319944,[(13, 1622190110576),(7, -922215576)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,2980806676,0,2660462517792,[(3, 1490403339)],[19,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,660282907601,0,5289670921492,[(19, -2629208403700),(7, 1987204452)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,660513461495,0,5290823690962,[(23, -1152769470),(15, 2484005565)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,660513461495,0,5290823690962,[(15, 2484005565)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,660016660382,0,5296391260867,[(47, 2980806678),(31, 2980806678)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,651965084912,0,5239533431464,[(15, 45225888480)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,651468283799,0,5236552624786,[(79, 2980806678),(31, 54271066176)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,651468283799,0,5236552624786,[(79, 2980806678),(47, 54271066176)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,650971482686,0,5233075016995,[(111, 3477607791),(95, 3477607791),(63, 63316243872)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,34348333203,0,283831843320,[(63, 5288719248849)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,25303155507,0,227728399563,[(191, 72361421568),(127, 5005346617432)],[255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,635476553207,0,5691585258012,[(7, 101212622028)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,635707107101,0,5692738027482,[(263, -1152769470),(15, 126515777535)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,634979752094,0,5696922274023,[(263, 2484005565),(23, 126515777535)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,635210305988,0,5698305597387,[(279, -1383323364),(271, 2980806678),(31, 151818933042)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,635210305988,0,5698305597387,[(271, 2980806678),(47, 151818933042)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,634713504875,0,5703376366179,[(303, 3477607791),(287, 3477607791),(63, 177122088549)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,626661929405,0,5638466961306,[(271, 54271066176),(79, 151818933042)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,626165128292,0,5634989353515,[(335, 3477607791),(287, 63316243872),(95, 177122088549)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,626165128292,0,5634989353515,[(335, 3477607791),(303, 63316243872),(111, 177122088549)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,625668327179,0,5631014944611,[(367, 3974408904),(351, 3974408904),(319, 72361421568),(127, 202425244056)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,9045177696,0,81406599264,[(319, 5914387576028),(191, 202425244056)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 81406599264),(383, 5631014944611),(255, 227728399563)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(30, 268, 163391350908120),(29, 61, 34140307279550),(28, 160, -788608822835824),(27, 30, -128268069693771),(26, 48, -249432309889596),(25, 11, -48513069062687),(24, 48, -252031016370828),(23, 11, -49043068410833),(22, 24, -136308092977086),(21, 8, -52133760071018),(20, 7, -33039401629741),(19, 3, -16900262249205),(18, 47, 1228437992069),(17, 13, -350808171694),(16, 34, -169543237309309),(15, 8, -32863641296936),(14, 13, -68471578539589),(13, 4, -16460840628346),(12, 13, -69104158406731),(11, 4, -16631808160006),(10, 9, -52511100733539),(9, 5, -35873528726183),(8, 2, -13417173416850),(7, 4, -16641744182266),(6, 1, -1057267530825),(5, 3, -17203900115289),(4, 1, -1058757934164),(3, 2, -13420154223528),(2, 1, -6976964959884),(1, 1, -7508753451672),(0, 1, -7509250252785)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,36,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,13,[]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,1,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09900

namespace NOTTKernel.R09900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09900

namespace NOTTKernel.R09900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09900

namespace NOTTKernel.R09900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09900

namespace NOTTKernel.R09900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09900

namespace NOTTKernel.R09900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09900

namespace NOTTKernel.R09900
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09900
