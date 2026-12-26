import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,21,85],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006270784505,[],[[804806149618900000,0,5,6],[2818351510400000,2,5,6],[94778573680200000000,25,7,20,173],[7838480630000000,1,0],[7838480630000000,1,1],[7838480630000000,1,2],[7838480630000000,1,3],[7838480630000000,1,4],[7838480630000000,1,5],[7838480630000000,1,6],[7838480630000000,1,7]]⟩
def wire : List Int := (([8,1,-19081613828525,22,0,0,0,1901842258108,0,0,1,1,1,1901058410045,0,1,0,783848063,2,1,1,1901058410045,0,1,0,783848063,3,2,1,1900274561982,0,2,2,1567696126,1,1567696126,5,2,1,1900274561982,0,1,1,1567696126,7,3,1,1899490713919] ++ [0,2,5,2351544189,3,2351544189,11,3,1,1899490713919,0,1,3,2351544189,15,4,1,1898706865856,0,2,11,3135392252,7,3135392252,21,3,1,1899490713919,0,1,5,2351544189,23,4,1,1898706865856,0,2,21,3135392252,7,3135392252,31,5,1,1897923017793,0,2]) ++ ([23,3919240315,15,3919240315,43,4,1,1842339835648,0,1,11,228603513084,47,5,1,1841555987585,0,2,43,3919240315,15,285754391355,63,6,1,1840772139522,0,2,47,4703088378,31,342905269626,85,4,1,1955073896064,0,1,21,7825728767609,87,5,1,1954290048001,0,2,85,3919240315] ++ ([23,7770145585464,95,6,1,1953506199938,0,2,87,4703088378,31,7714562403319,127,7,1,1896355321667,0,2,95,400056147897,63,-389082275015,213,5,1,58718574397,0,1,85,9481776608335,215,6,1,57934726334,0,2,213,4703088378,87,11378131930002,223,7,1,57150878271,0,2,215,5486936441] ++ [95,13274487251669,255,8,1,0,0,2,223,457207026168,127,15170842573336])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,213,215,223,255],22,255,-19081613828525,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1901842258108,0,15023689228476,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,213,215,223,255]⟩] [⟨1,1901058410045,0,15022905380413,[(0, 783848063)],[1,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,213,215,223,255]⟩]) (HAppend.hAppend [⟨2,1901058410045,0,15022905380413,[(0, 783848063)],[2,3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩] (HAppend.hAppend [⟨3,1900274561982,0,15021337684287,[(2, 1567696126),(1, 1567696126)],[3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1900274561982,0,15077704714495,[(1, 1567696126)],[5,7,15,21,23,31,47,63,85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1899490713919,0,15075353170306,[(5, 2351544189),(3, 2351544189)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1899490713919,0,15018986140098,[(3, 2351544189)],[11,15,31,43,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1898706865856,0,15072217778054,[(11, 3135392252),(7, 3135392252)],[15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1899490713919,0,15131720200514,[(5, 2351544189)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1898706865856,0,15128584808262,[(21, 3135392252),(7, 3135392252)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1897923017793,0,15124665567947,[(23, 3919240315),(15, 3919240315)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,1842339835648,0,14790382627014,[(11, 228603513084)],[43,47,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1841555987585,0,14786463386699,[(43, 3919240315),(15, 285754391355)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,1840772139522,0,14781760298321,[(47, 4703088378),(31, 342905269626)],[63,127,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1955073896064,0,9949173659322,[(21, 7825728767609)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,1954290048001,0,11840825892611,[(85, 3919240315),(23, 7770145585464)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1953506199938,0,13731694277837,[(87, 4703088378),(31, 7714562403319)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,1896355321667,0,15170842573336,[(95, 400056147897),(63, -389082275015)],[127,255]⟩]) (HAppend.hAppend (List.replicate 85 (default : Site)) (HAppend.hAppend [⟨18,58718574397,0,467397050987,[(85, 9481776608335)],[213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,57934726334,0,462693962609,[(213, 4703088378),(87, 11378131930002)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,57150878271,0,457207026168,[(215, 5486936441),(95, 13274487251669)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 457207026168),(127, 15170842573336)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,213,215,223]⟩
def initial : Sparse.Cells := [(21, 50, 30774470092060),(20, 20, 25904009055844),(19, 6, -1335824407762),(18, 1, -1769405364203),(17, 30, -459398956687224),(16, 14, -158635909678406),(15, 5, -56461781781947),(14, 1, -11251181972538),(13, 16, -300138516679136),(12, 7, -131628880756196),(11, 2, -37696614454126),(10, 9, -171628704968220),(9, 4, -76295101391580),(8, 1, -19076910740147),(7, 5, -95368876739475),(6, 2, -38153821480294),(5, 3, -57230732220441),(4, 1, -19079262284336),(3, 2, -38158524568672),(2, 1, -19080829980462),(1, 1, -19080829980462),(0, 1, -19081613828525)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,4,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨85,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def batchB017 : List Choice := [⟨213,7,[1,2]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB017)⟩
end NOTTKernel.R07026

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07026

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07026

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07026

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07026

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07026

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB017)
end NOTTKernel.R07026

namespace NOTTKernel.R07026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,21,85],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07026
