import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003812543010,[],[[125276939336900000,0,5,6],[660275761304200000,0,6,7],[1432091041600000,4,5,6],[1432091041600000,4,6,7],[98769661816000000,4,7,8],[56406727729850000000,26,8,20,177],[4236158900000000,1,0],[4236158900000000,1,1],[4236158900000000,1,2],[4236158900000000,1,3],[4236158900000000,1,4],[4236158900000000,1,5],[4236158900000000,1,6],[4236158900000000,1,7],[4236158900000000,1,8]]⟩
def wire : List Int := ((([9,4,-12234373934847,39,0,0,0,1131947097603,0,0,1,1,1,1131523481713,0,1,0,423615890,2,1,1,1131523481713,0,1,0,423615890,3,2,1,1131099865823,0,2,2,847231780,1,847231780,5,2,1,1131099865823,0,1,1,847231780,7,3,1,1131718812212] ++ [0,2,5,-1856839167,3,-1856839167,9,2,1,1131099865823,0,1,1,847231780,11,3,1,1203623126014,0,2,9,-217569780573,3,-217569780573,13,3,1,1130676249933,0,2,9,1270847670,5,1270847670,15,4,1,1276146386206,0,3,13,-581880545092,11,-290093040768,7,-577710295976,23,4]) ++ ([1,1133380320879,0,1,7,-6646034668,31,5,1,1277807894873,0,2,23,-722137869970,15,-8307543335,39,4,1,1115931723628,0,1,7,63148354336,47,5,1,1260359297622,0,2,39,-722137869970,15,78935442920,55,5,1,1117593232295,0,2,39,-8307543335,23,78935442920,63,6,1,1262020806289] ++ [0,3,55,-866565443964,47,-9969052002,31,94722531504,87,5,1,1130871580433,0,1,23,1265313095599,95,6,1,1275299154427,0,2,87,-866565443964,31,1267821836045,119,6,1,1115084491849,0,2,87,94722531504,55,15052442676,127,7,1,1259512065843,0,3,119,-1010993017958,95,110509620088,63,17561183122])) ++ (([139,4,1,156876926300,0,1,11,10789742411898,143,5,1,229400186492,0,2,139,-362616300960,15,11836488611612,159,6,1,231061695159,0,2,143,-9969052002,31,12883234811326,175,6,1,213613097908,0,2,143,94722531504,47,12883234811326,191,7,1,215274606575,0,3,175,-11630560669,159,110509620088] ++ [63,13929981011040,223,7,1,228552954713,0,2,159,1270330576491,95,7327223397998,255,8,1,212765866129,0,3,223,126296708672,191,20069923568,127,8373969597712,271,5,1,1063380520077,0,1,15,1063829330645,287,6,1,1065042028744,0,2,271,-9969052002,31,1276595196774,303,6,1,1047593431493,0,2]) ++ ([271,94722531504,47,1276595196774,319,7,1,1049254940160,0,3,303,-11630560669,287,110509620088,63,1489361062903,351,7,1,1062533288298,0,2,287,1270330576491,95,1489361062903,383,8,1,1046746199714,0,3,351,126296708672,319,20069923568,127,1702126929032,399,6,1,16634320363,0,2,271,12883234811326,143,1276595196774] ++ ([415,7,1,18295829030,0,3,399,-11630560669,287,13929981011040,159,1489361062903,431,7,1,847231779,0,3,399,110509620088,303,13929981011040,175,1489361062903,447,8,1,2508740446,0,4,431,-13292069336,415,126296708672,319,14976727210754,191,1702126929032,479,8,1,15787088584,0,3,415,1272839316937,351,8373969597712] ++ [223,1702126929032,511,9,1,0,0,4,479,142083797256,447,22578664014,383,9420715797426,255,1914892795161]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511],39,511,-12234373934847,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1131947097603,0,9347176637095,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,1131523481713,0,9346753021205,[(0, 423615890)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,1131523481713,0,9346753021205,[(0, 423615890)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,1131099865823,0,9345905789425,[(2, 847231780),(1, 847231780)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1131099865823,0,9345905789425,[(1, 847231780)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1131718812212,0,9347762628592,[(5, -1856839167),(3, -1856839167)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1131099865823,0,9794780269491,[(1, 847231780)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1203623126014,0,10085296926145,[(9, -217569780573),(3, -217569780573)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1130676249933,0,9793509421821,[(9, 1270847670),(5, 1270847670)],[13,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1276146386206,0,10375389966913,[(13, -581880545092),(11, -290093040768),(7, -577710295976)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1133380320879,0,9371857260511,[(7, -6646034668)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1277807894873,0,10401146107499,[(23, -722137869970),(15, -8307543335)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1115931723628,0,9284614274256,[(7, 63148354336)],[39,47,55,63,119,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1260359297622,0,10296454523993,[(39, -722137869970),(15, 78935442920)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1117593232295,0,9292921817591,[(39, -8307543335),(23, 78935442920)],[55,63,119,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1262020806289,0,10306423575995,[(55, -866565443964),(47, -9969052002),(31, 94722531504)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,1130871580433,0,8304868680322,[(23, 1265313095599)],[87,95,119,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1275299154427,0,9171434124286,[(87, -866565443964),(31, 1267821836045)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1115084491849,0,9277869374915,[(87, 94722531504),(55, 15052442676)],[119,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,1259512065843,0,10288862392873,[(119, -1010993017958),(95, 110509620088),(63, 17561183122)],[127,255,383,511]⟩] (List.replicate 11 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,156876926300,0,1033775110580,[(11, 10789742411898)],[139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,229400186492,0,1396391411540,[(139, -362616300960),(15, 11836488611612)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,231061695159,0,1638236435589,[(143, -9969052002),(31, 12883234811326)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,213613097908,0,1498647657581,[(143, 94722531504),(47, 12883234811326)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,215274606575,0,1724705593046,[(175, -11630560669),(159, 110509620088),(63, 13929981011040)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,228552954713,0,1844210726288,[(159, 1270330576491),(95, 7327223397998)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,212765866129,0,1914892795161,[(223, 126296708672),(191, 20069923568),(127, 8373969597712)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1063380520077,0,9523877691829,[(15, 1063829330645)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,1065042028744,0,9551295341082,[(271, -9969052002),(31, 1276595196774)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,1047593431493,0,9429155160325,[(271, 94722531504),(47, 1276595196774)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,1049254940160,0,9440785720994,[(303, -11630560669),(287, 110509620088),(63, 1489361062903)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,1062533288298,0,8516053394968,[(287, 1270330576491),(95, 1489361062903)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,1046746199714,0,9420715797426,[(351, 126296708672),(319, 20069923568),(127, 1702126929032)],[383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,16634320363,0,119796214766,[(271, 12883234811326),(143, 1276595196774)],[399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,18295829030,0,148875372686,[(399, -11630560669),(287, 13929981011040),(159, 1489361062903)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨35,847231779,0,9286594678,[(399, 110509620088),(303, 13929981011040),(175, 1489361062903)],[431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,2508740446,0,22578664014,[(431, -13292069336),(415, 126296708672),(319, 14976727210754),(191, 1702126929032)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨37,15787088584,0,142083797256,[(415, 1272839316937),(351, 8373969597712),(223, 1702126929032)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨38,0,0,0,[(479, 142083797256),(447, 22578664014),(383, 9420715797426),(255, 1914892795161)],[511]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(38, 696, 491054215991167),(37, 129, 101995806834062),(36, 258, 522059422083042),(35, 60, 78638222417916),(34, 60, 72513764782815),(33, 19, 9664860999318),(32, 150, -1636622075271844),(31, 33, -338900355068395),(30, 66, -755672786958630),(29, 19, -219314870644292),(28, 19, -221059730369392),(27, 8, -93777099316552),(26, 159, -238108366860228),(25, 36, -45605528066226),(24, 72, 8782808680713),(23, 22, -11247033312408),(22, 22, -13305967788026),(21, 11, -13666465339252),(20, 3, -4982791367556),(19, 51, -634349812967115),(18, 9, -105582765245976),(17, 14, -162827960532974),(16, 3, -32928878596239),(15, 28, -358878997835191),(14, 6, -73028368900305),(13, 11, -140338098744286),(12, 3, -36515434716024),(11, 11, -141245425801338),(10, 3, -36724817883036),(9, 8, -102287733961712),(8, 2, -24463664479014),(7, 3, -37352018603250),(6, 1, -12233103087177),(5, 3, -36704879779032),(4, 1, -12233103087177),(3, 2, -24466206174354),(2, 1, -12233950318957),(1, 1, -12233950318957),(0, 1, -12234373934847)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,31,[]⟩,⟨2,21,[]⟩,⟨3,20,[]⟩,⟨5,20,[]⟩]
def batchB004 : List Choice := [⟨7,18,[]⟩,⟨9,15,[]⟩,⟨11,13,[]⟩,⟨13,13,[]⟩,⟨15,12,[]⟩,⟨23,12,[]⟩]
def batchB010 : List Choice := [⟨31,8,[]⟩,⟨39,9,[]⟩,⟨47,6,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,3,[]⟩,⟨127,2,[]⟩,⟨139,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,6,[]⟩,⟨287,4,[]⟩,⟨303,3,[]⟩,⟨319,2,[]⟩,⟨351,2,[]⟩,⟨383,1,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB010))
end NOTTKernel.R01112

namespace NOTTKernel.R01112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01112
