import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,5,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003879462729,[],[[495489200566000000,0,4,5],[411966668672000000,0,5,6],[22716082135650000,2,1,2],[1679802219600000,4,5,6],[22716082135650000000,25,6,20,157],[5542089610000000,1,0],[5542089610000000,1,1],[5542089610000000,1,2],[5542089610000000,1,3],[5542089610000000,1,4],[5542089610000000,1,5],[5542089610000000,1,6]]⟩
def wire : List Int := (([7,1,-6306901430504,16,0,0,0,458201105438,0,0,1,1,1,457646896477,0,1,0,554208961,2,1,1,3325253764,0,1,0,454875851674,3,2,1,2771044803,0,2,2,1108417922,1,909751703348,5,2,1,912637226245,0,1,1,-909980659536,7,3,1,457761374571] ++ [0,2,5,1364627555022,3,-1364970989304,15,4,1,458430061626,0,1,7,-2674748220,31,5,1,457875852665,0,1,15,2771044805,37,3,1,894062099073,0,1,5,5010617387176,39,4,1,439186247399,0,2,37,1819503406696,7,5029192514348,47,5,1,439854934454,0,2,39,-3343435275]) ++ ([15,5047767641520,63,6,1,439300725493,0,2,47,3325253766,31,111450763032,79,5,1,19129336133,0,1,15,6316170314185,95,6,1,18575127172,0,2,79,3325253766,31,6755471039678,111,6,1,554208961,0,2,79,5066342768692,47,2635804352958,127,7,1,0,0,3,111,3879462727] ++ [95,130025890204,63,3075105078451]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,37,39,47,63,79,95,111,127],16,127,-6306901430504,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,458201105438,0,2277665418360,[],[0,1,2,3,5,7,15,31,37,39,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,457646896477,0,2731432852112,[(0, 554208961)],[1,3,5,7,15,31,37,39,47,63,79,95,111,127]⟩] [⟨2,3325253764,0,1822789566686,[(0, 454875851674)],[2,3,7,15,31,39,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2771044803,0,1821681148764,[(2, 1108417922),(1, 909751703348)],[3,7,15,31,39,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,912637226245,0,4551279693090,[(1, -909980659536)],[5,7,15,31,37,39,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,457761374571,0,3186652138068,[(5, 1364627555022),(3, -1364970989304)],[7,15,31,39,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,458430061626,0,3189326886288,[(7, -2674748220)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,457875852665,0,3186555841483,[(15, 2771044805)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,894062099073,0,4455843787106,[(5, 5010617387176)],[37,39,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,439186247399,0,2636340380410,[(37, 1819503406696),(7, 5029192514348)],[39,47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,439854934454,0,2639683815685,[(39, -3343435275),(15, 5047767641520)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,439300725493,0,3075105078451,[(47, 3325253766),(31, 111450763032)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,19129336133,0,133351143970,[(15, 6316170314185)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,18575127172,0,130025890204,[(79, 3325253766),(31, 6755471039678)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,554208961,0,3879462727,[(79, 5066342768692),(47, 2635804352958)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 3879462727),(95, 130025890204),(63, 3075105078451)],[127]⟩])))))).toArray,[1,2,3,5,7,15,31,37,39,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(15, 26, 24748539570006),(14, 10, 22925955918010),(13, 6, -441145499554),(12, 3, -888668285873),(11, 10, -29306271601454),(10, 7, -9835034572899),(9, 4, -5127784527931),(8, 1, -2205710493903),(7, 3, -19828866094013),(6, 3, -19837179228428),(5, 3, -19829154983768),(4, 1, -7216327881079),(3, 2, -11247512679103),(2, 1, -5852025578830),(1, 1, -6306347221543),(0, 1, -6306901430504)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[60]⟩]
def batchB001 : List Choice := [⟨2,78,[74]⟩]
def batchB002 : List Choice := [⟨3,28,[27]⟩,⟨5,14,[13]⟩,⟨7,9,[8]⟩,⟨15,5,[4]⟩,⟨31,4,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[1,2,4]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07884

namespace NOTTKernel.R07884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,5,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07884
