import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086129974000,[],[[50000000000000000,7,5,6],[625150000000000000000,5,6,7],[218742500000000000000,25,7,20,173],[107662467500000000,1,0],[107662467500000000,1,1],[107662467500000000,1,2],[107662467500000000,1,3],[107662467500000000,1,4],[107662467500000000,1,5],[107662467500000000,1,6],[107662467500000000,1,7]]⟩
def wire : List Int := ([8,1,-35639924157727,15,0,0,0,4460979974000,0,0,1,1,1,4450213727250,0,1,0,10766246750,2,1,1,4450213727250,0,1,0,10766246750,3,2,1,4439447480500,0,2,2,21532493500,1,21532493500,5,2,1,4439447480500,0,1,1,21532493500,7,3,1,4428681233750] ++ ([0,2,5,32298740250,3,32298740250,15,4,1,6285814987000,0,1,7,-7428535013000,31,5,1,6275048740250,0,1,15,53831233750,63,6,1,21532493500,0,1,31,37521097480500,79,5,1,10024748740250,0,1,15,-18694668766250,95,6,1,10013982493500,0,2,79,64597480500,31,-22433602519500] ++ [127,7,1,3760466246750,0,2,95,43774613727250,63,-26172536272750,207,6,1,6264282493500,0,1,79,22562797480500,223,7,1,6253516246750,0,2,207,75363727250,95,26323263727250,255,8,1,0,0,2,223,50028129974000,127,30083729974000]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,207,223,255],15,255,-35639924157727,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4460979974000,0,34122184883000,[],[0,1,2,3,5,7,15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend [⟨1,4450213727250,0,34111418636250,[(0, 10766246750)],[1,3,5,7,15,31,63,79,95,127,207,223,255]⟩] [⟨2,4450213727250,0,34111418636250,[(0, 10766246750)],[2,3,7,15,31,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend [⟨3,4439447480500,0,34089886142750,[(2, 21532493500),(1, 21532493500)],[3,7,15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4439447480500,0,34089886142750,[(1, 21532493500)],[5,7,15,31,63,79,95,127,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4428681233750,0,34057587402500,[(5, 32298740250),(3, 32298740250)],[7,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6285814987000,0,41486122415500,[(7, -7428535013000)],[15,31,63,79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6275048740250,0,41432291181750,[(15, 53831233750)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,21532493500,0,3911193701250,[(31, 37521097480500)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10024748740250,0,72666291181750,[(15, -18694668766250)],[79,95,127,207,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,10013982493500,0,73858343701250,[(79, 64597480500),(31, -22433602519500)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3760466246750,0,30083729974000,[(95, 43774613727250),(63, -26172536272750)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨12,6264282493500,0,50103493701250,[(79, 22562797480500)],[207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6253516246750,0,50028129974000,[(207, 75363727250),(95, 26323263727250)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(223, 50028129974000),(127, 30083729974000)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(14, 18, 167503093054914),(13, 9, -340294223238543),(12, 3, -117407198927931),(11, 9, -213209423238543),(10, 6, -381052697855862),(9, 3, -185095591369431),(8, 3, -16286798927931),(7, 3, -128850091369431),(6, 3, -129011585070681),(5, 3, -106725980031681),(4, 1, -35607625417477),(3, 2, -71215250834954),(2, 1, -35629157910977),(1, 1, -35629157910977),(0, 1, -35639924157727)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07981

namespace NOTTKernel.R07981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07981

namespace NOTTKernel.R07981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07981

namespace NOTTKernel.R07981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07981

namespace NOTTKernel.R07981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07981

namespace NOTTKernel.R07981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07981

namespace NOTTKernel.R07981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07981
