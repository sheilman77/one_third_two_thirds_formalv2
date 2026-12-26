import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014586367513,[],[[109919996568500000,4,3,4],[221061601797000000,4,4,5],[33450920081730000,7,5,6],[22124393139090000000,1,7],[1134475990203000000000,5,6,7],[18232959390000000,1,0],[18232959390000000,1,1],[18232959390000000,1,2],[18232959390000000,1,3],[18232959390000000,1,4],[18232959390000000,1,5],[18232959390000000,1,6]]⟩
def wire : List Int := (([8,2,-18375237213268,28,0,0,0,2225202385478,0,0,1,1,0,2303400847041,0,1,0,-78198461563,2,1,1,2223379089539,0,1,0,1823295939,3,2,1,2542532154713,0,2,2,-638306130348,1,-478262615344,5,2,1,2301577551102,0,1,1,3646591878,7,3,1,4667540313718] ++ ([0,2,5,-7097888287848,3,-6375024477015,9,2,1,1122355827916,0,1,1,2362090038250,11,3,1,1361487135588,0,2,9,-717393923016,3,3543135057375,13,3,1,1120532531977,0,2,9,5469887817,5,3543135057375,15,4,1,3486495294593,0,3,13,-9463851050464,11,-8500032636020,7,4724180076500,19,3] ++ [1,1188338202879,0,1,3,4062581855502,23,4,1,3313346361884,0,2,19,-8500032636020,7,5416775807336,27,4,1,7293183754,0,2,19,4724180076500,11,5416775807336,31,5,1,2132301342759,0,3,27,-10625040795025,23,5905225095625,15,6770969759170,39,4,1,2538885562837,0,1,7,8514619003524,47,5])) ++ ([1,1357840543712,0,2,39,5905225095625,15,10643273754405,55,5,1,1184691611003,0,2,39,6770969759170,23,10643273754405,63,6,1,3646591878,0,3,55,7086270114750,47,8125163711004,31,12771928505286,71,4,1,5741857045546,0,1,7,-4297266927312,79,5,1,4560812026421,0,2,71,5905225095625,15,-5371583659140] ++ ([87,5,1,4387663093712,0,2,71,6770969759170,23,-5371583659140,95,6,1,3206618074587,0,3,87,7086270114750,79,8125163711004,31,-6445900390968,103,5,1,3613202294665,0,2,71,10643273754405,39,-5371583659140,111,6,1,2432157275540,0,3,103,7086270114750,79,12771928505286,47,-6445900390968,119,6,1,2259008342831] ++ [0,3,103,8125163711004,87,12771928505286,55,-6445900390968,127,7,1,1077963323706,0,4,119,8267315133875,111,9479357662838,95,14900583256167,63,-7520217122796,223,7,1,2128654750881,0,1,95,7545743265942,255,8,1,0,0,2,223,17029238007048,127,8623706589648])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255],28,255,-18375237213268,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2225202385478,0,10233650638120,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,2303400847041,0,10311849099683,[(0, -78198461563)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] [⟨2,2223379089539,0,11398832978767,[(0, 1823295939)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,2542532154713,0,12037139109115,[(2, -638306130348),(1, -478262615344)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2301577551102,0,13951210939172,[(1, 3646591878)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4667540313718,0,23475348344296,[(5, -7097888287848),(3, -6375024477015)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1122355827916,0,7949759061433,[(1, 2362090038250)],[9,11,13,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1361487135588,0,8667152984449,[(9, -717393923016),(3, 3543135057375)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1120532531977,0,10408075881797,[(9, 5469887817),(5, 3543135057375)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3486495294593,0,19871926932261,[(13, -9463851050464),(11, -8500032636020),(7, 4724180076500)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,1188338202879,0,7974557253613,[(3, 4062581855502)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3313346361884,0,18833033336007,[(19, -8500032636020),(7, 5416775807336)],[23,31,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7293183754,0,3250377177113,[(19, 4724180076500),(11, 5416775807336)],[27,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2132301342759,0,13875417972138,[(27, -10625040795025),(23, 5905225095625),(15, 6770969759170)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2538885562837,0,14960729340772,[(7, 8514619003524)],[39,47,55,63,103,111,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,1357840543712,0,9228653177856,[(39, 5905225095625),(15, 10643273754405)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,1184691611003,0,8189759581602,[(39, 6770969759170),(23, 10643273754405)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3646591878,0,1103489466852,[(55, 7086270114750),(47, 8125163711004),(31, 12771928505286)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5741857045546,0,35659459188932,[(7, -4297266927312)],[71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4560812026421,0,30874992757772,[(71, 5905225095625),(15, -5371583659140)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,4387663093712,0,29662950228809,[(71, 6770969759170),(23, -5371583659140)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3206618074587,0,23524289845815,[(87, 7086270114750),(79, 8125163711004),(31, -6445900390968)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3613202294665,0,25016185434527,[(71, 10643273754405),(39, -5371583659140)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2432157275540,0,18103064252486,[(103, 7086270114750),(79, 12771928505286),(47, -6445900390968)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2259008342831,0,16891021723523,[(103, 8125163711004),(87, 12771928505286),(55, -6445900390968)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1077963323706,0,8623706589648,[(119, 8267315133875),(111, 9479357662838),(95, 14900583256167),(63, -7520217122796)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,2128654750881,0,17029238007048,[(95, 7545743265942)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 17029238007048),(127, 8623706589648)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(27, 161, 218893869967651),(26, 37, -505979331887928),(25, 124, -974548221521549),(24, 22, -311120193974878),(23, 28, -444446238624221),(22, 6, -124015162810935),(21, 37, -785171832727782),(20, 8, -202487091602372),(19, 11, -299544761430076),(18, 3, -89132945444619),(17, 37, -154186450634109),(16, 8, -83977146742139),(15, 11, -132990244329208),(14, 3, -50697287652111),(13, 18, -313180734396954),(12, 5, -51785454834539),(11, 5, -106809137139563),(10, 2, -29818254626848),(9, 8, -185154821999212),(8, 2, -30992529774342),(7, 3, -47665887782699),(6, 1, -16091345636581),(5, 3, -76241144662683),(4, 1, -18449789082953),(3, 2, -37943418337852),(2, 1, -18373413917329),(1, 1, -18453435674831),(0, 1, -18375237213268)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,29,[]⟩,⟨11,11,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,15,[]⟩,⟨23,4,[]⟩,⟨27,8,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩]
def batchB014 : List Choice := [⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB014))⟩
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB014))
end NOTTKernel.R02611

namespace NOTTKernel.R02611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02611
