import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37803760017453360,[1,1,1,2,1,3,2,5,5,1,4,9,14],[[1556474645944512000000,0,4,5],[682808036152032000000,15],[15067362275469000000000,1,5],[2449028980225800000,7,4,5],[6266695755600000000,1,0],[6266695755600000000,1,1],[6266695755600000000,1,2],[6266695755600000000,1,3],[6266695755600000000,1,4],[1,33,5,0,20484241084560960000000000],[1,34,5,1,20484241084560960000000000],[1,33,7,0,20484241084560960000000000],[1,34,7,1,6828080361520320000000000],[1,33,15,0,20484241084560960000000000],[1,34,15,1,4096848216912192000000000],[1,33,31,0,20484241084560960000000000],[1,34,31,1,4096848216912192000000000],[1,33,37,0,20484241084560960000000000],[1,34,37,1,20484241084560960000000000],[1,33,39,0,40968482169121920000000000],[1,34,39,1,10242120542280480000000000],[1,33,47,0,61452723253682880000000000],[1,34,47,1,6828080361520320000000000],[1,33,63,0,81936964338243840000000000],[1,34,63,1,5852640309874560000000000]]⟩
def wire : List Int := ([6,7,-2487446554924,13,0,0,0,399436395614,0,0,1,1,0,399270610012,0,1,0,165785602,2,1,0,399270610012,0,1,0,165785602,3,2,1,399104824410,0,2,2,331571204,1,331571204,5,2,1,415208161792,-5419111398032,1,1,-31875103560,7,3,1,415042376190] ++ ([-1806370466011,2,5,497356806,3,-47812655340,11,3,1,398939038808,0,1,3,497356806,15,4,1,414876590588,-1083822279607,2,11,-63750207120,7,663142408,31,5,1,333818341144,-1083822279607,1,15,405291247220,37,3,1,81389820648,-5419111398032,1,5,5119112816936,39,4,1,81224035046,-2709555699016,2,37,663142408] ++ [7,5452931158080,47,5,1,81058249444,-1806370466011,2,39,828928010,15,5786749499224,63,6,1,0,-1548317542295,2,47,486349496664,31,2002910046864]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,31,37,39,47,63],13,63,-2487446554924,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,399436395614,0,2345445800576,[],[0,1,2,3,5,7,11,15,31,37,39,47,63]⟩] [⟨1,399270610012,0,2345280014974,[(0, 165785602)],[1,3,5,7,11,15,31,37,39,47,63]⟩]) (HAppend.hAppend [⟨2,399270610012,0,2345280014974,[(0, 165785602)],[2,3,7,11,15,31,39,47,63]⟩] (HAppend.hAppend [⟨3,399104824410,0,2344948443770,[(2, 331571204),(1, 331571204)],[3,7,11,15,31,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,415208161792,-5419111398032,2409361793298,[(1, -31875103560)],[5,7,15,31,37,39,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,415042376190,-1806370466011,2408864436492,[(5, 497356806),(3, -47812655340)],[7,15,31,39,47,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,398939038808,0,2344451086964,[(3, 497356806)],[11,15,31,47,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,414876590588,-1083822279607,2408201294084,[(11, -63750207120),(7, 663142408)],[15,31,47,63]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,333818341144,-1083822279607,2002910046864,[(15, 405291247220)],[31,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,81389820648,-5419111398032,487841567082,[(5, 5119112816936)],[37,39,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,81224035046,-2709555699016,487178424674,[(37, 663142408),(7, 5452931158080)],[39,47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,81058249444,-1806370466011,486349496664,[(39, 828928010),(15, 5786749499224)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,0,-1548317542295,0,[(47, 486349496664),(31, 2002910046864)],[63]⟩])))))).toArray,[3,5,7,11,15,31,37,39,47]⟩
def initial : Sparse.Cells := [(12, 14, 9676807108872),(11, 9, 11364363459139),(10, 4, 533008541646),(9, 1, -2819154453978),(8, 5, -16079252054567),(7, 5, -18105708290667),(6, 2, -4972903682624),(5, 3, -13007293621025),(4, 1, -7938267270914),(3, 2, -4973898396236),(2, 1, -2487280769322),(1, 1, -2487280769322),(0, 1, -2487446554924)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[5]⟩]
def hB001P00000_1 : List Nat := [1,2,3,4,15,16,21,27,28,33,34,35,40,48,49,50,52,54,55,57,58,59,61,65,66,72,73,78,79,80,82,84,85,86,88,89,90,92,93,94]
def hB001P00000_2 : List Nat := [101,102,108,109,114,115,116,118,120,121,122,124,125,126,128,129,130,131,132,133,134]
def batchB001 : List Choice := [⟨5,145,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,12,[1,4,5,10,11]⟩,⟨11,4,[3]⟩,⟨15,4,[2,3]⟩,⟨31,3,[1,2]⟩,⟨37,52,[1,2,3,4,5,6,7,8,9,10,11,12,13,19,23,27,28,33,34,39,41,43,45,47]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 8, 783810417484850321137561155457574265146689062604519569671475816776563211694199270886643067647025225337613847168866689367260136277413023756004334157321678128813502619264484336971863304686325566999390779318215851514562071473968323911009600309942252961804)] 5 651177234544645)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 122 [(281474976710656, 4, 1202595831560974247754283272443671247263724993734982471025022514225485674391134990715157562343727018923674067166741735146135564)] 1 39),(Sparse.frame 123 [(1125899906842624, 4, 503148243950727247342060944390402000927319869255674723808226114060574960114149659979990795358878507022055283506176347279427200933900)] 1 39),(Sparse.frame 124 [(562949953421312, 4, 4084777922304861323572399388598918558346518389945112394157791795920443238084136580479595992102255046836857670394215022489484173324)] 1 39),(Sparse.frame 125 [(562949953421312, 4, 4238710188744666027284947647466767780450413937648455531284237666206941546458198287587062668446982456244904288414690805774809960460)] 1 39),(Sparse.frame 127 [(140737488355328, 8, 783810417484850321137561155457574265146689062604519569671475816776563211694199270886643067647025225337613847168866689367260136277413023756004334157321678128813502619264484336971863304686325566999390779318215851514562071473968323911009600309942252961804)] 4 317957634055)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 145 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09782

namespace NOTTKernel.R09782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09782
