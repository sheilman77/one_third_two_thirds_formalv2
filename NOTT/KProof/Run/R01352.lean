import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨264000000000,2640091882289928,[1,1,1,2,1,3,1,3,2,8,3,11,11,11],[[64961175637881600000,0,1,2],[124716359374807200000,0,2,3],[16932109580773200000000,11,1],[3297013332096000000000,25,6,20,157],[131260414560000000,1,0],[131260414560000000,1,1],[131260414560000000,1,2],[131260414560000000,1,3],[131260414560000000,1,4],[131260414560000000,1,5],[131260414560000000,1,6],[1,33,1,1,16932109580773200000000],[1,34,1,1,660352273650154800000000],[1,33,3,1,16932109580773200000000],[1,34,3,0,8466054790386600000000],[1,33,5,1,16932109580773200000000],[1,34,5,0,16932109580773200000000],[1,33,7,1,33864219161546400000000],[1,34,7,0,11288073053848800000000],[1,33,9,1,16932109580773200000000],[1,34,9,0,16932109580773200000000],[1,33,11,1,33864219161546400000000],[1,34,11,0,11288073053848800000000],[1,33,13,1,33864219161546400000000],[1,34,13,0,16932109580773200000000],[1,33,15,1,101592657484639200000000],[1,34,15,0,12699082185579900000000],[1,33,23,1,33864219161546400000000],[1,34,23,0,11288073053848800000000],[1,33,31,1,135456876646185600000000],[1,34,31,0,12314261513289600000000],[1,33,63,1,135456876646185600000000],[1,34,63,0,12314261513289600000000],[1,33,127,1,135456876646185600000000],[1,34,127,0,12314261513289600000000]]⟩
def wire : List Int := ([7,4,-4360142118152,14,0,0,0,250121776258,0,0,1,1,1,250072056404,-2501334369887,1,0,49719854,2,1,1,250072056404,0,1,0,49719854,3,2,1,250022336550,32068389357,2,2,99439708,1,99439708,5,2,1,250022336550,64136778715,1,1,2460750032052,7,3,1,249972616696] ++ ([42757852476,2,5,149159562,3,149159562,9,2,1,250022336550,64136778715,1,1,4724203961481,11,3,1,249972616696,42757852476,2,9,149159562,3,4724253681335,13,3,1,249972616696,64136778715,2,9,2460799751906,5,149159562,15,4,1,249922896842,48102584036,3,13,198879416,11,198879416,7,198879416,23,4] ++ [1,249922896842,42757852476,1,7,198879416,31,5,1,249873176988,46644929974,2,23,248599270,15,248599270,63,6,1,249823457134,46644929974,1,31,298319124,127,7,1,0,46644929974,1,63,1748764199938]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127],14,127,-4360142118152,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,250121776258,0,1749808316872,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127]⟩] (HAppend.hAppend [⟨1,250072056404,-2501334369887,1749758597018,[(0, 49719854)],[1,3,5,7,9,11,13,15,23,31,63,127]⟩] [⟨2,250072056404,0,1749758597018,[(0, 49719854)],[2,3,7,11,15,23,31,63,127]⟩])) (HAppend.hAppend [⟨3,250022336550,32068389357,1749659157310,[(2, 99439708),(1, 99439708)],[3,7,11,15,23,31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,250022336550,64136778715,1749659157310,[(1, 2460750032052)],[5,7,13,15,23,31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,249972616696,42757852476,1749509997748,[(5, 149159562),(3, 149159562)],[7,15,23,31,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,250022336550,64136778715,1749659157310,[(1, 4724203961481)],[9,11,13,15,31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,249972616696,42757852476,1749509997748,[(9, 149159562),(3, 4724253681335)],[11,15,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,249972616696,64136778715,1749509997748,[(9, 2460799751906),(5, 149159562)],[13,15,31,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,249922896842,48102584036,1749311118332,[(13, 198879416),(11, 198879416),(7, 198879416)],[15,31,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,249922896842,42757852476,1749311118332,[(7, 198879416)],[23,31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,249873176988,46644929974,1749062519062,[(23, 248599270),(15, 248599270)],[31,63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,249823457134,46644929974,1748764199938,[(31, 298319124)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,0,46644929974,0,[(63, 1748764199938)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63]⟩
def initial : Sparse.Cells := [(13, 11, 538442872102),(12, 11, -18697963327216),(11, 11, -18701244837580),(10, 3, -10490010609064),(9, 8, -8213968820484),(8, 2, 1053991665835),(7, 3, 1221055725663),(6, 1, 428248341898),(5, 3, -10490607247312),(4, 1, -1835205587531),(3, 2, -8655849138466),(2, 1, -4360092398298),(1, 1, -6861426768185),(0, 1, -4360142118152)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,62,[]⟩]
def batchB001 : List Choice := [⟨2,35,[]⟩,⟨3,17,[]⟩,⟨5,8,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R01352

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01352

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01352

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01352

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01352

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01352

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R01352

namespace NOTTKernel.R01352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01352
