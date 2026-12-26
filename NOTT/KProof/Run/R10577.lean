import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038342942136,[],[[26805606969460000,7,4,5],[36597196515270000,7,5,6],[1283593605908000000000,5,6,8],[11880630228095000000,32,8,200,1849,9245,3],[42603269040000000,1,0],[42603269040000000,1,1],[42603269040000000,1,2],[42603269040000000,1,3],[42603269040000000,1,4],[42603269040000000,1,5],[42603269040000000,1,6],[42603269040000000,1,7],[42603269040000000,1,8]]⟩
def wire : List Int := (([9,7,-20098882015678,24,0,0,0,2414468987753,0,0,1,1,0,2410208660849,0,1,0,4260326904,2,1,0,2410208660849,0,1,0,4260326904,3,2,1,2405948333945,0,2,2,8520653808,1,8520653808,5,2,1,2405948333945,0,1,1,8520653808,7,3,1,2401688007041] ++ [0,2,5,12780980712,3,12780980712,15,4,1,5256897966659,0,1,7,-11420839838472,31,5,1,1905823581584,0,1,15,16755371925375,47,5,1,3363855365787,0,1,15,9465213004360,63,6,1,12780980712,0,2,47,20106446310450,31,11358255605232,79,5,1,6345170079466,0,1,15,-5441360564035]) ++ ([95,6,1,2994095694391,0,2,79,20106446310450,31,-6529632676842,111,6,1,4452127478594,0,2,79,11358255605232,47,-6529632676842,127,7,1,1101053093519,0,3,111,23457520695525,95,13251298206104,63,-7617904789649,159,6,1,1901563254680,0,1,31,25561961424,191,7,1,8520653808,0,2,159,13251298206104] ++ ([63,29822288328,223,7,1,2989835367487,0,2,159,-7617904789649,95,29822288328,255,8,1,1096792766615,0,3,223,15144340806976,191,-8706176902456,127,34082615232,335,6,1,5248377312851,0,1,79,6580756599690,351,7,1,1897302927776,0,2,335,23457520695525,95,7677549366305,367,7,1,3355334711979,0,2] ++ [335,13251298206104,111,7677549366305,383,8,1,4260326904,0,3,367,26808595080600,351,15144340806976,127,8774342132920,479,8,1,1893042600872,0,2,351,34082615232,223,8774342132920,511,9,1,0,0,3,479,17037383407848,383,38342942136,255,9871134899535])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511],24,511,-20098882015678,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2414468987753,0,17913129938966,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] [⟨1,2410208660849,0,17908869612062,[(0, 4260326904)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend [⟨2,2410208660849,0,17908869612062,[(0, 4260326904)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨3,2405948333945,0,17900348958254,[(2, 8520653808),(1, 8520653808)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2405948333945,0,17900348958254,[(1, 8520653808)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2401688007041,0,17887567977542,[(5, 12780980712),(3, 12780980712)],[7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5256897966659,0,29308407816014,[(7, -11420839838472)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1905823581584,0,12553035890639,[(15, 16755371925375)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,3363855365787,0,21301226595857,[(15, 9465213004360)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,12780980712,0,1194780285407,[(47, 20106446310450),(31, 11358255605232)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6345170079466,0,42170429591610,[(15, -5441360564035)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,2994095694391,0,22063983281160,[(79, 20106446310450),(31, -6529632676842)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4452127478594,0,32270205770581,[(79, 11358255605232),(47, -6529632676842)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1101053093519,0,8812685075056,[(111, 23457520695525),(95, 13251298206104),(63, -7617904789649)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1901563254680,0,14416256203183,[(31, 25561961424)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,8520653808,0,1164957997079,[(159, 13251298206104),(63, 29822288328)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2989835367487,0,25015475706511,[(159, -7617904789649),(95, 29822288328)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,1096792766615,0,9871134899535,[(223, 15144340806976),(191, -8706176902456),(127, 34082615232)],[255,511]⟩] (List.replicate 79 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5248377312851,0,38640204444637,[(79, 6580756599690)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1897302927776,0,15182683749112,[(335, 23457520695525),(95, 7677549366305)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3355334711979,0,26846938022736,[(335, 13251298206104),(111, 7677549366305)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,4260326904,0,38342942136,[(367, 26808595080600),(351, 15144340806976),(127, 8774342132920)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,1893042600872,0,17037383407848,[(351, 34082615232),(223, 8774342132920)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 17037383407848),(383, 38342942136),(255, 9871134899535)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(23, 90, 372813902562420),(22, 18, -190750037953224),(21, 36, 160879397947194),(20, 9, -167652634005282),(19, 9, -88918917658320),(18, 3, -91064291571213),(17, 36, -260729561072970),(16, 9, -181106943028272),(15, 9, -20115948489606),(14, 3, -44139678017781),(13, 18, -118063631769948),(12, 6, -162407533250211),(11, 6, -114292484371512),(10, 3, -110806561370283),(9, 6, -15909098820105),(8, 3, -66086840665098),(7, 3, -44216363902053),(6, 3, -94482479678178),(5, 3, -60219960162762),(4, 1, -20086101034966),(3, 2, -40172202069932),(2, 1, -20094621688774),(1, 1, -20094621688774),(0, 1, -20098882015678)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,6,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10577

namespace NOTTKernel.R10577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10577

namespace NOTTKernel.R10577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10577

namespace NOTTKernel.R10577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10577

namespace NOTTKernel.R10577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10577

namespace NOTTKernel.R10577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10577

namespace NOTTKernel.R10577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10577
