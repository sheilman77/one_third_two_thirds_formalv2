import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001724119569,[],[[402121998152400000,0,1,2],[535237751071800000,0,2,3],[3132012538790000,7,2,3],[313201253879000000,27,9418],[1915688410000000,1,0],[1915688410000000,1,1],[1915688410000000,1,2],[1915688410000000,1,3],[1915688410000000,1,4],[1915688410000000,1,5],[1915688410000000,1,6],[1915688410000000,1,7],[1915688410000000,1,8]]⟩
def wire : List Int := (([9,6,-5984321304925,18,0,0,0,314925373447,-1879207523274,0,1,1,0,392579976258,-1879207523274,1,0,-77654602811,2,1,1,314733804606,0,1,0,191568841,3,2,1,392388407417,0,2,2,-155309205622,1,383137682,5,2,1,1340981887,-1879207523274,1,1,4803697970266,7,3,1,1149413046] ++ [0,2,5,574706523,3,1173716983113,9,2,1,705589661296,-1879207523274,1,1,4726358140642,11,3,1,705398092455,0,2,9,574706523,3,4413348455604,13,3,1,314350666925,-1879207523274,2,9,5194936964637,5,-939029055114,15,4,1,314159098084,0,3,13,766275364,11,1564955977484,7,-1252038740152,23,4]) ++ ([1,957844205,0,1,7,766275364,31,5,1,313967529243,0,2,23,-1565048425190,15,957844205,63,6,1,313775960402,0,1,31,1149413046,95,6,1,313775960402,0,1,31,1149413046,127,7,1,313584391561,0,2,95,1340981887,63,1340981887,191,7,1,313584391561,0,1] ++ [63,1340981887,255,8,1,313392822720,0,2,191,1532550728,127,1532550728,511,9,1,0,0,1,255,2820535404480]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,511],18,511,-5984321304925,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,314925373447,-1879207523274,2278875546647,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,511]⟩] [⟨1,392579976258,-1879207523274,2434376321110,[(0, -77654602811)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,314733804606,0,2278683977806,[(0, 191568841)],[2,3,7,11,15,23,31,63,95,127,191,255,511]⟩] [⟨3,392388407417,0,2433993183428,[(2, -155309205622),(1, 383137682)],[3,7,11,15,23,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1340981887,-1879207523274,1260850906838,[(1, 4803697970266)],[5,7,13,15,23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1149413046,0,1260276200315,[(5, 574706523),(3, 1173716983113)],[7,15,23,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,705589661296,-1879207523274,4391046878353,[(1, 4726358140642)],[9,11,13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,705398092455,0,4390472171830,[(9, 574706523),(3, 4413348455604)],[11,15,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,314350666925,-1879207523274,2826282469710,[(9, 5194936964637),(5, -939029055114)],[13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,314159098084,0,2825516194346,[(13, 766275364),(11, 1564955977484),(7, -1252038740152)],[15,31,63,95,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,957844205,0,1259509924951,[(7, 766275364)],[23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,313967529243,0,2824558350141,[(23, -1565048425190),(15, 957844205)],[31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,313775960402,0,2823408937095,[(31, 1149413046)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,313775960402,0,2823408937095,[(31, 1149413046)],[95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,313584391561,0,2822067955208,[(95, 1340981887),(63, 1340981887)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,313584391561,0,2822067955208,[(63, 1340981887)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,313392822720,0,2820535404480,[(191, 1532550728),(127, 1532550728)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 2820535404480)],[511]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(17, 33, 6165824427933),(16, 33, -86911843919907),(15, 11, -28987472697977),(14, 22, -57974945395954),(13, 11, -29002223498734),(12, 11, -29002223498734),(11, 11, -29014867042240),(10, 3, -11109002150389),(9, 8, -13218382369921),(8, 2, -2096402841589),(7, 3, -4709377861123),(6, 1, -3214825290368),(5, 3, -11111300976481),(4, 1, -3137485460744),(3, 2, -12201031711760),(2, 1, -5984129736084),(1, 1, -7941183431010),(0, 1, -7863528828199)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,26,[]⟩,⟨5,36,[]⟩,⟨7,18,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def batchB013 : List Choice := [⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB013))⟩
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB013))
end NOTTKernel.R06590

namespace NOTTKernel.R06590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06590
