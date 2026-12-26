import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022125589038,[],[[43804207347230000,7,2,3],[61957926527700000,4,4,5],[2212979905360000000000,5,3,5],[139351004732000000000,25,6,20,157],[31607984340000000,1,0],[31607984340000000,1,1],[31607984340000000,1,2],[31607984340000000,1,3],[31607984340000000,1,4],[31607984340000000,1,5],[31607984340000000,1,6]]⟩
def wire : List Int := (([7,4,-20296409366151,17,0,0,0,2809145683675,0,0,1,1,1,6107718364217,0,1,0,-3298572680542,2,1,1,2805984885241,0,1,0,3160798434,3,2,1,6104557565783,0,2,2,-6597145361084,1,6321596868,5,2,1,635383257445,0,1,1,10944670213544,7,3,1,677327829524] ++ [0,2,5,-125833716237,3,16281689208777,9,2,1,6059018489786,0,1,1,97399748862,11,3,1,6100963061865,0,2,9,-125833716237,3,10783511754,13,3,1,586683383014,0,2,9,16417005320316,5,146099623293,15,4,1,673733325606,0,3,13,-348199770368,11,21708918945036,7,14378015672,23,4]) ++ ([1,9482395301,0,1,7,2671381736892,31,5,1,5887891383,0,2,23,17972519590,15,3339227171115,43,4,1,8885256063556,0,1,11,-11137172006764,47,5,1,3458026327297,0,2,43,27136148681295,15,-13921465008455,63,6,1,2790180893074,0,2,47,4007072605338,31,-16705758010146,111,6,1,667845434223] ++ [0,1,47,16741085358444,127,7,1,0,0,2,111,4674918039561,63,19531266251518]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,111,127],17,127,-20296409366151,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2809145683675,0,13035126314619,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,111,127]⟩] (HAppend.hAppend [⟨1,6107718364217,0,16333698995161,[(0, -3298572680542)],[1,3,5,7,9,11,13,15,23,31,43,47,63,111,127]⟩] [⟨2,2805984885241,0,15199406345547,[(0, 3160798434)],[2,3,7,11,15,23,31,43,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6104557565783,0,21796551706631,[(2, -6597145361084),(1, 6321596868)],[3,7,11,15,23,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,635383257445,0,5389028781617,[(1, 10944670213544)],[5,7,13,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,677327829524,0,5514862497854,[(5, -125833716237),(3, 16281689208777)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,6059018489786,0,22233540962435,[(1, 97399748862)],[9,11,13,15,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6100963061865,0,27873654357523,[(9, -125833716237),(3, 10783511754)],[11,15,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,586683383014,0,5816535642119,[(9, 16417005320316),(5, 146099623293)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,673733325606,0,6164735412487,[(13, -348199770368),(11, 21708918945036),(7, 14378015672)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,9482395301,0,2843480760962,[(7, 2671381736892)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5887891383,0,2825508241372,[(23, 17972519590),(15, 3339227171115)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,8885256063556,0,48552152079300,[(11, -11137172006764)],[43,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3458026327297,0,21416003398005,[(43, 27136148681295),(15, -13921465008455)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2790180893074,0,19531266251518,[(47, 4007072605338),(31, -16705758010146)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,667845434223,0,4674918039561,[(47, 16741085358444)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(111, 4674918039561),(63, 19531266251518)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,43,47,63,111]⟩
def initial : Sparse.Cells := [(16, 33, 75104959083124),(15, 11, -13187777195976),(14, 22, -392819219689467),(13, 11, -197339716138860),(12, 3, -107492419389478),(11, 11, -55793964097719),(10, 3, -22677676299782),(9, 8, -59884022725627),(8, 2, -19584789187371),(7, 3, -74080903369186),(6, 1, -23497582297831),(5, 3, -30691821510458),(4, 1, -12650311833149),(3, 2, -50479054378626),(2, 1, -20293248567717),(1, 1, -23594982046693),(0, 1, -20296409366151)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,13,[]⟩,⟨3,12,[]⟩]
def batchB003 : List Choice := [⟨5,52,[]⟩,⟨7,18,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩]
def batchB010 : List Choice := [⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R01240

namespace NOTTKernel.R01240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01240
