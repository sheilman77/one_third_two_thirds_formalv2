import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,183],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024713154153,[],[[50000000000000000,7,6,7],[46817748874730000000,1,8],[320971018544000000000,5,7,8],[27459060170000000,1,0],[27459060170000000,1,1],[27459060170000000,1,2],[27459060170000000,1,3],[27459060170000000,1,4],[27459060170000000,1,5],[27459060170000000,1,6],[27459060170000000,1,7]]⟩
def wire : List Int := (([9,2,-46966165918322,30,0,0,0,4703742135609,0,0,1,1,0,4700996229592,0,1,0,2745906017,2,1,1,4700996229592,0,1,0,2745906017,3,2,1,4698250323575,0,2,2,5491812034,1,5491812034,5,2,1,4698250323575,0,1,1,5491812034,7,3,1,4695504417558] ++ ([0,2,5,8237718051,3,8237718051,9,2,1,4698250323575,0,1,1,5491812034,11,3,1,4695504417558,0,2,9,8237718051,3,8237718051,13,3,1,4695504417558,0,2,9,8237718051,5,8237718051,15,4,1,4692758511541,0,3,13,10983624068,11,10983624068,7,10983624068,23,4] ++ [1,6256479530085,0,1,7,-6243900450108,31,5,1,6253733624068,0,2,23,13729530085,15,-7804875562635,34,2,1,4698250323575,0,1,2,5491812034,35,3,1,4695504417558,0,2,34,8237718051,3,8237718051,39,4,1,4692758511541,0,2,35,10983624068,7,10983624068,43,4,1,4692758511541])) ++ (([0,2,35,10983624068,11,10983624068,47,5,1,4690012605524,0,3,43,13729530085,39,13729530085,15,13729530085,55,5,1,6253733624068,0,2,39,-7804875562635,23,13729530085,63,6,1,6250987718051,0,3,55,16475436102,47,-9365850675162,31,16475436102,95,6,1,8237718051,0,1,31,37472975436102] ++ [127,7,1,5491812034,0,2,95,19221342119,63,43718471342119,151,5,1,10611791586980,0,1,23,-21776560284475,159,6,1,10609045680963,0,2,151,16475436102,31,-26131872341370,183,6,1,10609045680963,0,2,151,16475436102,55,-26131872341370,191,7,1,10606299774946,0,3,183,19221342119,159,19221342119]) ++ ([63,-30487184398265,223,7,1,4363549774946,0,2,159,43718471342119,95,-30487184398265,255,8,1,4360803868929,0,3,223,21967248136,191,49963967248136,127,-34842496455160,439,7,1,6248241812034,0,1,183,30525627082503,447,8,1,6245495906017,0,2,439,21967248136,191,34886430951432,511,9,1,0,0,2] ++ [447,56209463154153,255,39247234820361])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511],30,511,-46966165918322,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4703742135609,0,34119518640957,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend [⟨1,4700996229592,0,34116772734940,[(0, 2745906017)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] [⟨2,4700996229592,0,34116772734940,[(0, 2745906017)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend [⟨3,4698250323575,0,34111280922906,[(2, 5491812034),(1, 5491812034)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4698250323575,0,34111280922906,[(1, 5491812034)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4695504417558,0,34103043204855,[(5, 8237718051),(3, 8237718051)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4698250323575,0,34111280922906,[(1, 5491812034)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4695504417558,0,34103043204855,[(9, 8237718051),(3, 8237718051)],[11,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4695504417558,0,34103043204855,[(9, 8237718051),(5, 8237718051)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4692758511541,0,34092059580787,[(13, 10983624068),(11, 10983624068),(7, 10983624068)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6256479530085,0,41910664673507,[(7, -6243900450108)],[23,31,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6253733624068,0,41896935143422,[(23, 13729530085),(15, -7804875562635)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,4698250323575,0,38790309904362,[(2, 5491812034)],[34,35,39,43,47,55,63,127,183,191,255,439,447,511]⟩] [⟨13,4695504417558,0,38782072186311,[(34, 8237718051),(3, 8237718051)],[35,39,43,47,55,63,127,183,191,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4692758511541,0,38771088562243,[(35, 10983624068),(7, 10983624068)],[39,47,55,63,127,183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4692758511541,0,38771088562243,[(35, 10983624068),(11, 10983624068)],[43,47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4690012605524,0,38757359032158,[(43, 13729530085),(39, 13729530085),(15, 13729530085)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6253733624068,0,48139685143422,[(39, -7804875562635),(23, 13729530085)],[55,63,127,183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6250987718051,0,48123209707320,[(55, 16475436102),(47, -9365850675162),(31, 16475436102)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,8237718051,0,4423959707320,[(31, 37472975436102)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5491812034,0,4404738365201,[(95, 19221342119),(63, 43718471342119)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,10611791586980,0,83004148846718,[(23, -21776560284475)],[151,159,183,191,223,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,10609045680963,0,82987673410616,[(151, 16475436102),(31, -26131872341370)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,10609045680963,0,86757057484792,[(151, 16475436102),(55, -26131872341370)],[183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,10606299774946,0,89211202068497,[(183, 19221342119),(159, 19221342119),(63, -30487184398265)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,4363549774946,0,39269202068497,[(159, 43718471342119),(95, -30487184398265)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4360803868929,0,39247234820361,[(223, 21967248136),(191, 49963967248136),(127, -34842496455160)],[255,511]⟩] (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨27,6248241812034,0,56231430402289,[(183, 30525627082503)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6245495906017,0,56209463154153,[(439, 21967248136),(191, 34886430951432)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 56209463154153),(255, 39247234820361)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447]⟩
def initial : Sparse.Cells := [(29, 220, 558352742489300),(28, 78, -3766786200882308),(27, 12, -581741432155848),(26, 142, -5632306527143588),(25, 25, -1018385810037350),(24, 66, -5487812818498604),(23, 12, -948048957145884),(22, 14, -1109799866670198),(21, 3, -224910453650409),(20, 51, -647311598974850),(19, 11, -185285513775903),(18, 40, -2210976373647016),(17, 9, -488001078731451),(16, 20, -938499546561340),(15, 6, -281632241148912),(14, 6, -281632241148912),(13, 3, -140849071446660),(12, 1, -46957928200271),(11, 11, -597488243573025),(10, 3, -159580772796984),(9, 8, -375509654865216),(8, 2, -93899380964440),(7, 3, -140849071446660),(6, 1, -46957928200271),(5, 3, -140849071446660),(4, 1, -46957928200271),(3, 2, -93915856400542),(2, 1, -46963420012305),(1, 1, -46963420012305),(0, 1, -46966165918322)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,64,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,33,[]⟩]
def batchB004 : List Choice := [⟨9,41,[]⟩,⟨11,25,[]⟩,⟨13,24,[]⟩]
def batchB007 : List Choice := [⟨15,17,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨34,8,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,6,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R04074

namespace NOTTKernel.R04074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,183],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04074
