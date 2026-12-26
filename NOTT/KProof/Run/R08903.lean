import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030783968388,[],[[19108676918530000,7,6,7],[1910867691853000000000,5,7,8],[3089132308147000,28,5,7,5],[30891323081470000000,32,8,100,997,9970,5],[34204409320000000,1,0],[34204409320000000,1,1],[34204409320000000,1,2],[34204409320000000,1,3],[34204409320000000,1,4],[34204409320000000,1,5],[34204409320000000,1,6],[34204409320000000,1,7],[34204409320000000,1,8]]⟩
def wire : List Int := (([9,7,-26142399641966,24,0,0,0,3119916276534,0,0,1,1,0,3116495835602,0,1,0,3420440932,2,1,0,3116495835602,0,1,0,3420440932,3,2,1,3113075394670,0,2,2,6840881864,1,6840881864,5,2,1,3113075394670,0,1,1,6840881864,7,3,1,3109654953738] ++ [0,2,5,10261322796,3,10261322796,11,3,1,3109654953738,0,1,3,10261322796,15,4,1,3106234512806,0,2,11,13681763728,7,13681763728,21,3,1,3109654953738,0,1,5,10261322796,23,4,1,3106234512806,0,2,21,13681763728,7,13681763728,31,5,1,5488627928538,0,2]) ++ ([23,-11911967078660,15,-11911967078660,43,4,1,17102204659,0,1,11,12370210996316,47,5,1,13681763727,0,2,43,17102204660,15,15462763745395,63,6,1,2396075179459,0,2,47,-14294360494392,31,18555316494474,95,6,1,3099393630943,0,1,31,14335405785570,127,7,1,6840881864,0,2,95,21647869243553] ++ ([63,16724640083165,159,6,1,6663472103900,0,1,31,-7049065052172,191,7,1,3570919354821,0,2,159,21647869243553,63,-8223909227534,223,7,1,4274237806305,0,2,159,16724640083165,95,-8223909227534,255,8,1,1181685057226,0,3,223,24740421992632,191,19113874380760,127,-9398753402896,415,7,1,5481787046674,0,1] ++ [159,8271795400582,447,8,1,2389234297595,0,2,415,24740421992632,191,9453480457808,479,8,1,3092552749079,0,2,415,19113874380760,223,9453480457808,511,9,1,0,0,3,479,27832974741711,447,21503108678355,255,10635165515034])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,415,447,479,511],24,511,-26142399641966,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3119916276534,0,16074527547479,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨1,3116495835602,0,16071107106547,[(0, 3420440932)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3116495835602,0,16071107106547,[(0, 3420440932)],[2,3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,3113075394670,0,16064266224683,[(2, 6840881864),(1, 6840881864)],[3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3113075394670,0,19153398532830,[(1, 6840881864)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3109654953738,0,19143137210034,[(5, 10261322796),(3, 10261322796)],[7,15,23,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3109654953738,0,16054004901887,[(3, 10261322796)],[11,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3106234512806,0,19129455446306,[(11, 13681763728),(7, 13681763728)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,3109654953738,0,24618083374845,[(5, 10261322796)],[21,23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3106234512806,0,24604401611117,[(21, 13681763728),(7, 13681763728)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5488627928538,0,36516368689777,[(23, -11911967078660),(15, -11911967078660)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,17102204659,0,3683793905571,[(11, 12370210996316)],[43,47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,13681763727,0,3666691700911,[(43, 17102204660),(15, 15462763745395)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2396075179459,0,17961052195303,[(47, -14294360494392),(31, 18555316494474)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,3099393630943,0,22884281355691,[(31, 14335405785570)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6840881864,0,1236412112138,[(95, 21647869243553),(63, 16724640083165)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6663472103900,0,51396909139347,[(31, -7049065052172)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,3570919354821,0,29749039895794,[(159, 21647869243553),(63, -8223909227534)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4274237806305,0,35375587507666,[(159, 16724640083165),(95, -8223909227534)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1181685057226,0,10635165515034,[(223, 24740421992632),(191, 19113874380760),(127, -9398753402896)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨20,5481787046674,0,46243530670987,[(159, 8271795400582)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,2389234297595,0,21503108678355,[(415, 24740421992632),(191, 9453480457808)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,3092552749079,0,27832974741711,[(415, 19113874380760),(223, 9453480457808)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 27832974741711),(447, 21503108678355),(255, 10635165515034)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(23, 129, 444960337369611),(22, 27, -531268647300927),(21, 34, -570491269846328),(20, 9, -331176887666064),(19, 68, -659067013595713),(18, 18, -542279277302247),(17, 25, -698315191559152),(16, 9, -405623046271302),(15, 25, -106678165048290),(14, 9, -213162808731624),(13, 16, -355940420839283),(12, 7, -80696285027051),(11, 2, -27503332000116),(10, 9, -342181460801754),(9, 4, -104432780930584),(8, 1, -26121876996374),(7, 5, -130540976163230),(6, 2, -52243753992748),(5, 3, -78365630989122),(4, 1, -26132138319170),(3, 2, -52264276638340),(2, 1, -26138979201034),(1, 1, -26138979201034),(0, 1, -26142399641966)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,37,[]⟩,⟨5,19,[]⟩,⟨7,16,[]⟩]
def batchB003 : List Choice := [⟨11,30,[]⟩,⟨15,11,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨43,22,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def batchB019 : List Choice := [⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB019))⟩
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB019))
end NOTTKernel.R08903

namespace NOTTKernel.R08903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08903
