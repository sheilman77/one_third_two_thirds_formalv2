import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018808057449,[],[[50000000000000000,7,5,6],[201861169102000000000,5,6,8],[47981388308980000000,32,8,100,953,9530,5],[20897841610000000,1,0],[20897841610000000,1,1],[20897841610000000,1,2],[20897841610000000,1,3],[20897841610000000,1,4],[20897841610000000,1,5],[20897841610000000,1,6],[20897841610000000,1,7],[20897841610000000,1,8]]⟩
def wire : List Int := (([9,7,-44180132313853,22,0,0,0,4816946888347,0,0,1,1,0,4814857104186,0,1,0,2089784161,2,1,0,4814857104186,0,1,0,2089784161,3,2,1,4812767320025,0,2,2,4179568322,1,4179568322,5,2,1,4812767320025,0,1,1,4179568322,7,3,1,4810677535864] ++ [0,2,5,6269352483,3,6269352483,11,3,1,4810677535864,0,1,3,6269352483,15,4,1,6253198920805,0,2,11,-5770085539764,7,-5770085539764,21,3,1,4810677535864,0,1,5,6269352483,23,4,1,4808587751703,0,2,21,8359136644,7,8359136644,31,5,1,6251109136644,0,2]) ++ ([23,-7212606924705,15,10448920805,47,5,1,8359136644,0,1,15,31224198920805,63,6,1,6269352483,0,2,47,12538704966,31,37469038704966,79,5,1,10847386798440,0,1,15,-22970939388175,95,6,1,10845297014279,0,2,79,12538704966,31,-27565127265810,111,6,1,4602547014279,0,2,79,37469038704966] ++ ([47,-27565127265810,127,7,1,4600457230118,0,3,111,14628489127,95,43713878489127,63,-32159315143445,159,6,1,6249019352483,0,1,31,12538704966,191,7,1,4179568322,0,2,159,43713878489127,63,14628489127,223,7,1,10843207230118,0,2,159,-32159315143445,95,14628489127,255,8,1,4598367445957,0,3] ++ [223,49958718273288,191,-36753503021080,127,16718273288,511,9,1,0,0,1,255,41385307013613])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,511],22,511,-44180132313853,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4816946888347,0,30125623272633,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] [⟨1,4814857104186,0,30123533488472,[(0, 2089784161)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,4814857104186,0,30123533488472,[(0, 2089784161)],[2,3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,4812767320025,0,30119353920150,[(2, 4179568322),(1, 4179568322)],[3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4812767320025,0,30119353920150,[(1, 4179568322)],[5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4810677535864,0,30113084567667,[(5, 6269352483),(3, 6269352483)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4810677535864,0,30113084567667,[(3, 6269352483)],[11,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6253198920805,0,35883170107431,[(11, -5770085539764),(7, -5770085539764)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4810677535864,0,34911223398565,[(5, 6269352483)],[21,23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4808587751703,0,34902864261921,[(21, 8359136644),(7, 8359136644)],[23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6251109136644,0,42115471186626,[(23, -7212606924705),(15, 10448920805)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,8359136644,0,4658971186626,[(15, 31224198920805)],[47,63,111,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6269352483,0,4646432481660,[(47, 12538704966),(31, 37469038704966)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,10847386798440,0,78885692480994,[(15, -22970939388175)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,10845297014279,0,85115903776028,[(79, 12538704966),(31, -27565127265810)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,4602547014279,0,41416653776028,[(79, 37469038704966),(47, -27565127265810)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4600457230118,0,41402025286901,[(111, 14628489127),(95, 43713878489127),(63, -32159315143445)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,6249019352483,0,48345682481660,[(31, 12538704966)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,4179568322,0,4631803992533,[(159, 43713878489127),(63, 14628489127)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,10843207230118,0,91344025286901,[(159, -32159315143445),(95, 14628489127)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,4598367445957,0,41385307013613,[(223, 49958718273288),(191, -36753503021080),(127, 16718273288)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨21,0,0,0,[(255, 41385307013613)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(21, 84, 170225725923816),(20, 84, -3306140063219676),(19, 23, -1811929767104167),(18, 23, -272787839129135),(17, 9, -455010668382328),(16, 38, -1525777702172102),(15, 10, -408590936627580),(14, 14, -1067690061278612),(13, 5, -364543092684130),(12, 14, -211406875996728),(11, 5, -93567401139230),(10, 9, -455123516727022),(9, 4, -176636937888972),(8, 1, -44167593608887),(7, 5, -249688395743255),(6, 2, -88335187217774),(5, 3, -132502780826661),(4, 1, -44173862961370),(3, 2, -88347725922740),(2, 1, -44178042529692),(1, 1, -44178042529692),(0, 1, -44180132313853)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,83,[]⟩]
def batchB001 : List Choice := [⟨5,68,[]⟩]
def batchB002 : List Choice := [⟨7,48,[]⟩,⟨11,46,[]⟩]
def batchB004 : List Choice := [⟨15,30,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R09300

namespace NOTTKernel.R09300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09300
