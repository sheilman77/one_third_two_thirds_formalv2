import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061623650817,[],[[50000000000000000,7,5,6],[1250660000000000000000,5,6,8],[18746700000000000000,32,8,200,1849,9245,3],[68470723130000000,1,0],[68470723130000000,1,1],[68470723130000000,1,2],[68470723130000000,1,3],[68470723130000000,1,4],[68470723130000000,1,5],[68470723130000000,1,6],[68470723130000000,1,7],[68470723130000000,1,8]]⟩
def wire : List Int := (([9,7,-32347324729258,20,0,0,0,3810963650817,0,0,1,1,0,3804116578504,0,1,0,6847072313,2,1,0,3804116578504,0,1,0,6847072313,3,2,1,3797269506191,0,2,2,13694144626,1,13694144626,5,2,1,3797269506191,0,1,1,13694144626,7,3,1,6283832433878] ++ [0,2,5,-7459688783061,3,-7459688783061,15,4,1,6276985361565,0,1,7,27388289252,23,4,1,6276985361565,0,1,7,27388289252,31,5,1,6270138289252,0,2,23,34235361565,15,34235361565,47,5,1,27388289252,0,1,15,31247985361565,63,6,1,20541216939,0,2,47,41082433878]) ++ ([31,37497582433878,71,4,1,8775665361565,0,1,7,-9967331710748,79,5,1,8768818289252,0,2,71,34235361565,15,-12459164638435,87,5,1,8768818289252,0,2,71,34235361565,23,-12459164638435,95,6,1,8761971216939,0,3,87,41082433878,79,41082433878,31,-14950997566122,111,6,1,2519221216939,0,2] ++ [79,37497582433878,47,-14950997566122,127,7,1,2512374144626,0,3,111,47929506191,95,43747179506191,63,-17442830493809,191,7,1,13694144626,0,1,63,47929506191,255,8,1,2505527072313,0,2,191,-19934663421496,127,54776578504,511,9,1,0,0,1,255,22549743650817]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,511],20,511,-32347324729258,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3810963650817,0,26540318254085,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩] [⟨1,3804116578504,0,26533471181772,[(0, 6847072313)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,3804116578504,0,26533471181772,[(0, 6847072313)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩] [⟨3,3797269506191,0,26519777037146,[(2, 13694144626),(1, 13694144626)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3797269506191,0,26519777037146,[(1, 13694144626)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6283832433878,0,33979465820207,[(5, -7459688783061),(3, -7459688783061)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6276985361565,0,33952077530955,[(7, 27388289252)],[15,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6276985361565,0,40194827530955,[(7, 27388289252)],[23,31,63,87,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6270138289252,0,40160592169390,[(23, 34235361565),(15, 34235361565)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,27388289252,0,2704092169390,[(15, 31247985361565)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,20541216939,0,2663009735512,[(47, 41082433878),(31, 37497582433878)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,8775665361565,0,60184267530955,[(7, -9967331710748)],[71,79,87,95,111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,8768818289252,0,60150032169390,[(71, 34235361565),(15, -12459164638435)],[79,95,111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,8768818289252,0,66392782169390,[(71, 34235361565),(23, -12459164638435)],[87,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,8761971216939,0,66351699735512,[(87, 41082433878),(79, 41082433878),(31, -14950997566122)],[95,127,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2519221216939,0,22652449735512,[(79, 37497582433878),(47, -14950997566122)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,2512374144626,0,22604520229321,[(111, 47929506191),(95, 43747179506191),(63, -17442830493809)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,13694144626,0,2615080229321,[(63, 47929506191)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,2505527072313,0,22549743650817,[(191, -19934663421496),(127, 54776578504)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 22549743650817)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255]⟩
def initial : Sparse.Cells := [(19, 45, 300674408617215),(18, 45, -714064055669550),(17, 9, -38342280340446),(16, 36, -498281761361784),(15, 9, -151214245896165),(14, 18, -939188991792330),(13, 6, -305813451867378),(12, 6, -305813451867378),(11, 3, -149261412018384),(10, 9, -38773645896165),(9, 3, -25533295933689),(8, 6, -238349091867378),(7, 3, -119277252018384),(6, 3, -119277252018384),(5, 3, -119359416886140),(4, 1, -32326783512319),(3, 2, -64653567024638),(2, 1, -32340477656945),(1, 1, -32340477656945),(0, 1, -32347324729258)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,9,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10237

namespace NOTTKernel.R10237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10237

namespace NOTTKernel.R10237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10237

namespace NOTTKernel.R10237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10237

namespace NOTTKernel.R10237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10237

namespace NOTTKernel.R10237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10237

namespace NOTTKernel.R10237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10237
