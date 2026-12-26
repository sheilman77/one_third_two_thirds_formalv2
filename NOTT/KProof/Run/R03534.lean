import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013523887551,[],[[439236692333400000,0,1,2],[280381653833300000,4,1,2],[2060805155670000,14],[2597736022765000000,27,8688],[16904859440000000,1,0],[16904859440000000,1,1],[16904859440000000,1,2],[16904859440000000,1,3],[16904859440000000,1,4],[16904859440000000,1,5],[16904859440000000,1,6],[16904859440000000,1,7]]⟩
def wire : List Int := (([8,6,-23333000967588,22,0,0,0,3021458269873,-15586416136590,0,1,1,0,3017805112353,-15586416136590,1,0,3653157520,2,1,1,11833401606,0,1,0,3009624868267,3,2,1,8180244086,0,2,2,7306315040,1,6019249736534,5,2,1,5615813320752,-15586416136590,1,1,-803649493464,7,3,1,2606188452485] ++ [0,2,5,9028874604801,3,-7794024625197,9,2,1,3016114626409,-15586416136590,1,1,3380971888,11,3,1,6489758142,0,2,9,9028874604801,3,5071457832,13,3,1,5614122834808,-15586416136590,2,9,-3401657701863,5,5071457832,15,4,1,2604497966541,0,3,13,12038499473068,11,-10392032833596,7,6761943776,21,3]) ++ ([1,5614122834808,-15586416136590,1,5,5071457832,23,4,1,2604497966541,0,2,21,12038499473068,7,6761943776,29,4,1,5612432348864,-15586416136590,2,21,6761943776,13,6761943776,31,5,1,2602807480597,0,3,29,15048124341335,23,8452429720,15,8452429720,39,4,1,2604497966541,0,1,7,6761943776,47,5] ++ ([1,2602807480597,0,2,39,8452429720,15,8452429720,55,5,1,2602807480597,0,2,39,8452429720,23,8452429720,63,6,1,2601116994653,0,3,55,10142915664,47,10142915664,31,10142915664,93,5,1,5610741862920,-15586416136590,1,29,8452429720,95,6,1,2601116994653,0,2,93,18057749209602,31,10142915664] ++ [127,7,1,2599426508709,0,2,95,11833401608,63,11833401608,255,8,1,0,0,1,127,20795412069672])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,255],22,255,-23333000967588,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3021458269873,-15586416136590,13455810624207,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,255]⟩] [⟨1,3017805112353,-15586416136590,16458129177434,[(0, 3653157520)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,255]⟩]) (HAppend.hAppend [⟨2,11833401606,0,10446185755940,[(0, 3009624868267)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend [⟨3,8180244086,0,10438879440900,[(2, 7306315040),(1, 6019249736534)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5615813320752,-15586416136590,29861477365241,[(1, -803649493464)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2606188452485,0,20832602760440,[(5, 9028874604801),(3, -7794024625197)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3016114626409,-15586416136590,19462682587869,[(1, 3380971888)],[9,11,13,15,29,31,47,63,93,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6489758142,0,10433807983068,[(9, 9028874604801),(3, 5071457832)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5614122834808,-15586416136590,32864340289732,[(9, -3401657701863),(5, 5071457832)],[13,15,29,31,47,63,93,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2604497966541,0,20825840816664,[(13, 12038499473068),(11, -10392032833596),(7, 6761943776)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,5614122834808,-15586416136590,32864340289732,[(5, 5071457832)],[21,23,29,31,55,63,93,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,2604497966541,0,20825840816664,[(21, 12038499473068),(7, 6761943776)],[23,31,55,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,5612432348864,-15586416136590,35865512728279,[(21, 6761943776),(13, 6761943776)],[29,31,63,93,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,2602807480597,0,20817388386944,[(29, 15048124341335),(23, 8452429720),(15, 8452429720)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2604497966541,0,20825840816664,[(7, 6761943776)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2602807480597,0,20817388386944,[(39, 8452429720),(15, 8452429720)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2602807480597,0,20817388386944,[(39, 8452429720),(23, 8452429720)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2601116994653,0,20807245471280,[(55, 10142915664),(47, 10142915664),(31, 10142915664)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 29 (default : Site)) (HAppend.hAppend [⟨18,5610741862920,-15586416136590,38864994680882,[(29, 8452429720)],[93,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2601116994653,0,20807245471280,[(93, 18057749209602),(31, 10142915664)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2599426508709,0,20795412069672,[(95, 11833401608),(63, 11833401608)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 20795412069672)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127]⟩
def initial : Sparse.Cells := [(21, 51, 69353148530456),(20, 51, -991212867022816),(19, 18, -308883131406440),(18, 3, -121697081520725),(17, 33, -682933239098384),(16, 7, -148626367315816),(15, 11, -246370898340229),(14, 3, -68298053975612),(13, 15, -288270689659251),(12, 3, -121722438809885),(11, 4, -80387480348244),(10, 1, -39714341982290),(9, 8, -178165821091537),(8, 2, -82028382658923),(7, 3, -51913117175530),(6, 1, -38912382974770),(5, 3, -68318339806940),(4, 1, -39719413440122),(3, 2, -37626167857815),(2, 1, -20323376099321),(1, 1, -38915763946658),(0, 1, -38919417104178)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,33,[]⟩,⟨3,10,[]⟩,⟨5,5,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,3,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03534

namespace NOTTKernel.R03534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03534

namespace NOTTKernel.R03534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03534

namespace NOTTKernel.R03534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03534

namespace NOTTKernel.R03534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03534

namespace NOTTKernel.R03534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03534

namespace NOTTKernel.R03534
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03534
