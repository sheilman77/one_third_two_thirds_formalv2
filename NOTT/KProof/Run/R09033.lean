import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059765615631,[],[[48789806608360000,7,5,6],[2486793022870000000,1,7],[27518794165720000000,1,8],[2133741868223000000000,5,6,8],[66406239590000000,1,0],[66406239590000000,1,1],[66406239590000000,1,2],[66406239590000000,1,3],[66406239590000000,1,4],[66406239590000000,1,5],[66406239590000000,1,6]]⟩
def wire : List Int := (([9,7,-29460832838937,29,0,0,0,3047043086571,0,0,1,1,0,3040402462612,0,1,0,6640623959,2,1,0,3040402462612,0,1,0,6640623959,3,2,1,3033761838653,0,2,2,13281247918,1,13281247918,5,2,1,6380174350127,0,1,1,-6679543775030,7,3,1,6373533726168] ++ ([0,2,5,19921871877,3,-10019315662545,11,3,1,3027121214694,0,1,3,19921871877,15,4,1,6366893102209,0,2,11,-13359087550060,7,26562495836,21,3,1,6373533726168,0,1,5,19921871877,23,4,1,6366893102209,0,2,21,26562495836,7,26562495836,31,5,1,6360252478250,0,2] ++ [23,33203119795,15,33203119795,47,5,1,268601174164,0,1,15,30491459640225,63,6,1,261960550205,0,2,47,39843743754,31,36589751568270,69,3,1,6985030650558,0,1,5,-1814568901293,71,4,1,6978390026599,0,2,69,26562495836,7,-2419425201724,79,5,1,6971749402640,0,2,71,33203119795])) ++ ([15,-3024281502155,85,4,1,6978390026599,0,2,69,26562495836,21,-2419425201724,87,5,1,6971749402640,0,3,85,33203119795,71,33203119795,23,-3024281502155,95,6,1,6965108778681,0,3,87,39843743754,79,39843743754,31,-3629137802586,111,6,1,873457474595,0,2,79,36589751568270,47,-3629137802586,127,7] ++ ([1,866816850636,0,3,111,46484367713,95,42688043496315,63,-4233994103017,151,5,1,6118213799922,0,1,23,1243396511435,159,6,1,6111573175963,0,2,151,39843743754,31,1492075813722,191,7,1,13281247918,0,2,159,42688043496315,63,1740755116009,215,6,1,6723070100353,0,2,151,-3629137802586,87,1492075813722] ++ [223,7,1,6716429476394,0,3,215,46484367713,159,-4233994103017,95,1740755116009,255,8,1,618137548349,0,3,223,48786335424360,191,-4838850403448,127,1989434418296,383,8,1,248679302287,0,1,127,4945100386792,511,9,1,0,0,2,383,2238113720583,255,5563237935141])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,383,511],29,511,-29460832838937,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3047043086571,0,19677202225375,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,383,511]⟩] (HAppend.hAppend [⟨1,3040402462612,0,19670561601416,[(0, 6640623959)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,383,511]⟩] [⟨2,3040402462612,0,19670561601416,[(0, 6640623959)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,383,511]⟩])) (HAppend.hAppend [⟨3,3033761838653,0,19657280353498,[(2, 13281247918),(1, 13281247918)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6380174350127,0,33042930399394,[(1, -6679543775030)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6373533726168,0,33023008527517,[(5, 19921871877),(3, -10019315662545)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3027121214694,0,19637358481621,[(3, 19921871877)],[11,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6366893102209,0,32996446031681,[(11, -13359087550060),(7, 26562495836)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6373533726168,0,39114659831603,[(5, 19921871877)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6366893102209,0,39088097335767,[(21, 26562495836),(7, 26562495836)],[23,31,63,87,95,127,151,159,191,215,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6360252478250,0,39054894215972,[(23, 33203119795),(15, 33203119795)],[31,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,268601174164,0,2504986391456,[(15, 30491459640225)],[47,63,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,261960550205,0,2465142647702,[(47, 39843743754),(31, 36589751568270)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6985030650558,0,43879215658989,[(5, -1814568901293)],[69,71,79,85,87,95,111,127,215,223,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,6978390026599,0,43852653163153,[(69, 26562495836),(7, -2419425201724)],[71,79,87,95,111,127,215,223,255,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6971749402640,0,43819450043358,[(71, 33203119795),(15, -3024281502155)],[79,95,111,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,6978390026599,0,49944304467239,[(69, 26562495836),(21, -2419425201724)],[85,87,95,127,215,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6971749402640,0,49911101347444,[(85, 33203119795),(71, 33203119795),(23, -3024281502155)],[87,95,127,215,223,255,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6965108778681,0,49871257603690,[(87, 39843743754),(79, 39843743754),(31, -3629137802586)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,873457474595,0,7229698475088,[(79, 36589751568270),(47, -3629137802586)],[111,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,866816850636,0,7183214107375,[(111, 46484367713),(95, 42688043496315),(63, -4233994103017)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,6118213799922,0,43452274771762,[(23, 1243396511435)],[151,159,191,215,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,6111573175963,0,43412431028008,[(151, 39843743754),(31, 1492075813722)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,13281247918,0,724387531693,[(159, 42688043496315),(63, 1740755116009)],[191,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨24,6723070100353,0,54396057727214,[(151, -3629137802586),(87, 1492075813722)],[215,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6716429476394,0,54349573359501,[(215, 46484367713),(159, -4233994103017),(95, 1740755116009)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,618137548349,0,5563237935141,[(223, 48786335424360),(191, -4838850403448),(127, 1989434418296)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,248679302287,0,2238113720583,[(127, 4945100386792)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨28,0,0,0,[(383, 2238113720583),(255, 5563237935141)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,383]⟩
def initial : Sparse.Cells := [(28, 194, 1258071838482726),(27, 56, 72654975843636),(26, 138, 292355659236984),(25, 55, -2193150533351349),(24, 14, -545273044434788),(23, 27, 25769023533769),(22, 13, -483737924782166),(21, 4, -146068245466388),(20, 56, -204270645816716),(19, 14, -112612973467586),(18, 28, -1158489565191408),(17, 10, -399609005895276),(16, 2, -76454981715320),(15, 9, -375717613589892),(14, 4, -160214285377978),(13, 1, -37948304891301),(12, 14, -69808188760286),(11, 5, -48057434979194),(10, 9, -351257736614292),(9, 4, -151041831512128),(8, 1, -36113814118131),(7, 5, -200514733180319),(6, 2, -58841978190366),(5, 3, -115034267377341),(4, 1, -36133735990008),(3, 2, -58881821934120),(2, 1, -29454192214978),(1, 1, -29454192214978),(0, 1, -29460832838937)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨11,13,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,16,[]⟩,⟨63,3,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def batchB021 : List Choice := [⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R09033

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09033

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09033

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09033

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09033

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09033

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R09033

namespace NOTTKernel.R09033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09033
