import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨5700240000000000,57014347552639167600,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,4,13,29,29],[[2303457726110820552000000,0,3,4],[101526455909609640000000,0,5,6],[1066707490042794600000000,15],[9528269225867683200000000,1,7],[14934440806084800000000,1,0],[14934440806084800000000,1,1],[14934440806084800000000,1,2],[14934440806084800000000,1,3],[14934440806084800000000,1,4],[14934440806084800000000,1,5],[14934440806084800000000,1,6],[1,33,5,0,32001224701283838000000000000],[1,34,5,1,32001224701283838000000000000],[1,33,7,0,32001224701283838000000000000],[1,34,7,1,10667074900427946000000000000],[1,33,15,0,32001224701283838000000000000],[1,34,15,1,6400244940256767600000000000],[1,33,21,0,32001224701283838000000000000],[1,34,21,1,32001224701283838000000000000],[1,33,23,0,64002449402567676000000000000],[1,34,23,1,16000612350641919000000000000],[1,33,31,0,96003674103851514000000000000],[1,34,31,1,10667074900427946000000000000],[1,33,47,0,32001224701283838000000000000],[1,34,47,1,4571603528754834000000000000],[1,33,63,0,128004898805135352000000000000],[1,34,63,1,8000306175320959500000000000],[1,33,87,0,64002449402567676000000000000],[1,34,87,1,16000612350641919000000000000],[1,33,95,0,160006123506419190000000000000],[1,34,95,1,12308163346647630000000000000],[1,33,127,0,288011022311554542000000000000],[1,34,127,1,9931414562467398000000000000],[1,33,255,0,288011022311554542000000000000],[1,34,255,1,9931414562467398000000000000]]⟩
def wire : List Int := (([8,7,-1115096724715,18,0,0,0,168989556782,0,0,1,1,0,168727560080,0,1,0,261996702,2,1,0,168727560080,0,1,0,261996702,3,2,1,168465563378,0,2,2,523993404,1,523993404,5,2,1,168465563378,-5614013568075,1,1,523993404,7,3,1,168203566676] ++ [-1871337856025,2,5,785990106,3,785990106,11,3,1,168203566676,0,1,3,785990106,15,4,1,167941569974,-1122802713615,2,11,1047986808,7,1047986808,21,3,1,168203566676,-5614013568075,1,5,4041769748879,23,4,1,167941569974,-2807006784038,2,21,1047986808,7,4042031745581,31,5,1,167679573272,-1871337856025,2]) ++ ([23,1309983510,15,1309983510,43,4,1,167941569974,0,1,11,1047986808,47,5,1,167679573272,-802001938297,2,43,1309983510,15,1309983510,63,6,1,167417576570,-1403503392019,2,47,1571980212,31,1571980212,87,5,1,167679573272,-2807006784038,1,23,179419073495,95,6,1,167417576570,-2159235987722,2,87,1571980212] ++ [31,179681070197,127,7,1,167155579868,-1742280072851,2,95,1833976914,63,1833976914,255,8,1,0,-1742280072851,1,127,1337244638944]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,255],18,255,-1115096724715,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,168989556782,0,1344580546600,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,255]⟩] [⟨1,168727560080,0,1344318549898,[(0, 261996702)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,168727560080,0,1344318549898,[(0, 261996702)],[2,3,7,11,15,23,31,43,47,63,87,95,127,255]⟩] [⟨3,168465563378,0,1343794556494,[(2, 523993404),(1, 523993404)],[3,7,11,15,23,31,43,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,168465563378,-5614013568075,1343794556494,[(1, 523993404)],[5,7,15,21,23,31,47,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,168203566676,-1871337856025,1343008566388,[(5, 785990106),(3, 785990106)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,168203566676,0,1343008566388,[(3, 785990106)],[11,15,31,43,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,167941569974,-1122802713615,1341960579580,[(11, 1047986808),(7, 1047986808)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,168203566676,-5614013568075,1343008566388,[(5, 4041769748879)],[21,23,31,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,167941569974,-2807006784038,1341960579580,[(21, 1047986808),(7, 4042031745581)],[23,31,63,87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,167679573272,-1871337856025,1340650596070,[(23, 1309983510),(15, 1309983510)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,167941569974,0,1341960579580,[(11, 1047986808)],[43,47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,167679573272,-802001938297,1340650596070,[(43, 1309983510),(15, 1309983510)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,167417576570,-1403503392019,1339078615858,[(47, 1571980212),(31, 1571980212)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,167679573272,-2807006784038,1340650596070,[(23, 179419073495)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,167417576570,-2159235987722,1339078615858,[(87, 1571980212),(31, 179681070197)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,167155579868,-1742280072851,1337244638944,[(95, 1833976914),(63, 1833976914)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,-1742280072851,0,[(127, 1337244638944)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,87,95,127]⟩
def initial : Sparse.Cells := [(17, 29, 6936131997067),(16, 29, -31843962532309),(15, 13, -7851511922046),(14, 4, 1203677162140),(13, 16, -24045635940780),(12, 7, -13392180987374),(11, 2, -2224953515390),(10, 9, -10678606636798),(9, 4, 486000868160),(8, 1, -2686554553805),(7, 5, -11176397356550),(6, 2, -2227049489006),(5, 3, -8954587801584),(4, 1, -6728324302684),(3, 2, -2228621469218),(2, 1, -1114834728013),(1, 1, -1114834728013),(0, 1, -1115096724715)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩]
def batchB001 : List Choice := [⟨5,95,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,6,[]⟩,⟨15,8,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08882

namespace NOTTKernel.R08882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08882
