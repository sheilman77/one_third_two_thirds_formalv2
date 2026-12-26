import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,11],5)
def packet : Insertion.Rows.Replay.Packet := ⟨5544000000000,55442865510653544,[1,1,1,2,1,3,1,3,2,8,3,11,3,14,3,11,22,36],[[1847687089978144800000,0,3,4],[902214098947576800000,0,5,6],[1028276552651040000000,1,5],[7189078332300480000000,1,6],[2680105334845831200000,22],[31901799111890400000,23],[4093586647920000000,1,0],[4093586647920000000,1,1],[4093586647920000000,1,2],[4093586647920000000,1,3],[4093586647920000000,1,4],[1,33,7,0,26801053348458312000000000],[1,34,7,1,8933684449486104000000000],[1,33,11,0,957053973356712000000000],[1,34,11,1,319017991118904000000000],[1,33,13,1,81679232009850552000000000],[1,34,13,0,40839616004925276000000000],[1,33,15,1,53921124688035528000000000],[1,34,15,0,6740140586004441000000000],[1,33,23,0,26801053348458312000000000],[1,34,23,1,8933684449486104000000000],[1,33,31,1,27120071339577216000000000],[1,34,31,0,2465461030870656000000000],[1,33,55,0,26801053348458312000000000],[1,34,55,1,8933684449486104000000000],[1,33,63,1,319017991118904000000000],[1,34,63,0,22786999365636000000000],[1,33,75,0,957053973356712000000000],[1,34,75,1,319017991118904000000000],[1,33,79,1,52964070714678816000000000],[1,34,79,0,4814915519516256000000000],[1,33,95,1,80084142054256032000000000],[1,34,95,0,3640188275193456000000000],[1,33,127,1,80403160045374936000000000],[1,34,127,0,2233421112371526000000000]]⟩
def wire : List Int := (([7,5,-2882766495096,18,0,0,0,148589877673,0,0,1,1,0,148516039530,0,1,0,73838143,2,1,0,148516039530,0,1,0,73838143,3,2,0,148442201387,0,2,2,147676286,1,147676286,5,2,1,148442201387,0,1,1,147676286,7,3,1,148368363244] ++ [-1611414943991,2,5,221514429,3,221514429,9,2,1,148442201387,0,1,1,147676286,11,3,1,148368363244,-57542927691,2,9,221514429,3,221514429,13,3,1,148368363244,7366453103341,2,9,221514429,5,221514429,15,4,1,148294525101,1215754073954,3,13,295352572,11,295352572,7,295352572,23,4]) ++ ([1,148294525101,-1611414943991,1,7,3333064273889,31,5,1,148220686958,444707978151,2,23,369190715,15,369190715,55,5,1,129746968235,-1611414943991,1,23,92737784330,63,6,1,129673130092,4110209120,2,55,443028858,31,111285341196,75,4,1,18695233152,-57542927691,1,11,2146062828715,79,5,1,18621395009,868491255324,2] ++ [75,369190715,15,2275735958807,95,6,1,18547556866,656599616737,2,79,443028858,31,2405409088899,127,7,1,0,402853735997,2,95,129832898062,63,907711910644]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127],18,127,-2882766495096,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,148589877673,0,1020104823985,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127]⟩] [⟨1,148516039530,0,1020030985842,[(0, 73838143)],[1,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127]⟩]) (HAppend.hAppend [⟨2,148516039530,0,1020030985842,[(0, 73838143)],[2,3,7,11,15,23,31,55,63,75,79,95,127]⟩] [⟨3,148442201387,0,1019883309556,[(2, 147676286),(1, 147676286)],[3,7,11,15,23,31,55,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,148442201387,0,1019883309556,[(1, 147676286)],[5,7,13,15,23,31,55,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,148368363244,-1611414943991,1019661795127,[(5, 221514429),(3, 221514429)],[7,15,23,31,55,63,79,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,148442201387,0,1019883309556,[(1, 147676286)],[9,11,13,15,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,148368363244,-57542927691,1019661795127,[(9, 221514429),(3, 221514429)],[11,15,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,148368363244,7366453103341,1019661795127,[(9, 221514429),(5, 221514429)],[13,15,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,148294525101,1215754073954,1019366442555,[(13, 295352572),(11, 295352572),(7, 295352572)],[15,31,63,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,148294525101,-1611414943991,1000892723832,[(7, 3333064273889)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,148220686958,444707978151,1018997251840,[(23, 369190715),(15, 369190715)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,129746968235,-1611414943991,908154939502,[(23, 92737784330)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,129673130092,4110209120,907711910644,[(55, 443028858),(31, 111285341196)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨14,18695233152,-57542927691,130645117635,[(11, 2146062828715)],[75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,18621395009,868491255324,130275926920,[(75, 369190715),(15, 2275735958807)],[79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,18547556866,656599616737,129832898062,[(79, 443028858),(31, 2405409088899)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,402853735997,0,[(95, 129832898062),(63, 907711910644)],[127]⟩])))))).toArray,[5,7,9,11,13,15,23,31,55,63,75,79,95]⟩
def initial : Sparse.Cells := [(17, 36, 8929407556956),(16, 22, 12151611895735),(15, 11, 2495392229268),(14, 3, -2381410695642),(13, 14, -18786494845157),(12, 3, -3203809056030),(11, 11, -16808153628849),(10, 3, -3482022409020),(9, 8, -13330192317696),(8, 2, 8968259274206),(7, 3, -8819599181787),(6, 1, -2882544980667),(5, 3, -13481215230687),(4, 1, -2882544980667),(3, 2, -5765089961334),(2, 1, -2882692656953),(1, 1, -2882692656953),(0, 1, -2882766495096)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,37,[10,33,36]⟩]
def hB001P00000_1 : List Nat := [1,2,3,4,21,24,25,31,35,42,45,48,49,50,56,57,62,63,69,70,77,79,81,82,85,86,87,93,94]
def hB001P00000_2 : List Nat := [99,100,101,103,105,106,108,109,110,117,119,120,122,123,126,128,129,130,132,133,134,140,141,146,147,148,150,152,153,154,156,157,158,165,167,168,170,171,174,176,177,178]
def batchB001 : List Choice := [⟨7,179,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨9,38,[28,30,31,32,33,34,35]⟩]
def hB003P00000_1 : List Nat := [1,2,3,4,15,16,21,27,28,33,34,35,40,48,49,50,52,54,55,57,58,59,61,62,66,67,73,74,79,80,81,83,85,86,87,89,90,91,93,94,95,96]
def hB003P00000_2 : List Nat := [103,104,110,111,116,117,118,120,122,123,124,126,127,128,130,131,132,133,134,135,136,137,138]
def batchB003 : List Choice := [⟨11,149,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨13,4,[]⟩,⟨15,12,[1,4,5,10,11]⟩,⟨23,7,[3,6]⟩,⟨31,4,[2,3]⟩,⟨55,5,[1,4]⟩,⟨63,3,[1,2]⟩]
def hB010P00000_1 : List Nat := (steps [(8,50,0,220622170014031882186264830537997653517832777)])
def hB010P00000_2 : List Nat := [97,98,100,101,103,104,106,110]
def batchB010 : List Choice := [⟨75,115,(HAppend.hAppend hB010P00000_1 hB010P00000_2)⟩]
def batchB011 : List Choice := [⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB010 batchB011)))⟩
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 9, 55095245557987588508706617374280919191057282251377550493077050673841111749718256212596577989284206687199880719075766002492921037537162162412314395017724209763402240943960641660355472759514720438862033630541366015188083997329630150423273659073413703510656933707478830320204399505960977)] 6 2270782048811644935)]
theorem rootB001 : Sparse.beginGate view 7 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(562949953421312, 4, 7382003226404544437705749640992223515592324474524520415011777401807193455980117710416197898772719113679441376374777839916986691601)] 2 129055),(Sparse.frame 124 [(1125899906842624, 6, 17396548226392808511080166607494185224764491353929498469676702582063505076633215429624918577716477936731453812898070918287038665709742887180325238406833137178205395725201750822911851161590578618212369)] 1 63),(Sparse.frame 125 [(562949953421312, 6, 9045762308523389314272921182145928239163116412535862164264991415092797421046787530511409720432836542549826587109251902645988063748974507703998952454357194452169396431795517609085197829829148807185)] 2 129055),(Sparse.frame 126 [(562949953421312, 9, 914210810834816041362742277666961437042828602612279496752192496209962219233579170946584979677656145350916046609300676417412838748168935437852077753919825876437656049506704266189141527930408446014917828322046064939563314131560124628015721047993347916281678228350048102841410285039232042692993041)] 4 541396629527),(Sparse.frame 127 [(140737488355328, 9, 55095245557987588508706617374280919191057282251377550493077050673841111749718256212596577989284206687199880719075766002492921037537162162412314395017724209763402240943960641660355472759514720438862033630541366015188083997329630150423273659073413703510656933707478830320204399505960977)] 5 1108780297271311)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 179 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 83 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 8, 872519491779476202354603433715465078915984572209734108002242749842788492047789576011261137877918410940549190494850706331412627901418486183314716439348506106203170194481507607647367847519347244804977967804774900281316829942542631729324554347257019301905)] 5 1319955249264651)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 122 [(1125899906842624, 4, 400864543301839670279519383176828270033366485002921530552864318431312367877155423969346490517632112986848370142157899702066163109905)] 2 161867),(Sparse.frame 127 [(140737488355328, 8, 872519491779476202354603433715465078915984572209734108002242749842788492047789576011261137877918410940549190494850706331412627901418486183314716439348506106203170194481507607647367847519347244804977967804774900281316829942542631729324554347257019301905)] 4 644509399055)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 149 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 53 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB010P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(70368744177664, 4, 699023970858246152787368924311461732889418961273860259644805881988036144662258525117627022994546399164704600891710880645137)] 1 75)]
theorem rootB010 : Sparse.beginGate view 75 = some sB010P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB010P00000_1 : Sparse.Jobs := [(Sparse.frame 119 [(281474976710656, 4, 9242919661047074495350730430392885364491215079437479672828884102604427009478795444018005379884181581284953388436996413169893393)] 1 79),(Sparse.frame 120 [(281474976710656, 4, 9519155795733878304340420663875951575824098897694596205429806653312083083112832949669124039557609990179140854607460747506909201)] 1 79),(Sparse.frame 121 [(281474976710656, 4, 9795391930420682113330110897359014389007637819265052583520181307066812767309342429998389598953392521518526895912367904409968657)] 1 79),(Sparse.frame 122 [(281474976710656, 4, 10071628065107485922319801130842073804041831844148848807100008063899967971656208817248043938123262882600009592497139938756882449)] 1 79),(Sparse.frame 123 [(281474976710656, 4, 10347864199794289731309491364325129820926680972345984876169286923960553444652978265233503233637156455730354639090633176770019345)] 1 79),(Sparse.frame 124 [(281474976710656, 4, 10624100334481093540299181597808182439662185203856460790728017888986400675693185718881510475716962527108539272075448438085541905)] 1 79),(Sparse.frame 125 [(140737488355328, 4, 85158878665374198041319311592542014540172654218739083148257527127758070411169067404651103411934005042451223864059018959675409)] 1 79)]
theorem passB010P00000_1 : Sparse.Segment view sB010P00000_0 0 hB010P00000_1 sB010P00000_1 96 :=
  FilterStep.segment view sB010P00000_0 0 hB010P00000_1 sB010P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB010P00000_2 : Sparse.Segment view sB010P00000_1 96 hB010P00000_2 [] 115 :=
  FilterStep.segment view sB010P00000_1 96 hB010P00000_2 [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 75 rootB010 (Sparse.join passB010P00000_1 passB010P00000_2)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB010 passB011)))
end NOTTKernel.R01823

namespace NOTTKernel.R01823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,11],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01823
