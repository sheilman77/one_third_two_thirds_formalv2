import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048807494693,[],[[49276093273440000,7,5,6],[1502044002780000000,1,7],[27621254397350000000,1,8],[2170906942574000000000,5,6,8],[54230549660000000,1,0],[54230549660000000,1,1],[54230549660000000,1,2],[54230549660000000,1,3],[54230549660000000,1,4],[54230549660000000,1,5],[54230549660000000,1,6]]⟩
def wire : List Int := (([9,7,-28583372727226,28,0,0,0,2950291224774,0,0,1,1,0,2944868169808,0,1,0,5423054966,2,1,0,2944868169808,0,1,0,5423054966,3,2,1,2939445114842,0,2,2,10846109932,1,10846109932,5,2,1,6335109355728,0,1,1,-6780482371840,7,3,1,6329686300762] ++ ([0,2,5,16269164898,3,-10170723557760,11,3,1,2934022059876,0,1,3,16269164898,15,4,1,6324263245796,0,2,11,-13560964743680,7,21692219864,21,3,1,6329686300762,0,1,5,16269164898,23,4,1,6324263245796,0,2,21,21692219864,7,21692219864,31,5,1,6318840190830,0,2] ++ [23,27115274830,15,27115274830,47,5,1,166473565175,0,1,15,30788948403105,63,6,1,161050510209,0,2,47,32538329796,31,36946738083726,69,3,1,6915481742958,0,1,5,-1741117161690,71,4,1,6910058687992,0,2,69,21692219864,7,-2321489548920,79,5,1,6904635633026,0,2,71,27115274830])) ++ ([15,-2901861936150,85,4,1,6910058687992,0,2,69,21692219864,21,-2321489548920,87,5,1,6904635633026,0,3,85,27115274830,71,27115274830,23,-2901861936150,95,6,1,6899212578060,0,3,87,32538329796,79,32538329796,31,-3482234323380,111,6,1,746845952405,0,2,79,36946738083726,47,-3482234323380,127,7] ++ ([1,741422897439,0,3,111,37961384762,95,43104527764347,63,-4062606710610,191,7,1,10846109931,0,1,63,1051430801946,255,8,1,591218497161,0,2,191,-4642979097840,127,1201635202224,335,6,1,6313417135865,0,1,79,3547310982966,351,7,1,6307994080899,0,2,335,37961384762,95,4138529480127,367,7] ++ [1,155627455244,0,2,335,43104527764347,111,4138529480127,383,8,1,150204400278,0,3,367,43384439728,351,49262317444968,127,4729747977288,511,9,1,0,0,2,383,1351839602502,255,5320966474449])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,335,351,367,383,511],28,511,-28583372727226,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2950291224774,0,19022478497572,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend [⟨1,2944868169808,0,19017055442606,[(0, 5423054966)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,335,351,367,383,511]⟩] [⟨2,2944868169808,0,19017055442606,[(0, 5423054966)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩])) (HAppend.hAppend [⟨3,2939445114842,0,19006209332674,[(2, 10846109932),(1, 10846109932)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6335109355728,0,32588866296218,[(1, -6780482371840)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,335,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6329686300762,0,32572597131320,[(5, 16269164898),(3, -10170723557760)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2934022059876,0,18989940167776,[(3, 16269164898)],[11,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6324263245796,0,32550904911456,[(11, -13560964743680),(7, 21692219864)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6329686300762,0,38724963756975,[(5, 16269164898)],[21,23,31,63,85,87,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6324263245796,0,38703271537111,[(21, 21692219864),(7, 21692219864)],[23,31,63,87,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6318840190830,0,38676156262281,[(23, 27115274830),(15, 27115274830)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,166473565175,0,1761956508351,[(15, 30788948403105)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,161050510209,0,1729418178555,[(47, 32538329796),(31, 36946738083726)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,6915481742958,0,42529299100777,[(5, -1741117161690)],[69,71,79,85,87,95,111,127,255,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6910058687992,0,42507606880913,[(69, 21692219864),(7, -2321489548920)],[71,79,87,95,111,127,255,335,351,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,6904635633026,0,42480491606083,[(71, 27115274830),(15, -2901861936150)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,6910058687992,0,49245768948763,[(69, 21692219864),(21, -2321489548920)],[85,87,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,6904635633026,0,49218653673933,[(85, 27115274830),(71, 27115274830),(23, -2901861936150)],[87,95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6899212578060,0,49186115344137,[(87, 32538329796),(79, 32538329796),(31, -3482234323380)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,746845952405,0,5533753522357,[(79, 36946738083726),(47, -3482234323380)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,741422897439,0,6081587579790,[(111, 37961384762),(95, 43104527764347),(63, -4062606710610)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10846109931,0,677987376609,[(63, 1051430801946)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,591218497161,0,5320966474449,[(191, -4642979097840),(127, 1201635202224)],[255,511]⟩])) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨23,6313417135865,0,44499751806577,[(79, 3547310982966)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6307994080899,0,50614157047470,[(335, 37961384762),(95, 4138529480127)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,155627455244,0,1395224042230,[(335, 43104527764347),(111, 4138529480127)],[367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,150204400278,0,1351839602502,[(367, 43384439728),(351, 49262317444968),(127, 4729747977288)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(383, 1351839602502),(255, 5320966474449)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,335,351,367,383]⟩
def initial : Sparse.Cells := [(27, 186, 966908761722911),(26, 116, 611387424176290),(25, 23, 13409175706748),(24, 37, -1354975395810704),(23, 9, -336311531228806),(22, 70, -173759709555041),(21, 14, -40433743484383),(20, 56, -135615830025442),(19, 14, -96159455665347),(18, 28, -1134884342488312),(17, 10, -391119619380856),(16, 2, -74741509414048),(15, 9, -368237330075500),(14, 4, -156860142752064),(13, 1, -37099549205790),(12, 14, -55153774711627),(11, 5, -43031596726481),(10, 9, -344805512387660),(9, 4, -148073211119124),(8, 1, -35342162879202),(7, 5, -196976338742006),(6, 2, -57101668794860),(5, 3, -112817817119378),(4, 1, -35358432044100),(3, 2, -57134207124656),(2, 1, -28577949672260),(1, 1, -28577949672260),(0, 1, -28583372727226)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨47,58,[1,2,3,4]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,1,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09119

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09119

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09119

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09119

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09119

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09119

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09119

namespace NOTTKernel.R09119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09119
