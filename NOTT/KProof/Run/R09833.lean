import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30066645116637,[],[[579440581278600000,3,1,2,1],[77084663712480000,7,5,6],[58027364523660000000,1,7],[1914060558459000000000,5,6,7],[292955381490600000,16],[83306395800000000,1,0],[83306395800000000,1,1],[83306395800000000,1,2],[83306395800000000,1,3],[83306395800000000,1,4],[83306395800000000,1,5],[83306395800000000,1,6]]⟩
def wire : List Int := (([8,7,-23348280152482,21,0,0,0,5062864038243,0,0,1,1,0,5060087158383,0,1,0,2776879860,2,1,0,19438159019,0,1,0,5043425879224,3,2,1,16661279159,0,2,2,5553759720,1,10086851758448,5,2,1,6988778882785,0,1,1,-3857383448804,7,3,1,1945353003561] ++ [0,2,5,15130277637672,3,-5786075173206,13,3,1,8262668627936,0,1,5,-3821669235453,15,4,1,3219242748712,0,2,13,20173703516896,7,-5095558980604,19,3,1,13884399299,0,1,3,8330639580,23,4,1,1942576123701,0,2,19,-7714766897608,7,11107519440,31,5,1,3216465868852,0,2]) ++ ([23,-6369448725755,15,13884399300,45,4,1,5051756518803,0,1,13,12843648436532,47,5,1,8330639579,0,2,45,25217129396120,15,16054560545665,63,6,1,5553759719,0,2,47,16661279160,31,19265472654798,77,4,1,9553340166186,0,1,13,-5162686153000,79,5,1,4509914286962,0,2,77,25217129396120] ++ ([15,-6453357691250,95,6,1,4507137407102,0,2,79,16661279160,31,-7744029229500,109,5,1,6342428057053,0,2,77,16054560545665,45,-6453357691250,111,6,1,1299002177829,0,3,109,30260555275344,79,19265472654798,47,-7744029229500,127,7,1,1296225297969,0,3,111,19438159020,95,22476384763931,63,-9034700767750,255,8] ++ [1,0,0,1,127,10369802383752])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,255],21,255,-23348280152482,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5062864038243,0,11573668925961,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,255]⟩] [⟨1,5060087158383,0,16611541045465,[(0, 2776879860)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,255]⟩]) (HAppend.hAppend [⟨2,19438159019,0,6530243046737,[(0, 5043425879224)],[2,3,7,15,19,23,31,47,63,79,95,111,127,255]⟩] [⟨3,16661279159,0,6524689287017,[(2, 5553759720),(1, 10086851758448)],[3,7,15,19,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6988778882785,0,27441042097895,[(1, -3857383448804)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1945353003561,0,12310764460223,[(5, 15130277637672),(3, -5786075173206)],[7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,8262668627936,0,37580026957723,[(5, -3821669235453)],[13,15,31,45,47,63,77,79,95,109,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3219242748712,0,17406323440827,[(13, 20173703516896),(7, -5095558980604)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,13884399299,0,6516358647437,[(3, 8330639580)],[19,23,31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,1942576123701,0,14231125545045,[(19, -7714766897608),(7, 11107519440)],[23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3216465868852,0,20600574270800,[(23, -6369448725755),(15, 13884399300)],[31,63,95,127,255]⟩] (List.replicate 13 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5051756518803,0,26568892291282,[(13, 12843648436532)],[45,47,63,109,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,8330639579,0,1351762895162,[(45, 25217129396120),(15, 16054560545665)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5553759719,0,1335101616002,[(47, 16661279160),(31, 19265472654798)],[63,127,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨14,9553340166186,0,54871842593690,[(13, -5162686153000)],[77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4509914286962,0,29654713197570,[(77, 25217129396120),(15, -6453357691250)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4507137407102,0,32846187147683,[(79, 16661279160),(31, -7744029229500)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨17,6342428057053,0,40649795818116,[(77, 16054560545665),(45, -6453357691250)],[109,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1299002177829,0,10389240542772,[(109, 30260555275344),(79, 19265472654798),(47, -7744029229500)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1296225297969,0,10369802383752,[(111, 19438159020),(95, 22476384763931),(63, -9034700767750)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 10369802383752)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127]⟩
def initial : Sparse.Cells := [(20, 40, 93466470897011),(19, 40, -321325624453069),(18, 12, -54848180198305),(17, 2, -44766946775811),(16, 14, -403008901302706),(15, 5, -118123784318432),(14, 1, -36187242109879),(13, 14, -51885376806832),(12, 5, -10085776781240),(11, 1, -18180907520347),(10, 9, -215272160314574),(9, 5, -102140213443326),(8, 2, -31541290748552),(7, 4, -81340240839673),(6, 1, -31024555956879),(5, 3, -55202711457878),(4, 1, -27202886721426),(3, 2, -31557952027712),(2, 1, -18304854273258),(1, 1, -23345503272622),(0, 1, -23348280152482)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,39,[]⟩,⟨5,3,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,6,[]⟩,⟨19,11,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,3,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def batchB016 : List Choice := [⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R09833

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09833

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09833

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09833

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09833

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09833

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R09833

namespace NOTTKernel.R09833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09833
