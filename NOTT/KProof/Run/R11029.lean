import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,95],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215871656121660201159288,[],[[46368970678887562295806300000,3,5,6,5],[618271825006100000,24,7,1214711769170000,9492800247880647],[1449858689575251449110000000,1,0],[1449858689575251449110000000,1,1],[1449858689575251449110000000,1,2],[1449858689575251449110000000,1,3],[1449858689575251449110000000,1,4],[1449858689575251449110000000,1,5],[1449858689575251449110000000,1,6],[1449858689575251449110000000,1,7]]⟩
def wire : List Int := (([8,0,-46687310042161,16,0,0,1,6192266909924,0,0,1,1,1,6191073327441,0,1,0,1193582483,3,2,1,6189879744958,0,1,1,2387164966,7,3,1,6543693365220,0,1,3,-1061440860786,11,3,1,6188686162475,0,1,3,3580747449,15,4,1,6542499782737,0,2] ++ [11,-1415254481048,7,4774329932,23,4,1,6542499782737,0,1,7,4774329932,31,5,1,6541306200254,0,2,23,5967912415,15,5967912415,39,4,1,2370210830054,0,1,7,16693930140664,47,5,1,2369017247571,0,2,39,5967912415,15,20867412675830,55,5,1,2369017247571,0,2,39,5967912415]) ++ ([23,20867412675830,63,6,1,2367823665088,0,3,55,7161494898,47,7161494898,31,25040895210996,95,6,1,10357394367710,0,1,31,-22896529004736,127,7,1,6183911832544,0,2,95,29214377746162,63,-26712617172192,223,7,1,4173482535166,0,1,95,43287382827808,255,8,1,0,0,2,223,33387860281328] ++ [127,49471294660352]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,223,255],16,255,-46687310042161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6192266909924,0,38407876922800,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,6191073327441,0,38406683340317,[(0, 1193582483)],[1,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,6189879744958,0,38404296175351,[(1, 2387164966)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨3,6543693365220,0,39465737036137,[(3, -1061440860786)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨4,6188686162475,0,42217997177840,[(3, 3580747449)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨5,6542499782737,0,43633251658888,[(11, -1415254481048),(7, 4774329932)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6542499782737,0,43633251658888,[(7, 4774329932)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6541306200254,0,47799572699156,[(23, 5967912415),(15, 5967912415)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2370210830054,0,22771806895473,[(7, 16693930140664)],[39,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,2369017247571,0,22765838983058,[(39, 5967912415),(15, 20867412675830)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2369017247571,0,22765838983058,[(39, 5967912415),(23, 20867412675830)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2367823665088,0,22758677488160,[(55, 7161494898),(47, 7161494898),(31, 25040895210996)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,10357394367710,0,76675243109136,[(31, -22896529004736)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6183911832544,0,49471294660352,[(95, 29214377746162),(63, -26712617172192)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨14,4173482535166,0,33387860281328,[(95, 43287382827808)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 33387860281328),(127, 49471294660352)],[255]⟩])))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(15, 14, 12192111847907),(14, 3, -82385729472982),(13, 11, -549769980786967),(12, 3, -212247877956406),(11, 8, -211464298691511),(10, 2, -57918255252155),(9, 3, -85146245604636),(8, 1, -31051240014834),(7, 3, -143558290942198),(6, 1, -47740395825566),(5, 2, -95835798853877),(4, 1, -46680148547263),(3, 1, -47745170155498),(2, 1, -46683729294712),(1, 1, -46686116459678),(0, 1, -46687310042161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,10,[]⟩,⟨1,9,[]⟩,⟨3,8,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11029

namespace NOTTKernel.R11029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11029

namespace NOTTKernel.R11029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11029

namespace NOTTKernel.R11029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11029

namespace NOTTKernel.R11029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11029

namespace NOTTKernel.R11029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11029

namespace NOTTKernel.R11029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,95],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11029
