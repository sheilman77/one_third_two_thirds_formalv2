import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077181541896,[],[[35294948116430000,7,5,6],[25096476927370000000,1,7],[2500000000000000000000,5,6,7],[1470505188357000,28,4,6,3],[96476927370000000,1,0],[96476927370000000,1,1],[96476927370000000,1,2],[96476927370000000,1,3],[96476927370000000,1,4],[96476927370000000,1,5],[96476927370000000,1,6]]⟩
def wire : List Int := (([8,7,-19934587499792,23,0,0,0,2577181541895,0,0,1,1,0,2567533849158,0,1,0,9647692737,2,1,0,2567533849158,0,1,0,9647692737,3,2,1,2557886156421,0,2,2,19295385474,1,19295385474,5,2,1,2557886156421,0,1,1,19295385474,7,3,1,5925494399118] ++ [0,2,5,-10102824728091,3,-10102824728091,15,4,1,5915846706381,0,1,7,38590770948,23,4,1,4445341518024,0,1,7,5920611524376,31,5,1,4435693825287,0,2,23,48238463685,15,7400764405470,47,5,1,1499448266568,0,1,15,22081992199065,63,6,1,19295385474,0,2,47,8880917286564]) ++ ([31,26498390638878,71,4,1,5915846706381,0,1,7,38590770948,79,5,1,5906199013644,0,2,71,48238463685,15,48238463685,87,5,1,4435693825287,0,2,71,7400764405470,23,48238463685,95,6,1,4426046132550,0,3,87,57886156422,79,8880917286564,31,57886156422,111,6,1,1489800573831,0,2] ++ ([79,26498390638878,47,57886156422,127,7,1,9647692737,0,3,111,10361070167658,95,30914789078691,63,67533849159,199,5,1,5906199013644,0,1,71,48238463685,207,6,1,5896551320907,0,2,199,57886156422,79,57886156422,215,6,1,4426046132550,0,2,199,8880917286564,87,57886156422,223,7,1,4416398439813] ++ [0,3,215,67533849159,207,10361070167658,95,67533849159,239,7,1,1480152881094,0,2,207,30914789078691,111,67533849159,255,8,1,0,0,3,239,11841223048752,223,35331187518504,127,77181541896])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255],23,255,-19934587499792,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2577181541895,0,21072333997752,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] [⟨1,2567533849158,0,21062686305015,[(0, 9647692737)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,2567533849158,0,21062686305015,[(0, 9647692737)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,2557886156421,0,21043390919541,[(2, 19295385474),(1, 19295385474)],[3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2557886156421,0,21043390919541,[(1, 19295385474)],[5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5925494399118,0,31146215647632,[(5, -10102824728091),(3, -10102824728091)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5915846706381,0,31107624876684,[(7, 38590770948)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4445341518024,0,26691344493618,[(7, 5920611524376)],[23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4435693825287,0,26643106029933,[(23, 48238463685),(15, 7400764405470)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1499448266568,0,9025632677619,[(15, 22081992199065)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,19295385474,0,144715391055,[(47, 8880917286564),(31, 26498390638878)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5915846706381,0,36984880812117,[(7, 38590770948)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5906199013644,0,36936642348432,[(71, 48238463685),(15, 48238463685)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4435693825287,0,31049856777009,[(71, 7400764405470),(23, 48238463685)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4426046132550,0,30991970620587,[(87, 57886156422),(79, 8880917286564),(31, 57886156422)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1489800573831,0,10438251709554,[(79, 26498390638878),(47, 57886156422)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,9647692737,0,77181541896,[(111, 10361070167658),(95, 30914789078691),(63, 67533849159)],[127,255]⟩] (List.replicate 71 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5906199013644,0,42813898283865,[(71, 48238463685)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5896551320907,0,42756012127443,[(199, 57886156422),(79, 57886156422)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4426046132550,0,35398721367663,[(199, 8880917286564),(87, 57886156422)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4416398439813,0,35331187518504,[(215, 67533849159),(207, 10361070167658),(95, 67533849159)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1480152881094,0,11841223048752,[(207, 30914789078691),(111, 67533849159)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 11841223048752),(223, 35331187518504),(127, 77181541896)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(22, 90, 895612319290080),(21, 18, -33962373203580),(20, 36, -781503889445802),(19, 9, -202601050351488),(18, 9, -268773783827553),(17, 3, -89764919745117),(16, 36, 223235280887526),(15, 9, -44029495726677),(14, 18, -405202100702976),(13, 6, -139826199404595),(12, 6, -179529839490234),(11, 3, -89909635136172),(10, 9, 22143237749388),(9, 3, -23663658538977),(8, 6, -139826199404595),(7, 3, -72263572875888),(6, 3, -89909635136172),(5, 3, -90025407449016),(4, 1, -19905644421581),(3, 2, -39811288843162),(2, 1, -19924939807055),(1, 1, -19924939807055),(0, 1, -19934587499792)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10238

namespace NOTTKernel.R10238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10238

namespace NOTTKernel.R10238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10238

namespace NOTTKernel.R10238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10238

namespace NOTTKernel.R10238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10238

namespace NOTTKernel.R10238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10238

namespace NOTTKernel.R10238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10238
