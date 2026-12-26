import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002438570596,[],[[475392670157100000,0,4,5],[475691847419600000,0,5,6],[24457741211650000000,25,6,20,157],[3483672280000000,1,0],[3483672280000000,1,1],[3483672280000000,1,2],[3483672280000000,1,3],[3483672280000000,1,4],[3483672280000000,1,5],[3483672280000000,1,6]]⟩
def wire : List Int := ([7,1,-7026705153780,15,0,0,0,491593394829,0,0,1,1,1,491245027601,0,1,0,348367228,2,1,1,491245027601,0,1,0,348367228,3,2,1,490896660373,0,2,2,696734456,1,696734456,5,2,1,490896660373,0,1,1,696734456,7,3,1,490548293145] ++ ([0,2,5,1045101684,3,1045101684,15,4,1,490199925917,0,1,7,1393468912,31,5,1,489851558689,0,1,15,1741836140,39,4,1,490199925917,0,1,7,4755320170483,47,5,1,489851558689,0,2,39,1741836140,15,4755668537711,63,6,1,489503191461,0,2,47,2090203368] ++ [31,2090203368,79,5,1,696734456,0,1,15,7204434431501,95,6,1,348367228,0,2,79,2090203368,31,7693937622962,111,6,1,348367228,0,2,79,4756016904939,47,2937019148766,127,7,1,0,0,3,111,2438570596,95,2438570596,63,3426522340227]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,79,95,111,127],15,127,-7026705153780,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,491593394829,0,3433838052015,[],[0,1,2,3,5,7,15,31,39,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,491245027601,0,3433489684787,[(0, 348367228)],[1,3,5,7,15,31,39,47,63,79,95,111,127]⟩] [⟨2,491245027601,0,3433489684787,[(0, 348367228)],[2,3,7,15,31,39,47,63,79,95,111,127]⟩])) (HAppend.hAppend [⟨3,490896660373,0,3432792950331,[(2, 696734456),(1, 696734456)],[3,7,15,31,39,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,490896660373,0,3432792950331,[(1, 696734456)],[5,7,15,31,39,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,490548293145,0,3431747848647,[(5, 1045101684),(3, 1045101684)],[7,15,31,39,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,490199925917,0,3430354379735,[(7, 1393468912)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,489851558689,0,3428612543595,[(15, 1741836140)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,490199925917,0,2941199555502,[(7, 4755320170483)],[39,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,489851558689,0,2939457719362,[(39, 1741836140),(15, 4755668537711)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,489503191461,0,3426522340227,[(47, 2090203368),(31, 2090203368)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,696734456,0,4528773964,[(15, 7204434431501)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,348367228,0,2438570596,[(79, 2090203368),(31, 7693937622962)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,348367228,0,2438570596,[(79, 4756016904939),(47, 2937019148766)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,0,0,0,[(111, 2438570596),(95, 2438570596),(63, 3426522340227)],[127]⟩])))))).toArray,[1,2,3,5,7,15,31,39,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(14, 24, 17620105040076),(13, 9, 18828486794682),(12, 6, 2567283392913),(11, 3, 543638850003),(10, 9, -34650944768502),(9, 6, -13605317662734),(8, 3, -6807884339787),(7, 3, -21064438936080),(6, 3, -21069664444500),(5, 3, -21073844851236),(4, 1, -7025660052096),(3, 2, -14051320104192),(2, 1, -7026356786552),(1, 1, -7026356786552),(0, 1, -7026705153780)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,66,[64]⟩]
def batchB001 : List Choice := [⟨2,46,[44]⟩,⟨3,26,[24]⟩]
def batchB003 : List Choice := [⟨5,24,[22]⟩,⟨7,10,[8]⟩,⟨15,8,[4]⟩,⟨31,6,[1,3,5]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07895

namespace NOTTKernel.R07895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07895
