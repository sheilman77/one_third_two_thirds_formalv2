import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,3,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003754990573,[],[[180287632561500000,0,0,1],[363799796907400000,0,1,2],[264284170783000000,0,2,3],[179536964312500000,0,3,4],[473229301790000,7,0,1],[346532034300000,4,3,4],[707519355970000000,1,5],[6258317620000000,1,0],[6258317620000000,1,1],[6258317620000000,1,2],[6258317620000000,1,3],[6258317620000000,1,4]]⟩
def wire : List Int := (([6,3,-3813914971091,18,0,0,0,85643208700,0,0,1,1,1,26184607785,0,1,0,59458600915,2,1,1,132340307117,0,1,0,1756179227198,3,2,1,73133981523,0,2,2,118412651188,1,-93898747476,4,1,1,85017376938,0,1,0,3638623800836,5,2,1,25558776023] ++ [0,2,4,118917201830,1,3639249632598,6,2,1,131714475355,0,2,4,1709482128781,2,1251663524,7,3,1,72508149761,0,3,6,177618976782,5,-140848121214,3,1877495286,9,2,1,21841180360,0,1,1,2651528562680,11,3,1,68790554098,0,2,9,-140848121214,3,2655871990105,13,3]) ++ ([1,21215348598,0,2,9,3639875464360,5,13030282275,15,4,1,68164722336,0,3,13,-187797494952,11,2503327048,7,17373709700,19,3,1,75721194784,0,1,3,1787608003342,23,4,1,75095363022,0,2,19,2503327048,7,1785020790081,27,4,1,71377767359,0,2,19,2660215417530,11,-10348853044] ++ [31,5,1,70751935597,0,3,27,3129158810,23,21717137125,15,-12936066305,55,5,1,4343427425,0,1,23,353759677985,63,6,1,0,0,2,55,26060564550,31,424511613582]))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,55,63],18,63,-3813914971091,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,85643208700,0,396386605702,[],[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,55,63]⟩] (HAppend.hAppend [⟨1,26184607785,0,336928004787,[(0, 59458600915)],[1,3,5,7,9,11,13,15,19,23,27,31,55,63]⟩] [⟨2,132340307117,0,549239403451,[(0, 1756179227198)],[2,3,6,7,11,15,19,23,27,31,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,73133981523,0,430826752263,[(2, 118412651188),(1, -93898747476)],[3,7,11,15,19,23,27,31,55,63]⟩] [⟨4,85017376938,0,355725536430,[(0, 3638623800836)],[4,5,6,7,13,15,23,31,55,63]⟩]) (HAppend.hAppend [⟨5,25558776023,0,236808334600,[(4, 118917201830),(1, 3639249632598)],[5,7,13,15,23,31,55,63]⟩] [⟨6,131714475355,0,606568233759,[(4, 1709482128781),(2, 1251663524)],[6,7,15,23,31,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨7,72508149761,0,428949256977,[(6, 177618976782),(5, -140848121214),(3, 1877495286)],[7,15,23,31,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,21841180360,0,273230753111,[(1, 2651528562680)],[9,11,13,15,27,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,68790554098,0,414078874325,[(9, -140848121214),(3, 2655871990105)],[11,15,27,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,21215348598,0,223778052325,[(9, 3639875464360),(5, 13030282275)],[13,15,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,68164722336,0,411575547277,[(13, -187797494952),(11, 2503327048),(7, 17373709700)],[15,31,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,75721194784,0,382323569583,[(3, 1787608003342)],[19,23,27,31,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,75095363022,0,379820242535,[(19, 2503327048),(7, 1785020790081)],[23,31,55,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,71377767359,0,427640772392,[(19, 2660215417530),(11, -10348853044)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,70751935597,0,424511613582,[(27, 3129158810),(23, 21717137125),(15, -12936066305)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,4343427425,0,26060564550,[(23, 353759677985)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 26060564550),(31, 424511613582)],[63]⟩])))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,55]⟩
def initial : Sparse.Cells := [(17, 33, 13055363771993),(16, 8, 4928491278294),(15, 25, -2694402362251),(14, 5, 1357211913398),(13, 8, 2098413854414),(12, 2, -2212462203673),(11, 12, -6184178225453),(10, 3, 2391427515411),(9, 3, -1719710158857),(8, 1, -1102927807496),(7, 6, -6404255336495),(6, 2, -522293121843),(5, 2, -171580706003),(4, 1, -175291170255),(3, 2, -5787678210357),(2, 1, -2057735743893),(1, 1, -3754456370176),(0, 1, -3813914971091)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,29,47,64,65,69,91,92]
def hB000P00000_2 : List Nat := [107,108,112,113,135,139,146,147,169,170]
def batchB000 : List Choice := [⟨1,173,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,48,[]⟩,⟨3,29,[15,26]⟩,⟨4,0,[]⟩,⟨5,4,[]⟩,⟨6,5,[]⟩,⟨7,4,[]⟩]
def batchB007 : List Choice := [⟨9,12,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨19,4,[1]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 14, 1730698379669372920992094088567772325533557205895770187957148207165092843649341987224950681488294691874180315916185226928904108440967662177163023251652259723962595429722349391124222520538667976897424584084882197026430782410553350529972266654554220551629800813136242087027066482925810148802304990347543293360535392980085563106921472410311130593222216048543774629342450787456224185458453066141973833612467744347966659372477110834543119154470929)] 9 5882482882144500725403621377)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 6, 385118331269150910236421285322072785119494116301574462758521653425934641747953687905565110708956511555906937101897283911824472665196437993215471781592455254134850694453803339255945645156330893329)] 1 15),(Sparse.frame 126 [(562949953421312, 14, 30958522808829806356381929370825377217254923240789648793191550648039815526029906847644538999268869702119995205196459573417431845847579195207672917214231268027676953029490057405076273209974113810730818091675261937866617644219594711335416186656294021387332095398404734221092055002745315582275425852392312597272885609519661217454314629726807717111617171174993916217739492732328149056956449682166091873423404762981331083680701730998462098191042626922261296361489)] 5 334380438411273),(Sparse.frame 127 [(140737488355328, 14, 1730698379669372920992094088567772325533557205895770187957148207165092843649341987224950681488294691874180315916185226928904108440967662177163023251652259723962595429722349391124222520538667976897424584084882197026430782410553350529972266654554220551629800813136242087027066482925810148802304990347543293360535392980085563106921472410311130593222216048543774629342450787456224185458453066141973833612467744347966659372477110834543119154470929)] 8 2872306094797119494825987)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 173 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 77 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R00042

namespace NOTTKernel.R00042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,3,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00042
