import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,63,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001838028861,[],[[342759225805300000,0,1,2],[376846420957500000,0,2,3],[51879256778500000,0,5,6],[141765934292700000,0,6,7],[3778800390290000,7,7,8],[489611582631000000,27,9418],[2042254290000000,1,0],[2042254290000000,1,1],[2042254290000000,1,2],[2042254290000000,1,3],[2042254290000000,1,4],[2042254290000000,1,5],[2042254290000000,1,6],[2042254290000000,1,7],[2042254290000000,1,8]]⟩
def wire : List Int := (([9,6,-7544479069627,28,0,0,0,491449611491,-2937669495786,0,1,1,0,491245386062,-2937669495786,1,0,204225429,2,1,1,491245386062,0,1,0,204225429,3,2,1,491041160633,0,2,2,408450858,1,408450858,5,2,1,491041160633,-2937669495786,1,1,3428000708911,7,3,1,490836935204] ++ ([0,2,5,612676287,3,612676287,9,2,1,491041160633,-2937669495786,1,1,3768872660433,11,3,1,584759018905,0,2,9,-281153574816,3,3487310634759,13,3,1,490836935204,-2937669495786,2,9,3428204934340,5,612676287,15,4,1,584554793476,0,3,13,-374871433088,11,816901716,7,-374871433088,23,4] ++ [1,490632709775,0,1,7,816901716,31,5,1,584350568047,0,2,23,-468589291360,15,1021127145,55,5,1,490428484346,0,1,23,1021127145,63,6,1,584146342618,0,2,55,-562307149632,31,1225352574,79,5,1,584350568047,0,1,15,519813694930,95,6,1,584146342618,0,2])) ++ ([79,1225352574,31,520017920359,127,7,1,583942117189,0,2,95,1429578003,63,1429578003,191,7,1,112139994460,0,1,63,4721703780033,255,8,1,111935769031,0,2,191,1633803432,127,3776050785264,267,4,1,472823249874,0,1,11,447743076124,271,5,1,472619024445,0,2,267,1021127145] ++ ([15,559678845155,287,6,1,472414799016,0,2,271,1225352574,31,671614614186,319,7,1,472210573587,0,2,287,1429578003,63,783550383217,335,6,1,472414799016,0,2,271,520017920359,79,671614614186,351,7,1,472210573587,0,3,335,1429578003,287,520222145788,95,783550383217,383,8,1,472006348158] ++ [0,3,351,1633803432,319,1633803432,127,895486152248,447,8,1,204225429,0,2,319,5193710128191,191,895486152248,511,9,1,0,0,3,447,1838028861,383,4248057133422,255,1007421921279])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511],28,511,-7544479069627,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,491449611491,-2937669495786,4225658516349,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend [⟨1,491245386062,-2937669495786,4225454290920,[(0, 204225429)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩] [⟨2,491245386062,0,4225454290920,[(0, 204225429)],[2,3,7,11,15,23,31,55,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,491041160633,0,4225045840062,[(2, 408450858),(1, 408450858)],[3,7,11,15,23,31,55,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,491041160633,-2937669495786,4225045840062,[(1, 3428000708911)],[5,7,13,15,23,31,55,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,490836935204,0,4224433163775,[(5, 612676287),(3, 612676287)],[7,15,23,31,55,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,491041160633,-2937669495786,4419956495884,[(1, 3768872660433)],[9,11,13,15,31,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,584759018905,0,4701110070700,[(9, -281153574816),(3, 3487310634759)],[11,15,31,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,490836935204,-2937669495786,4412277331177,[(9, 3428204934340),(5, 612676287)],[13,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,584554793476,0,4787148764265,[(13, -374871433088),(11, 816901716),(7, -374871433088)],[15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,490632709775,0,4223616262059,[(7, 816901716)],[23,31,55,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,584350568047,0,4786127637120,[(23, -468589291360),(15, 1021127145)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,490428484346,0,4222595134914,[(23, 1021127145)],[55,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,584146342618,0,4784902284546,[(55, -562307149632),(31, 1225352574)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,584350568047,0,4786127637120,[(15, 519813694930)],[79,95,127,255,335,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,584146342618,0,4784902284546,[(79, 1225352574),(31, 520017920359)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,583942117189,0,4783472706543,[(95, 1429578003),(63, 1429578003)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,112139994460,0,897324181109,[(63, 4721703780033)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,111935769031,0,1007421921279,[(191, 1633803432),(127, 3776050785264)],[255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,472823249874,0,4253366994576,[(11, 447743076124)],[267,271,287,319,335,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,472619024445,0,4252345867431,[(267, 1021127145),(15, 559678845155)],[271,287,319,335,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,472414799016,0,4251120514857,[(271, 1225352574),(31, 671614614186)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,472210573587,0,4249690936854,[(287, 1429578003),(63, 783550383217)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,472414799016,0,4251120514857,[(271, 520017920359),(79, 671614614186)],[335,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,472210573587,0,4249690936854,[(335, 1429578003),(287, 520222145788),(95, 783550383217)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,472006348158,0,4248057133422,[(351, 1633803432),(319, 1633803432),(127, 895486152248)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,204225429,0,1838028861,[(319, 5193710128191),(191, 895486152248)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 1838028861),(383, 4248057133422),(255, 1007421921279)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,267,271,287,319,335,351,383,447]⟩
def initial : Sparse.Cells := [(27, 226, 45171466478841),(26, 50, 23312124238470),(25, 129, -519894296135424),(24, 60, -221225250718810),(23, 19, -66507522982951),(22, 36, -163128083668791),(21, 22, -94955223990346),(20, 11, -44052545242262),(19, 3, -10826438047371),(18, 47, -53686463578806),(17, 14, -13070162839087),(16, 33, -165248849901479),(15, 19, -86122010216029),(14, 8, -33548091778126),(13, 14, -79174015759549),(12, 3, -19196654806523),(11, 11, -58303918382444),(10, 3, -19199718187958),(9, 8, -37706601337566),(8, 2, -10338197699997),(7, 3, -12169667275743),(6, 1, -6713071679551),(5, 3, -19202168893106),(4, 1, -7053943631073),(3, 2, -15087732786680),(2, 1, -7544274844198),(1, 1, -10481944339984),(0, 1, -10482148565413)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,59,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,27,[]⟩,⟨7,11,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06423

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06423

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06423

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06423

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06423

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06423

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06423

namespace NOTTKernel.R06423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,63,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06423
