import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049811684815,[],[[48605547464630000,7,4,5],[2161052537610000000000,5,5,7],[13944525353650000,25,6,20000,159707],[134975110442650000000,25,7,20,173],[62264606020000000,1,0],[62264606020000000,1,1],[62264606020000000,1,2],[62264606020000000,1,3],[62264606020000000,1,4],[62264606020000000,1,5],[62264606020000000,1,6],[62264606020000000,1,7]]⟩
def wire : List Int := (([8,4,-24250335086522,25,0,0,0,3028204400741,0,0,1,1,1,3021977940139,0,1,0,6226460602,2,1,1,3021977940139,0,1,0,6226460602,3,2,1,6384894899381,0,2,2,-6725833918484,1,-6725833918484,5,2,1,3015751479537,0,1,1,12452921204,7,3,1,6378668438779] ++ ([0,2,5,-10088750877726,3,18679381806,9,2,1,3015751479537,0,1,1,12452921204,11,3,1,6378668438779,0,2,9,-10088750877726,3,18679381806,13,3,1,3009525018935,0,2,9,18679381806,5,18679381806,15,4,1,6372441978177,0,3,13,-13451667836968,11,24905842408,7,24905842408,23,4] ++ [1,303796349481,0,1,7,24299488357192,31,5,1,297569888879,0,2,23,31132303010,15,30374360446490,35,3,1,6917118110022,0,1,3,-1596669631923,39,4,1,6910891649420,0,2,35,24905842408,7,-2128892842564,43,4,1,6910891649420,0,2,35,24905842408,11,-2128892842564,47,5,1,6904665188818])) ++ ([0,3,43,31132303010,39,31132303010,15,-2661116053205,55,5,1,836019560122,0,2,39,30374360446490,23,-2661116053205,63,6,1,829793099520,0,3,55,37358763612,47,36449232535788,31,-3193339263846,95,6,1,12452921204,0,1,31,1710701806050,127,7,1,544676131845,0,2,95,-3725562474487,63,1995818773725] ++ ([167,5,1,6366215517575,0,1,39,2723380659225,175,6,1,6359989056973,0,2,167,37358763612,47,3268056791070,183,6,1,291343428277,0,2,167,36449232535788,55,3268056791070,191,7,1,285116967675,0,3,183,43585224214,175,42524104625086,63,3812732922915,255,8,1,0,0,2,191,2280935741400] ++ [127,4357409054760])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255],25,255,-24250335086522,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3028204400741,0,16603097550605,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,3021977940139,0,16596871090003,[(0, 6226460602)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,3021977940139,0,19966014509847,[(0, 6226460602)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,6384894899381,0,26691848428331,[(2, -6725833918484),(1, -6725833918484)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3015751479537,0,16584418168799,[(1, 12452921204)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6378668438779,0,26673169046525,[(5, -10088750877726),(3, 18679381806)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3015751479537,0,19283920377651,[(1, 12452921204)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6378668438779,0,32741814675221,[(9, -10088750877726),(3, 18679381806)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3009525018935,0,19265240995845,[(9, 18679381806),(5, 18679381806)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6372441978177,0,32716908832813,[(13, -13451667836968),(11, 24905842408),(7, 24905842408)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,303796349481,0,2373680689333,[(7, 24299488357192)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,297569888879,0,2342548386323,[(23, 31132303010),(15, 30374360446490)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,6917118110022,0,35991844045582,[(3, -1596669631923)],[35,39,43,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6910891649420,0,35966938203174,[(35, 24905842408),(7, -2128892842564)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6910891649420,0,42574033503113,[(35, 24905842408),(11, -2128892842564)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6904665188818,0,42542901200103,[(43, 31132303010),(39, 31132303010),(15, -2661116053205)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,836019560122,0,5592577756684,[(39, 30374360446490),(23, -2661116053205)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,829793099520,0,6093668664315,[(55, 37358763612),(47, 36449232535788),(31, -3193339263846)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,12452921204,0,631846580273,[(31, 1710701806050)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,544676131845,0,4357409054760,[(95, -3725562474487),(63, 1995818773725)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend [⟨20,6366215517575,0,38773753501402,[(39, 2723380659225)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6359989056973,0,44805040366486,[(167, 37358763612),(47, 3268056791070)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,291343428277,0,2324520965614,[(167, 36449232535788),(55, 3268056791070)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,285116967675,0,2280935741400,[(183, 43585224214),(175, 42524104625086),(63, 3812732922915)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 2280935741400),(127, 4357409054760)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(24, 121, 591863791663942),(23, 73, 310101920207717),(22, 13, 7185458334062),(21, 23, -719053677432183),(20, 5, -154076120807043),(19, 48, -93902072294455),(18, 11, -29044186569146),(17, 37, -97721993133777),(16, 8, -47129037866395),(15, 18, -623989372682460),(14, 5, -167693024103168),(13, 5, -167693024103168),(12, 2, -65133224352654),(11, 11, -47861906435696),(10, 3, -23324467836062),(9, 8, -267625719080584),(8, 2, -48425952645820),(7, 3, -96222932907638),(6, 1, -24231655704716),(5, 3, -96222932907638),(4, 1, -24231655704716),(3, 2, -61939885088808),(2, 1, -24244108625920),(1, 1, -24244108625920),(0, 1, -24250335086522)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,11,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00964

namespace NOTTKernel.R00964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00964

namespace NOTTKernel.R00964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00964

namespace NOTTKernel.R00964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00964

namespace NOTTKernel.R00964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00964

namespace NOTTKernel.R00964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00964

namespace NOTTKernel.R00964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00964
