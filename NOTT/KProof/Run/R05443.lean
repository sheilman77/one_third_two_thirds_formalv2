import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015531234712,[],[[181402237578100000,3,3,4,3],[40929888121090000,7,4,5],[26198983262410000000,1,7],[1475031890208000000000,5,5,7],[19414043390000000,1,0],[19414043390000000,1,1],[19414043390000000,1,2],[19414043390000000,1,3],[19414043390000000,1,4],[19414043390000000,1,5],[19414043390000000,1,6]]⟩
def wire : List Int := (([8,2,-22430438330532,27,0,0,0,2633488156612,0,0,1,1,0,2800250833221,0,1,0,-166762676609,2,1,1,2631546752273,0,1,0,1941404339,3,2,1,5290653688340,0,2,2,-5318213872134,1,-4980805710238,5,2,1,2798309428882,0,1,1,3882808678,7,3,1,5288712284001] ++ ([0,2,5,-7471208565357,3,5824213017,9,2,1,815582972154,0,1,1,3969335722134,11,3,1,3305985827273,0,2,9,-7471208565357,3,5954003583201,13,3,1,813641567815,0,2,9,5824213017,5,5954003583201,15,4,1,3304044422934,0,3,13,-9961611420476,11,7765617356,7,7938671444268,23,4] ++ [1,1990492074085,0,1,7,13192880839664,31,5,1,5824213018,0,2,23,9923339305335,15,16491101049580,35,3,1,6431637315694,0,1,3,-3422950882062,39,4,1,6429695911355,0,2,35,7765617356,7,-4563934509416,43,4,1,4446969454627,0,2,35,7938671444268,11,-4563934509416,47,5,1,4445028050288])) ++ ([0,3,43,9707021695,39,9923339305335,15,-5704918136770,55,5,1,3131475701439,0,2,39,16491101049580,23,-5704918136770,63,6,1,1146807840372,0,3,55,11908007166402,47,19789321259496,31,-6845901764124,95,6,1,3882808679,0,1,31,11648426034,127,7,1,1144866436033,0,2,95,-7986885391478,63,13589830373] ++ ([163,4,1,5286770879661,0,1,35,4579465744132,167,5,1,5284829475322,0,2,163,9707021695,39,5724332180165,171,5,1,3302103018594,0,2,163,9923339305335,43,5724332180165,175,6,1,3300161614255,0,3,171,11648426034,167,11908007166402,47,6869198616198,183,6,1,1986609265406,0,2,167,19789321259496] ++ [55,6869198616198,191,7,1,1941404339,0,3,183,13892675027469,175,23087541469412,63,8014065052231,255,8,1,0,0,2,191,15531234712,127,9158931488264])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255],27,255,-22430438330532,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2633488156612,0,11521581410465,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend [⟨1,2800250833221,0,11688344087074,[(0, -166762676609)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] [⟨2,2631546752273,0,18318350900822,[(0, 1941404339)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,5290653688340,0,23636564772956,[(2, -5318213872134),(1, -4980805710238)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2798309428882,0,13667187735124,[(1, 3882808678)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5288712284001,0,24299914667818,[(5, -7471208565357),(3, 5824213017)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,815582972154,0,7719008364940,[(1, 3969335722134)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3305985827273,0,17682561189755,[(9, -7471208565357),(3, 5954003583201)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,813641567815,0,7713184151923,[(9, 5824213017),(5, 5954003583201)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3304044422934,0,17674795572399,[(13, -9961611420476),(11, 7765617356),(7, 7938671444268)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1990492074085,0,11107033828154,[(7, 13192880839664)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5824213018,0,1183694522819,[(23, 9923339305335),(15, 16491101049580)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6431637315694,0,35767296012402,[(3, -3422950882062)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,6429695911355,0,36428704502925,[(35, 7765617356),(7, -4563934509416)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4446969454627,0,27828624568134,[(35, 7938671444268),(11, -4563934509416)],[43,47,63,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4445028050288,0,27818917546439,[(43, 9707021695),(39, 9923339305335),(15, -5704918136770)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3131475701439,0,19937603453345,[(39, 16491101049580),(23, -5704918136770)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1146807840372,0,8029596286943,[(55, 11908007166402),(47, 19789321259496),(31, -6845901764124)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,3882808679,0,1172046096786,[(31, 11648426034)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1144866436033,0,9158931488264,[(95, -7986885391478),(63, 13589830373)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5286770879661,0,33038060435493,[(35, 4579465744132)],[163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5284829475322,0,33697527521677,[(163, 9707021695),(39, 5724332180165)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,3302103018594,0,23114721130158,[(163, 9923339305335),(43, 5724332180165)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3300161614255,0,23103072704124,[(171, 11648426034),(167, 11908007166402),(47, 6869198616198)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1986609265406,0,13908206262181,[(167, 19789321259496),(55, 6869198616198)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1941404339,0,15531234712,[(183, 13892675027469),(175, 23087541469412),(63, 8014065052231)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 15531234712),(127, 9158931488264)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191]⟩
def initial : Sparse.Cells := [(26, 132, 190203111621641),(25, 84, 215625989930496),(24, 15, -133798952451921),(23, 32, -585494260836444),(22, 7, -134044212399281),(21, 7, -185595100274209),(20, 2, -53011687791566),(19, 48, -466356213461335),(18, 11, -70210641731973),(17, 37, -308792656146905),(16, 8, -141682689923768),(15, 18, -472938112401570),(14, 5, -129500864119210),(13, 5, -161224487426858),(12, 2, -62170619279830),(11, 11, -70338774418347),(10, 3, -45798953334500),(9, 8, -186238647396492),(8, 2, -35261355687252),(7, 3, -69515784199668),(6, 1, -18627865285007),(5, 3, -85377595853492),(4, 1, -22593318198463),(3, 2, -55324717515706),(2, 1, -22428496926193),(1, 1, -22597201007141),(0, 1, -22430438330532)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,16,[]⟩,⟨3,19,[]⟩,⟨5,33,[]⟩,⟨7,13,[]⟩]
def batchB004 : List Choice := [⟨9,57,[]⟩,⟨11,13,[]⟩,⟨13,17,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,13,[]⟩,⟨31,15,[1,2,12]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[1]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB007))⟩
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB007))
end NOTTKernel.R05443

namespace NOTTKernel.R05443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05443
