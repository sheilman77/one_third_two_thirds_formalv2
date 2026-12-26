import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005857924086,[],[[94343909781100000,4,4,5],[42854200747310000,7,5,6],[1289350513098000000000,5,6,8],[24286037636350000,32,7,20000,171607,9245,3],[14980347808165000000,32,8,200,1849,9245,3],[6508804540000000,1,0],[6508804540000000,1,1],[6508804540000000,1,2],[6508804540000000,1,3],[6508804540000000,1,4],[6508804540000000,1,5],[6508804540000000,1,6],[6508804540000000,1,7],[6508804540000000,1,8]]⟩
def wire : List Int := (([9,7,-30108982402116,20,0,0,0,3487648238444,0,0,1,1,0,3486997357990,0,1,0,650880454,2,1,0,3486997357990,0,1,0,650880454,3,2,1,3486346477536,0,2,2,1301760908,1,1301760908,5,2,1,3486346477536,0,1,1,1301760908,7,3,1,3554377963403] ++ [0,2,5,-204094457601,3,-204094457601,15,4,1,5976901121943,0,1,7,-9690092634160,23,4,1,2541605618818,0,1,7,4051089378340,31,5,1,4964128777358,0,2,23,-12112615792700,15,5063861722925,47,5,1,1500445738674,0,1,15,22382276916345,63,6,1,487673394089,0,2,47,6076634067510]) ++ ([31,26858732299614,79,5,1,7682969290024,0,1,15,-8530340840405,95,6,1,6670196945439,0,2,79,6076634067510,31,-10236409008486,111,6,1,3206513906755,0,2,79,26858732299614,47,-10236409008486,127,7,1,2193741562170,0,3,111,7089406412095,95,31335187682883,63,-11942477176567,191,7,1,1301760908,0,1] ++ [63,3404601432267,255,8,1,1707369928989,0,2,191,-13648545344648,127,3890973065448,351,7,1,4962827016450,0,1,95,11951589502923,383,8,1,486371633181,0,2,351,35811643066152,127,13658959431912,511,9,1,0,0,2,383,4377344698629,255,15366329360901]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511],20,511,-30108982402116,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3487648238444,0,23689061981976,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨1,3486997357990,0,23688411101522,[(0, 650880454)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,3486997357990,0,23688411101522,[(0, 650880454)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨3,3486346477536,0,23687109340614,[(2, 1301760908),(1, 1301760908)],[3,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3486346477536,0,23687109340614,[(1, 1301760908)],[5,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3554377963403,0,23891203798215,[(5, -204094457601),(3, -204094457601)],[7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5976901121943,0,33581296432375,[(7, -9690092634160)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2541605618818,0,19868501955434,[(7, 4051089378340)],[23,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4964128777358,0,31981117748134,[(23, -12112615792700),(15, 5063861722925)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,1500445738674,0,11199019516030,[(15, 22382276916345)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,487673394089,0,5122385448520,[(47, 6076634067510),(31, 26858732299614)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7682969290024,0,51984442842250,[(15, -8530340840405)],[79,95,111,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6670196945439,0,49371491813424,[(79, 6076634067510),(31, -10236409008486)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3206513906755,0,25125710542636,[(79, 26858732299614),(47, -10236409008486)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,2193741562170,0,18036304130541,[(111, 7089406412095),(95, 31335187682883),(63, -11942477176567)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1301760908,0,1717784016253,[(63, 3404601432267)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,1707369928989,0,15366329360901,[(191, -13648545344648),(127, 3890973065448)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4962827016450,0,40188987764781,[(95, 11951589502923)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,486371633181,0,4377344698629,[(351, 35811643066152),(127, 13658959431912)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 4377344698629),(255, 15366329360901)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(19, 66, 41032491914616),(18, 33, -84660596020242),(17, 9, -301148936687754),(16, 33, -525848156029632),(15, 9, -62763128204808),(14, 24, -433631473293744),(13, 6, -148584523013886),(12, 9, -408713242214061),(11, 3, -145594673078760),(10, 9, -93404541095211),(9, 3, -52856819808510),(8, 6, -219930017286915),(7, 3, -78780104520045),(6, 3, -120003650557545),(5, 3, -90933372655065),(4, 1, -30107029760754),(3, 2, -60214059521508),(2, 1, -30108331521662),(1, 1, -30108331521662),(0, 1, -30108982402116)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,12,[]⟩,⟨15,10,[]⟩,⟨23,13,[]⟩,⟨31,8,[]⟩,⟨47,10,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB012 : List Choice := [⟨191,2,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R10325

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10325

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10325

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10325

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10325

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10325

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R10325

namespace NOTTKernel.R10325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10325
