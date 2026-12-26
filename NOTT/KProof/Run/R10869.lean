import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,0,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002281154215,[],[[55547200592800000,0,2,3],[557509480724100000,0,3,4],[347736775565300000,0,4,5],[2514041688500000,2,2,3],[3151707845330000000,1,5],[2699400524500000,4,4,5],[3801923690000000,1,0],[3801923690000000,1,1],[3801923690000000,1,2],[3801923690000000,1,3],[3801923690000000,1,4]]⟩
def wire : List Int := (([6,3,-5490195818621,16,0,0,0,319036909958,0,0,1,1,1,318656717589,0,1,0,380192369,3,2,1,318276525220,0,1,1,760384738,5,2,1,267995691450,0,1,1,101322052278,7,3,1,267615499081,0,2,5,1140577107,3,151983078417,11,3,1,368177166621] ++ [0,1,3,405770081725,15,4,1,319481304064,0,2,11,194783450228,7,-207463219932,16,1,1,289697548763,0,1,0,5604434168436,17,2,1,289317356394,0,2,16,760384738,1,5633773529631,19,3,1,288937164025,0,2,17,1140577107,3,5663112890826,21,3,1,238656330255,0,2]) ++ ([17,151983078417,5,5663112890826,23,4,1,238276137886,0,3,21,1520769476,19,202644104556,7,5692452252021,27,4,1,338837805426,0,2,19,355869440324,11,117357444780,31,5,1,290141942869,0,3,27,243479312785,23,-259329024915,15,146696805975,47,5,1,29339361195,0,1,15,4928077469998,63,6] ++ [1,0,0,2,47,176036167170,31,1740851657214]))
def view : Image := ⟨[0,1,3,5,7,11,15,16,17,19,21,23,27,31,47,63],16,63,-5490195818621,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,319036909958,0,1782928065011,[],[0,1,3,5,7,11,15,16,17,19,21,23,27,31,47,63]⟩] (HAppend.hAppend [⟨1,318656717589,0,1782547872642,[(0, 380192369)],[1,3,5,7,11,15,17,19,21,23,27,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,318276525220,0,1832068321674,[(1, 760384738)],[3,7,11,15,19,23,27,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨3,267995691450,0,1681225820364,[(1, 101322052278)],[5,7,15,21,23,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,267615499081,0,1680085243257,[(5, 1140577107),(3, 151983078417)],[7,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,368177166621,0,2082331913417,[(3, 405770081725)],[11,15,27,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,319481304064,0,1887548463189,[(11, 194783450228),(7, -207463219932)],[15,31,47,63]⟩]) (HAppend.hAppend [⟨7,289697548763,0,1635786864930,[(0, 5604434168436)],[16,17,19,21,23,27,31,63]⟩] [⟨8,289317356394,0,1635026480192,[(16, 760384738),(1, 5633773529631)],[17,19,21,23,27,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,288937164025,0,1684166736855,[(17, 1140577107),(3, 5663112890826)],[19,23,27,31,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,238656330255,0,1483043401775,[(17, 151983078417),(5, 5663112890826)],[21,23,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,238276137886,0,1481522632299,[(21, 1520769476),(19, 202644104556),(7, 5692452252021)],[23,31,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,338837805426,0,1984330969999,[(19, 355869440324),(11, 117357444780)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,290141942869,0,1740851657214,[(27, 243479312785),(23, -259329024915),(15, 146696805975)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,29339361195,0,176036167170,[(15, 4928077469998)],[47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(47, 176036167170),(31, 1740851657214)],[63]⟩])))))).toArray,[1,3,5,7,11,15,16,17,19,21,23,27,31,47]⟩
def initial : Sparse.Cells := [(15, 18, 7791572187352),(14, 3, -1243620899395),(13, 15, -17605690272973),(12, 4, -3463023952579),(11, 8, 2545811519250),(10, 3, 837542111618),(9, 3, 435295441458),(8, 2, 258956637932),(7, 1, 114238349815),(6, 3, -16027853309389),(5, 1, -5083285159789),(4, 2, -10724425159964),(3, 1, -5388493573974),(2, 1, -5489055241514),(1, 1, -5489815626252),(0, 1, -5490195818621)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,53,[51,52]⟩,⟨3,20,[18,19]⟩,⟨5,19,[13,14,16,17,18]⟩]
def batchB003 : List Choice := [⟨7,10,[4,5,7,8,9]⟩,⟨11,13,[1,10,11]⟩,⟨15,7,[1,2,5,6]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[1,2,3,4,5,6,7]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10869

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10869

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10869

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10869

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10869

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10869

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10869

namespace NOTTKernel.R10869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,0,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10869
