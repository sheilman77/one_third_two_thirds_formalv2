import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029559430476,[],[[421763603537500000,4,6,7],[289118198231250000000,26,8,20,177],[32843811640000000,1,0],[32843811640000000,1,1],[32843811640000000,1,2],[32843811640000000,1,3],[32843811640000000,1,4],[32843811640000000,1,5],[32843811640000000,1,6],[32843811640000000,1,7],[32843811640000000,1,8]]⟩
def wire : List Int := (([9,1,-49721680420631,22,0,0,0,5811923395099,0,0,1,1,1,5808639013935,0,1,0,3284381164,2,1,1,5808639013935,0,1,0,3284381164,3,2,1,5805354632771,0,2,2,6568762328,1,6568762328,5,2,1,5805354632771,0,1,1,6568762328,7,3,1,5802070251607] ++ [0,2,5,9853143492,3,9853143492,11,3,1,5802070251607,0,1,3,9853143492,15,4,1,5798785870443,0,2,11,13137524656,7,13137524656,21,3,1,6109114154983,0,1,5,-911278566636,23,4,1,6105829773819,0,2,21,13137524656,7,-1215038088848,31,5,1,6102545392655,0,2]) ++ ([23,16421905820,15,-1518797611060,47,5,1,6102545392655,0,1,15,-1518797611060,63,6,1,6406304914867,0,2,47,-1822557133272,31,-1822557133272,85,4,1,1581149835069,0,1,21,18111857279656,87,5,1,1577865453905,0,2,85,16421905820,23,22639821599570,95,6,1,1574581072741,0,2,87,19706286984] ++ ([31,27167785919484,127,7,1,1878340594953,0,2,95,-2126316655484,63,31695750239398,175,6,1,10009853143491,0,1,47,-23443846505016,191,7,1,10313612665703,0,2,175,-2126316655484,63,-27351154255852,255,8,1,5785648345789,0,2,191,36223714559312,127,-31258462006688,447,8,1,4527964319914,0,1,191,46285186766312] ++ [511,9,1,0,0,2,447,40751678879226,255,52070835112101])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511],22,511,-49721680420631,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5811923395099,0,35932616499245,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511]⟩] [⟨1,5808639013935,0,35929332118081,[(0, 3284381164)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5808639013935,0,40146968153455,[(0, 3284381164)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] (HAppend.hAppend [⟨3,5805354632771,0,40140399391127,[(2, 6568762328),(1, 6568762328)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5805354632771,0,35922763355753,[(1, 6568762328)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5802070251607,0,40130546247635,[(5, 9853143492),(3, 9853143492)],[7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5802070251607,0,44348182283009,[(3, 9853143492)],[11,15,31,47,63,95,127,175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5798785870443,0,44335044758353,[(11, 13137524656),(7, 13137524656)],[15,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6109114154983,0,36834041922389,[(5, -911278566636)],[21,23,31,63,85,87,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6105829773819,0,41345584336483,[(21, 13137524656),(7, -1215038088848)],[23,31,63,87,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6102545392655,0,45853842369413,[(23, 16421905820),(15, -1518797611060)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6102545392655,0,50685566211539,[(15, -1518797611060)],[47,63,127,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6406304914867,0,52508123344811,[(47, -1822557133272),(31, -1822557133272)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨13,1581149835069,0,18722184642733,[(21, 18111857279656)],[85,87,95,127,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1577865453905,0,18705762736913,[(85, 16421905820),(23, 22639821599570)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1574581072741,0,18686056449929,[(87, 19706286984),(31, 27167785919484)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1878340594953,0,20812373105413,[(95, -2126316655484),(63, 31695750239398)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,10009853143491,0,84910548990054,[(47, -23443846505016)],[175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,10313612665703,0,87036865645538,[(175, -2126316655484),(63, -27351154255852)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5785648345789,0,52070835112101,[(191, 36223714559312),(127, -31258462006688)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨20,4527964319914,0,40751678879226,[(191, 46285186766312)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 40751678879226),(255, 52070835112101)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(21, 66, 211721307890211),(20, 19, -628274057354397),(19, 47, -2381615783729433),(18, 19, -1507692605914325),(17, 5, -373257403625335),(16, 28, -686936818254772),(15, 14, -360021428999926),(14, 5, -145296545246623),(13, 1, -32511248564119),(12, 14, -740887459429642),(11, 5, -256038171100255),(10, 9, -459333488463579),(9, 4, -203361004986604),(8, 1, -50623105843775),(7, 5, -248444183044955),(6, 2, -99403948267294),(5, 3, -149105922400941),(4, 1, -49711827277139),(3, 2, -99423654554278),(2, 1, -49718396039467),(1, 1, -49718396039467),(0, 1, -49721680420631)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,15,[]⟩,⟨7,6,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨21,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨85,13,[]⟩,⟨87,8,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07198

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07198

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07198

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07198

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07198

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07198

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07198

namespace NOTTKernel.R07198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07198
