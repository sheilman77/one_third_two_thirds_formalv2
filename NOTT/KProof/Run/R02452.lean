import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,23,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002390174703,[],[[144162987491000000,0,1,2],[330804295337100000,0,2,3],[348544412438600000,0,3,4],[161787986896100000,0,4,5],[724920110270000000,1,6],[751087110200000000,1,7],[2987718380000000,1,0],[2987718380000000,1,1],[2987718380000000,1,2],[2987718380000000,1,3],[2987718380000000,1,4],[2987718380000000,1,5]]⟩
def wire : List Int := (([8,2,-4605707983509,28,0,0,0,149393353075,0,0,1,1,0,149094581237,0,1,0,298771838,2,1,1,149094581237,0,1,0,298771838,3,2,1,148795809399,0,2,2,597543676,1,597543676,5,2,1,148795809399,0,1,1,1442227418586,7,3,1,148497037561] ++ ([0,2,5,896315514,3,896315514,9,2,1,148795809399,0,1,1,3308640497047,11,3,1,148497037561,0,2,9,896315514,3,3308939268885,13,3,1,148497037561,0,2,9,1442526190424,5,896315514,15,4,1,148198265723,0,3,13,1195087352,11,1195087352,7,1195087352,19,3] ++ [1,148497037561,0,1,3,3486340439900,23,4,1,148198265723,0,2,19,1195087352,7,3486639211738,27,4,1,148198265723,0,2,19,3309238040723,11,1195087352,31,5,1,147899493885,0,3,27,1493859190,23,1493859190,15,1493859190,37,3,1,148497037561,0,1,5,1618776184475,39,4])) ++ ([1,148198265723,0,2,37,1195087352,7,1619074956313,45,4,1,148198265723,0,2,37,1195087352,13,1619074956313,47,5,1,147899493885,0,3,45,1493859190,39,1493859190,15,1619373728151,55,5,1,147899493885,0,2,39,3486937983576,23,1493859190,63,6,1,147600722047,0,3,55,1792631028] ++ ([47,1792631028,31,1792631028,87,5,1,75706254696,0,1,23,362460055135,95,6,1,75407482858,0,2,87,1792631028,31,434952066162,119,6,1,75407482858,0,2,87,1792631028,55,434952066162,127,7,1,75108711020,0,3,119,2091402866,95,2091402866,63,507444077189,183,6,1,72790782865] ++ [0,1,55,450652266120,191,7,1,72492011027,0,2,183,2091402866,63,525760977140,247,7,1,298771838,0,2,183,507444077189,119,525760977140,255,8,1,0,0,3,247,2390174704,191,579936088216,127,600869688160])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255],28,255,-4605707983509,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,149393353075,0,1042394734758,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,149094581237,0,1042095962920,[(0, 298771838)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255]⟩] [⟨2,149094581237,0,1042095962920,[(0, 298771838)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,148795809399,0,1041498419244,[(2, 597543676),(1, 597543676)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,148795809399,0,1041498419244,[(1, 1442227418586)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,148497037561,0,1040602103730,[(5, 896315514),(3, 896315514)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,148795809399,0,1041498419244,[(1, 3308640497047)],[9,11,13,15,27,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,148497037561,0,1040602103730,[(9, 896315514),(3, 3308939268885)],[11,15,27,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,148497037561,0,1040602103730,[(9, 1442526190424),(5, 896315514)],[13,15,31,45,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,148198265723,0,1039407016378,[(13, 1195087352),(11, 1195087352),(7, 1195087352)],[15,31,47,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,148497037561,0,893598925359,[(3, 3486340439900)],[19,23,27,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,148198265723,0,892403838007,[(19, 1195087352),(7, 3486639211738)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,148198265723,0,1039407016378,[(19, 3309238040723),(11, 1195087352)],[27,31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,147899493885,0,1037913157188,[(27, 1493859190),(23, 1493859190),(15, 1493859190)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,148497037561,0,1110178642926,[(5, 1618776184475)],[37,39,45,47,55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,148198265723,0,1108983555574,[(37, 1195087352),(7, 1619074956313)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,148198265723,0,1108983555574,[(37, 1195087352),(13, 1619074956313)],[45,47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,147899493885,0,1107489696384,[(45, 1493859190),(39, 1493859190),(15, 1619373728151)],[47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,147899493885,0,960486518013,[(39, 3486937983576),(23, 1493859190)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,147600722047,0,1105697065356,[(55, 1792631028),(47, 1792631028),(31, 1792631028)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,75706254696,0,529943782872,[(23, 362460055135)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,75407482858,0,602961091026,[(87, 1792631028),(31, 434952066162)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,75407482858,0,528151151844,[(87, 1792631028),(55, 434952066162)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,75108711020,0,600869688160,[(119, 2091402866),(95, 2091402866),(63, 507444077189)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,72790782865,0,509834251893,[(55, 450652266120)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,72492011027,0,579936088216,[(183, 2091402866),(63, 525760977140)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨26,298771838,0,2390174704,[(183, 507444077189),(119, 525760977140)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 2390174704),(191, 579936088216),(127, 600869688160)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(27, 153, 51986162808386),(26, 23, 19083339100403),(25, 51, -11821322947632),(24, 9, 4810238961677),(23, 79, -32376273226233),(22, 14, 2345449764065),(21, 23, -17379410563295),(20, 5, -2332450553130),(19, 42, -38732345574983),(18, 9, 754368566597),(17, 15, -16676944288535),(16, 3, -1321588610403),(15, 4, -9056101834852),(14, 1, -1544405608610),(13, 18, -22885060356221),(12, 5, 497501689982),(11, 5, -4144750828805),(10, 2, -2236942456190),(9, 8, -19264700682818),(8, 2, -3016528001771),(7, 3, -3887617197330),(6, 1, -1296768714624),(5, 3, -12370116182533),(4, 1, -3163181793085),(3, 2, -9209623335990),(2, 1, -4605409211671),(1, 1, -4605409211671),(0, 1, -4605707983509)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,99,[]⟩]
def batchB001 : List Choice := [⟨3,62,[]⟩]
def batchB002 : List Choice := [⟨5,85,[]⟩]
def batchB003 : List Choice := [⟨7,39,[]⟩,⟨9,14,[]⟩,⟨11,8,[]⟩,⟨13,17,[]⟩,⟨15,10,[]⟩,⟨19,1,[]⟩,⟨23,0,[]⟩]
def batchB010 : List Choice := [⟨27,0,[]⟩,⟨31,2,[]⟩,⟨37,4,[]⟩,⟨39,4,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB010)))⟩
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 21, 3975813015064646488245814509609292642066723743475498077771367191382816727415729134283090897231272721526718653546806550647146090202307159580676761822626393692873963235569911004124635132980626612024476732522697176633459763776919685038723167616219235269531031441769333649989619573986052389400603778924111693282159942881908789805769343544223516114233174194597877835647585851736331694389297116199915657497482813667628805202470654548802772383600738548965492374546807845608089319689602655424178937065275775884944770551345849479598483711904536989759467583018715513691875065896872436422472462029379008702012925737803525408188062382230488214766072919086690815744739614265914011177731873275019611696611066937371)] 13 517460544425309912432016662449699923433474)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 21, 3975813015064646488245814509609292642066723743475498077771367191382816727415729134283090897231272721526718653546806550647146090202307159580676761822626393692873963235569911004124635132980626612024476732522697176633459763776919685038723167616219235269531031441769333649989619573986052389400603778924111693282159942881908789805769343544223516114233174194597877835647585851736331694389297116199915657497482813667628805202470654548802772383600738548965492374546807845608089319689602655424178937065275775884944770551345849479598483711904536989759467583018715513691875065896872436422472462029379008702012925737803525408188062382230488214766072919086690815744739614265914011177731873275019611696611066937371)] 3 398637103)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB010)))
end NOTTKernel.R02452

namespace NOTTKernel.R02452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,23,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02452
