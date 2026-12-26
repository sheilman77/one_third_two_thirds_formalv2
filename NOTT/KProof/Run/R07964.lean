import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013635908181,[],[[375000000000000000,26,7,20000,163707],[125000000000000000000,26,8,20,177],[15151009090000000,1,0],[15151009090000000,1,1],[15151009090000000,1,2],[15151009090000000,1,3],[15151009090000000,1,4],[15151009090000000,1,5],[15151009090000000,1,6],[15151009090000000,1,7],[15151009090000000,1,8]]⟩
def wire : List Int := ([9,1,-83601849386045,15,0,0,0,10013635908181,0,0,1,1,1,10012120807272,0,1,0,1515100909,2,1,1,10012120807272,0,1,0,1515100909,3,2,1,10010605706363,0,2,2,3030201818,1,3030201818,5,2,1,10010605706363,0,1,1,3030201818,7,3,1,10009090605454] ++ ([0,2,5,4545302727,3,4545302727,15,4,1,10007575504545,0,1,7,6060403636,31,5,1,10006060403636,0,1,15,7575504545,47,5,1,10006060403636,0,1,15,7575504545,63,6,1,10004545302727,0,2,47,9090605454,31,9090605454,95,6,1,10004545302727,0,1,31,9090605454] ++ [127,7,1,10003030201818,0,2,95,10605706363,63,10605706363,255,8,1,2501515100909,0,1,127,60012120807272,383,8,1,7501515100909,0,1,127,20012120807272,511,9,1,0,0,2,383,67513635908181,255,22513635908181]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,383,511],15,511,-83601849386045,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,10013635908181,0,82568179540905,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,383,511]⟩] (HAppend.hAppend [⟨1,10012120807272,0,82566664439996,[(0, 1515100909)],[1,3,5,7,15,31,47,63,95,127,255,383,511]⟩] [⟨2,10012120807272,0,82566664439996,[(0, 1515100909)],[2,3,7,15,31,47,63,95,127,255,383,511]⟩])) (HAppend.hAppend [⟨3,10010605706363,0,82563634238178,[(2, 3030201818),(1, 3030201818)],[3,7,15,31,47,63,95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,10010605706363,0,82563634238178,[(1, 3030201818)],[5,7,15,31,47,63,95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,10009090605454,0,82559088935451,[(5, 4545302727),(3, 4545302727)],[7,15,31,47,63,95,127,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,10007575504545,0,82553028531815,[(7, 6060403636)],[15,31,47,63,95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,10006060403636,0,82545453027270,[(15, 7575504545)],[31,63,95,127,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,10006060403636,0,82545453027270,[(15, 7575504545)],[47,63,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10004545302727,0,82536362421816,[(47, 9090605454),(31, 9090605454)],[63,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,10004545302727,0,82536362421816,[(31, 9090605454)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,10003030201818,0,82525756715453,[(95, 10605706363),(63, 10605706363)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,2501515100909,0,22513635908181,[(127, 60012120807272)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,7501515100909,0,67513635908181,[(127, 20012120807272)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(383, 67513635908181),(255, 22513635908181)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,383]⟩
def initial : Sparse.Cells := [(14, 18, 26393942787480),(13, 9, -571925751779889),(12, 9, -211925751779889),(11, 9, -752034839045337),(10, 3, -250710096800868),(9, 6, -501420193601736),(8, 3, -250737368617230),(7, 3, -250737368617230),(6, 3, -250760095130865),(5, 3, -250778276341773),(4, 1, -83597304083318),(3, 2, -167194608166636),(2, 1, -83600334285136),(1, 1, -83600334285136),(0, 1, -83601849386045)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07964

namespace NOTTKernel.R07964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07964

namespace NOTTKernel.R07964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07964

namespace NOTTKernel.R07964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07964

namespace NOTTKernel.R07964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07964

namespace NOTTKernel.R07964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07964

namespace NOTTKernel.R07964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07964
