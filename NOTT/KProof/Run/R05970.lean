import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,9,479],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083333333331,[],[[35124171310600000,4,1,2],[303536085836000000000,5,3,7],[20327694644290000,7,7,8],[2336305550265000000000,5,8,9],[2639841636100000,12,5,8],[2336305550265000000,27,10450],[83333333330000000,1,0],[83333333330000000,1,1],[83333333330000000,1,2],[83333333330000000,1,3],[83333333330000000,1,4],[83333333330000000,1,5],[83333333330000000,1,6],[83333333330000000,1,7],[83333333330000000,1,8],[83333333330000000,1,9]]⟩
def wire : List Int := ((([10,6,-18218609785799,39,0,0,0,2445209280307,-14017833301590,0,1,1,0,2765982429525,-14017833301590,1,0,-320773149218,2,1,1,2060063837154,0,1,0,385145443153,3,2,1,2380836986372,0,2,2,-641546298436,1,770290886306,5,2,1,3083320412584,-14017833301590,1,1,-634675966118,7,3,1,2698174969431] ++ [0,2,5,1155436329459,3,-952013949177,9,2,1,4992127325169,-14017833301590,1,1,-4452289791288,11,3,1,4606981882016,0,2,9,1155436329459,3,-6678434686932,13,3,1,5309465308228,-14017833301590,2,9,-952013949177,5,-6678434686932,15,4,1,4924319865075,0,3,13,1540581772612,11,-1269351932236,7,-8904579582576,23,4]) ++ ([1,2689841636098,0,1,7,33333333332,31,5,1,4915986531742,0,2,23,-11130724478220,15,41666666665,39,4,1,49999999998,0,1,7,10592699877732,47,5,1,2276144895642,0,2,39,-11130724478220,15,13240874847165,55,5,1,41666666665,0,2,39,41666666665,23,13240874847165,63,6,1,2267811562309] ++ [0,3,55,-13356869373864,47,49999999998,31,15889049816598,87,5,1,2681508302765,0,1,23,41666666665,95,6,1,4907653198409,0,2,87,-13356869373864,31,49999999998,119,6,1,33333333332,0,2,87,15889049816598,55,49999999998,127,7,1,2259478228976,0,3,119,-15583014269508,95,18537224786031,63,58333333331])) ++ (([159,6,1,2673174969433,0,1,31,13456869373854,191,7,1,25000000000,0,2,159,18537224786031,63,15699680936163,223,7,1,2664841636100,0,2,159,58333333331,95,15699680936163,255,8,1,16666666667,0,3,223,21185399755464,191,66666666664,127,17942492498472,265,3,1,4983793991835,-14017833301590,1,9,25000000002] ++ [267,4,1,4598648548682,0,2,265,1540581772612,11,33333333336,269,4,1,5301131974894,-14017833301590,2,265,-1269351932236,13,33333333336,271,5,1,4915986531741,0,3,269,1925727215765,267,-1586689915295,15,41666666670,287,6,1,4907653198408,0,2,271,49999999998,31,50000000004,303,6,1,2267811562308,0,2]) ++ ([271,15889049816598,47,50000000004,319,7,1,2259478228975,0,3,303,58333333331,287,18537224786031,63,58333333338,351,7,1,4899319865075,0,2,287,58333333331,95,58333333338,383,8,1,2251144895642,0,3,351,21185399755464,319,66666666664,127,66666666672,415,7,1,2664841636099,0,2,287,15699680936163,159,58333333338] ++ ([447,8,1,16666666666,0,3,415,21185399755464,319,17942492498472,191,66666666672,479,8,1,2656508302766,0,3,415,66666666664,351,17942492498472,223,66666666672,511,9,1,8333333333,0,4,479,23833574724897,447,74999999997,383,20185304060781,255,75000000006,991,9,1,2648174969433,0,1,479,74999999997,1023,10] ++ [1,0,0,2,991,26481749694330,511,83333333330]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,265,267,269,271,287,303,319,351,383,415,447,479,511,991,1023],39,1023,-18218609785799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2445209280307,-14017833301590,11993763302235,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,265,267,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,2765982429525,-14017833301590,13020455043824,[(0, -320773149218)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,265,267,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,2060063837154,0,11608617859082,[(0, 385145443153)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,267,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,2380836986372,0,12250164157518,[(2, -641546298436),(1, 770290886306)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,267,271,287,303,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3083320412584,-14017833301590,14357614436154,[(1, -634675966118)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2698174969431,0,13202178106695,[(5, 1155436329459),(3, -952013949177)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4992127325169,-14017833301590,29101640180548,[(1, -4452289791288)],[9,11,13,15,31,47,63,95,127,159,191,223,255,265,267,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4606981882016,0,27946203851089,[(9, 1155436329459),(3, -6678434686932)],[11,15,31,47,63,95,127,159,191,223,255,267,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5309465308228,-14017833301590,30756137555937,[(9, -952013949177),(5, -6678434686932)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4924319865075,0,29215555783325,[(13, 1540581772612),(11, -1269351932236),(7, -8904579582576)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2689841636098,0,15808686409463,[(7, 33333333332)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4915986531742,0,31813730752760,[(23, -11130724478220),(15, 41666666665)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,49999999998,0,2609478228963,[(7, 10592699877732)],[39,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2276144895642,0,15974680936160,[(39, -11130724478220),(15, 13240874847165)],[47,63,127,191,255,303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,41666666665,0,2567811562298,[(39, 41666666665),(23, 13240874847165)],[55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2267811562309,0,15924680936162,[(55, -13356869373864),(47, 49999999998),(31, 15889049816598)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,2681508302765,0,18406861378898,[(23, 41666666665)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4907653198409,0,36638050617839,[(87, -13356869373864),(31, 49999999998)],[95,127,223,255,351,383,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,33333333332,0,2517811562300,[(87, 15889049816598),(55, 49999999998)],[119,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2259478228976,0,18100825831808,[(119, -15583014269508),(95, 18537224786031),(63, 58333333331)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2673174969433,0,18762224786030,[(31, 13456869373854)],[159,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,25000000000,0,224999999999,[(159, 18537224786031),(63, 15699680936163)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2664841636100,0,21343733088800,[(159, 58333333331),(95, 15699680936163)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,16666666667,0,158333333336,[(223, 21185399755464),(191, 66666666664),(127, 17942492498472)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨24,4983793991835,-14017833301590,34002100839045,[(9, 25000000002)],[265,267,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,4598648548682,0,32461519066433,[(265, 1540581772612),(11, 33333333336)],[267,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,5301131974894,-14017833301590,35973936197493,[(265, -1269351932236),(13, 33333333336)],[269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,4915986531741,0,34048208981728,[(269, 1925727215765),(267, -1586689915295),(15, 41666666670)],[271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,4907653198408,0,36638050617830,[(271, 49999999998),(31, 50000000004)],[287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,2267811562308,0,18159159165130,[(271, 15889049816598),(47, 50000000004)],[303,319,383,447,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,2259478228975,0,18100825831799,[(303, 58333333331),(287, 18537224786031),(63, 58333333338)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,4899319865075,0,41454037149575,[(287, 58333333331),(95, 58333333338)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,2251144895642,0,20268637394111,[(351, 21185399755464),(319, 66666666664),(127, 66666666672)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,2664841636099,0,21343733088791,[(287, 15699680936163),(159, 58333333338)],[415,447,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,16666666666,0,158333333327,[(415, 21185399755464),(319, 17942492498472),(191, 66666666672)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨35,2656508302766,0,23916908058227,[(415, 66666666664),(351, 17942492498472),(223, 66666666672)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,8333333333,0,83333333330,[(479, 23833574724897),(447, 74999999997),(383, 20185304060781),(255, 75000000006)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨37,2648174969433,0,26481749694330,[(479, 74999999997)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨38,0,0,0,[(991, 26481749694330),(511, 83333333330)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,265,267,269,271,287,303,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(38, 646, 6368387583282718),(37, 102, -1038596566284869),(36, 544, 4660512347414407),(35, 102, -1046246566284563),(34, 156, 1056709352029191),(33, 37, -401579653402358),(32, 171, -1773651974512080),(31, 40, -1051567615469816),(30, 80, -865049503608732),(29, 26, -289614709051254),(28, 26, -664472221377454),(27, 15, -371805855233214),(26, 3, -116019038160186),(25, 4, -92763299414186),(24, 1, -36984506027893),(23, 115, 520664919848592),(22, 25, -314932330684637),(21, 39, 101479318210145),(20, 11, -145940803031860),(19, 51, -713184178985484),(18, 9, -48582385855014),(17, 14, -389428727425700),(16, 3, -55941753159832),(15, 28, -396080417616900),(14, 6, -40607782144964),(13, 11, -156694601067054),(12, 3, -24388653526627),(11, 11, -293966366144254),(10, 3, -56066753159827),(9, 8, -204840772883087),(8, 2, -77831846866729),(7, 3, -71437208460503),(6, 1, -37009506027895),(5, 3, -56166753159823),(4, 1, -33191892202725),(3, 2, -36244102689793),(2, 1, -17833464342646),(1, 1, -32557216236607),(0, 1, -32236443087389)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩]
def batchB001 : List Choice := [⟨3,37,[]⟩]
def batchB002 : List Choice := [⟨5,59,[]⟩,⟨7,20,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨39,13,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨265,0,[]⟩,⟨267,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB010))
end NOTTKernel.R05970

namespace NOTTKernel.R05970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,9,479],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05970
