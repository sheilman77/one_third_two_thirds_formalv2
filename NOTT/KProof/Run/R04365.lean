import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027272474305,[],[[42106147807850000,7,4,5],[15821794977190000000,1,6],[31903388342680000000,1,7],[1023685005805000000000,5,5,7],[34090592880000000,1,0],[34090592880000000,1,1],[34090592880000000,1,2],[34090592880000000,1,3],[34090592880000000,1,4],[34090592880000000,1,5]]⟩
def wire : List Int := (([8,2,-41785233954327,28,0,0,0,4792972687714,0,0,1,1,0,4789563628426,0,1,0,3409059288,2,1,1,4789563628426,0,1,0,3409059288,3,2,1,6856387878708,0,2,2,-4133648500564,1,-4133648500564,5,2,1,4786154569138,0,1,1,6818118576,7,3,1,6852978819420] ++ ([0,2,5,-6200472750846,3,10227177864,9,2,1,4786154569138,0,1,1,6818118576,11,3,1,6852978819420,0,2,9,-6200472750846,3,10227177864,13,3,1,4782745509850,0,2,9,10227177864,5,10227177864,15,4,1,6849569760132,0,3,13,-8267297001128,11,13636237152,7,13636237152,23,4] ++ [1,1592406675583,0,1,7,21042288575348,31,5,1,1588997616295,0,2,23,17045296440,15,26302860719185,35,3,1,9016223588595,0,1,3,-6479507129661,39,4,1,9012814529307,0,2,35,13636237152,7,-8639342839548,43,4,1,9012814529307,0,2,35,13636237152,11,-8639342839548,47,5,1,9009405470019])) ++ ([0,3,43,17045296440,39,17045296440,15,-10799178549435,55,5,1,3752242385470,0,2,39,26302860719185,23,-10799178549435,63,6,1,3748833326182,0,3,55,20454355728,47,31563432863022,31,-12959014259322,77,4,1,3200566012131,0,1,13,6328717990876,79,5,1,5267390262413,0,2,77,-10334121251410,15,7910897488595] ++ ([95,6,1,6818118576,0,2,79,31563432863022,31,9493076986314,111,6,1,7427225972300,0,2,79,-12959014259322,47,9493076986314,127,7,1,2166653828463,0,3,111,36824005006859,95,-15118849969209,63,11075256484033,171,5,1,6846160700844,0,1,43,10833269142315,175,6,1,6842751641556,0,2,171,20454355728] ++ [47,12999922970778,191,7,1,1582179497719,0,2,175,36824005006859,63,15166576799241,239,7,1,5260572143837,0,2,175,11075256484033,111,15166576799241,255,8,1,0,0,3,239,42084577150696,191,12657435981752,127,17333230627704])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239,255],28,255,-41785233954327,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4792972687714,0,26576545943615,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4789563628426,0,26573136884327,[(0, 3409059288)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239,255]⟩] [⟨2,4789563628426,0,28643370193897,[(0, 3409059288)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6856387878708,0,32777018694461,[(2, -4133648500564),(1, -4133648500564)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4786154569138,0,26566318765751,[(1, 6818118576)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6852978819420,0,32766791516597,[(5, -6200472750846),(3, 10227177864)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4786154569138,0,29753248540730,[(1, 6818118576)],[9,11,13,15,31,43,47,63,77,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6852978819420,0,38023954601146,[(9, -6200472750846),(3, 10227177864)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4782745509850,0,29743021362866,[(9, 10227177864),(5, 10227177864)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6849569760132,0,38010318363994,[(13, -8267297001128),(11, 13636237152),(7, 13636237152)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1592406675583,0,11724502941249,[(7, 21042288575348)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1588997616295,0,11707457644809,[(23, 17045296440),(15, 26302860719185)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,9016223588595,0,54160964093058,[(3, -6479507129661)],[35,39,43,47,55,63,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,9012814529307,0,54147327855906,[(35, 13636237152),(7, -8639342839548)],[39,47,55,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,9012814529307,0,59404490940455,[(35, 13636237152),(11, -8639342839548)],[43,47,63,111,127,171,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,9009405470019,0,59387445644015,[(43, 17045296440),(39, 17045296440),(15, -10799178549435)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3752242385470,0,27844467136721,[(39, 26302860719185),(23, -10799178549435)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3748833326182,0,27824012780993,[(55, 20454355728),(47, 31563432863022),(31, -12959014259322)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨18,3200566012131,0,23443692270107,[(13, 6328717990876)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5267390262413,0,33777813521517,[(77, -10334121251410),(15, 7910897488595)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6818118576,0,2214380658495,[(79, 31563432863022),(31, 9493076986314)],[95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7427225972300,0,54157235634563,[(79, -12959014259322),(47, 9493076986314)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2166653828463,0,17333230627704,[(111, 36824005006859),(95, -15118849969209),(63, 11075256484033)],[127,255]⟩])) (HAppend.hAppend (List.replicate 43 (default : Site)) (HAppend.hAppend [⟨23,6846160700844,0,49501895344339,[(43, 10833269142315)],[171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6842751641556,0,49481440988611,[(171, 20454355728),(47, 12999922970778)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1582179497719,0,12657435981752,[(175, 36824005006859),(63, 15166576799241)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,5260572143837,0,42084577150696,[(175, 11075256484033),(111, 15166576799241)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 42084577150696),(191, 12657435981752),(127, 17333230627704)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(27, 197, 500108655623612),(26, 51, -1682747897430131),(25, 60, -655497389975933),(24, 23, -988910091341942),(23, 5, -216300343346080),(22, 86, -1558063484543484),(21, 28, -1373232855599696),(20, 21, -233488654328007),(19, 10, -407807465511622),(18, 2, -70872123215446),(17, 37, -1074702755363665),(16, 8, -248009027346778),(15, 18, -1006710633248506),(14, 5, -270466689057655),(13, 5, -270466689057655),(12, 2, -104789961050528),(11, 11, -245739364296059),(10, 3, -76659106236743),(9, 8, -379554279702116),(8, 2, -83529559197198),(7, 3, -139785971962787),(6, 1, -41775006776463),(5, 3, -139785971962787),(4, 1, -41775006776463),(3, 2, -91830946791206),(2, 1, -41781824895039),(1, 1, -41781824895039),(0, 1, -41785233954327)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,14,[]⟩,⟨7,11,[]⟩,⟨9,10,[]⟩,⟨11,7,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,18,[15]⟩,⟨31,8,[5]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,4,[1]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04365

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04365

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04365

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04365

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04365

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04365

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04365

namespace NOTTKernel.R04365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04365
