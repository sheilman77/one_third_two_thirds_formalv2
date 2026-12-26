import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,7,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001874424714,[],[[274686575813300000,0,1,2],[353764743822600000,0,3,4],[285977997762000000,0,4,5],[44377133595700000,0,5,6],[1327473903200000,4,4,5],[2199054880450000000,1,6],[1790230379470000,7,5,6],[2677749590000000,1,0],[2677749590000000,1,1],[2677749590000000,1,2],[2677749590000000,1,3],[2677749590000000,1,4],[2677749590000000,1,5]]⟩
def wire : List Int := (([7,7,-4980951263727,25,0,0,0,221512137797,0,0,1,1,0,221244362838,0,1,0,267774959,2,1,0,221244362838,0,1,0,267774959,3,2,1,266439164963,0,2,2,-90389604250,1,-90389604250,5,2,1,220976587879,0,1,1,2747401308051,7,3,1,267137791006] ++ ([0,2,5,-138483609381,3,-2095878129,13,3,1,220708812920,0,1,5,803324877,15,4,1,266870016047,0,2,13,-184644812508,7,1071099836,19,3,1,251930249971,0,1,3,3581174183202,23,4,1,252628876014,0,2,19,-2794504172,7,3595683098194,31,5,1,252361101055,0,2] ++ [23,1338874795,15,72544574960,39,4,1,55659140049,0,1,7,3705694581448,47,5,1,55391365090,0,2,39,1338874795,15,3917173232405,55,5,1,41150225057,0,2,39,3610192013186,23,1057393254785,63,6,1,40882450098,0,3,55,1606649754,47,87053489952,31,1268871905742,67,3,1,225556714865])) ++ ([0,1,3,566418686251,71,4,1,226255340908,0,2,67,-2794504172,7,607301136349,79,5,1,225987565949,0,2,71,1338874795,15,648183586447,83,4,1,211047799873,0,2,67,3595683098194,19,607301136349,87,5,1,211746425916,0,3,83,-3493130215,71,3610192013186,23,648183586447,95,6] ++ ([1,211478650957,0,3,87,1606649754,79,87053489952,31,689066036545,103,5,1,14776689951,0,2,71,3917173232405,39,204412250490,111,6,1,14508914992,0,3,103,1606649754,79,4128651883362,47,245294700588,119,6,1,267774959,0,3,103,3624700928178,87,1268871905742,55,245294700588,127,7,1,0] ++ [0,4,119,1874424713,111,101562404944,95,1480350556699,63,286177150686])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119,127],25,127,-4980951263727,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,221512137797,0,1536447023804,[],[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119,127]⟩] [⟨1,221244362838,0,1536179248845,[(0, 267774959)],[1,3,5,7,13,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,221244362838,0,1536179248845,[(0, 267774959)],[2,3,7,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,266439164963,0,1626568853095,[(2, -90389604250),(1, -90389604250)],[3,7,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,220976587879,0,1443752143757,[(1, 2747401308051)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,267137791006,0,1628664731224,[(5, -138483609381),(3, -2095878129)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,220708812920,0,1442948818880,[(5, 803324877)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,266870016047,0,1627593631388,[(13, -184644812508),(7, 1071099836)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,251930249971,0,1301767875914,[(3, 3581174183202)],[19,23,31,55,63,83,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,252628876014,0,1304562380086,[(19, -2794504172),(7, 3595683098194)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,252361101055,0,1555049056428,[(23, 1338874795),(15, 72544574960)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,55659140049,0,307581305188,[(7, 3705694581448)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,55391365090,0,346857105532,[(39, 1338874795),(15, 3917173232405)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,41150225057,0,247169125301,[(39, 3610192013186),(23, 1057393254785)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,40882450098,0,286177150686,[(55, 1606649754),(47, 87053489952),(31, 1268871905742)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,225556714865,0,1565948417274,[(3, 566418686251)],[67,71,79,83,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,226255340908,0,1568742921446,[(67, -2794504172),(7, 607301136349)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,225987565949,0,1567404046651,[(71, 1338874795),(15, 648183586447)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,211047799873,0,1267253200240,[(67, 3595683098194),(19, 607301136349)],[83,87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,211746425916,0,1270746330455,[(83, -3493130215),(71, 3610192013186),(23, 648183586447)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,211478650957,0,1480350556699,[(87, 1606649754),(79, 87053489952),(31, 689066036545)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,14776689951,0,103169054698,[(71, 3917173232405),(39, 204412250490)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,14508914992,0,101562404944,[(103, 1606649754),(79, 4128651883362),(47, 245294700588)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,267774959,0,1874424713,[(103, 3624700928178),(87, 1268871905742),(55, 245294700588)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 1874424713),(111, 101562404944),(95, 1480350556699),(63, 286177150686)],[127]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(24, 110, 63992204242041),(23, 30, 51078465452605),(22, 24, 5270759770663),(21, 8, -913015219776),(20, 32, -51120469482650),(19, 14, -6732772097784),(18, 4, -3583138164080),(17, 9, -32043683526692),(16, 5, -19711098145223),(15, 2, -9009308813534),(14, 24, 2030248610545),(13, 8, 10000081059649),(12, 7, -660324535275),(11, 3, -1401019988048),(10, 9, -19351582693203),(9, 5, -4716441265786),(8, 2, -2979797819632),(7, 4, -14932014101232),(6, 1, -2232478855840),(5, 3, -12518103732392),(4, 1, -2233282180717),(3, 2, -10142146186036),(2, 1, -4980683488768),(1, 1, -4980683488768),(0, 1, -4980951263727)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,74,[38,44,46,70,71]⟩]
def batchB001 : List Choice := [⟨5,35,[13,23,34]⟩,⟨7,27,[6,12,23]⟩]
def batchB003 : List Choice := [⟨13,37,[1,9,13,15,19,25,27,28,32,34,36]⟩,⟨15,29,[1,7,8,14,16,17,22,26,28]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,17,[13,14]⟩]
def batchB013 : List Choice := [⟨71,8,[4,5]⟩,⟨79,8,[1,5,7]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB013))
end NOTTKernel.R09802

namespace NOTTKernel.R09802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,7,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09802
