import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003173023184,[],[[475392670157100000,0,5,6],[475691847419600000,0,6,7],[24457741211650000000,25,7,20,173],[3966278980000000,1,0],[3966278980000000,1,1],[3966278980000000,1,2],[3966278980000000,1,3],[3966278980000000,1,4],[3966278980000000,1,5],[3966278980000000,1,6],[3966278980000000,1,7]]⟩
def wire : List Int := (([8,1,-7423552190631,16,0,0,0,492327847417,0,0,1,1,1,491931219519,0,1,0,396627898,2,1,1,491931219519,0,1,0,396627898,3,2,1,491534591621,0,2,2,793255796,1,793255796,5,2,1,491534591621,0,1,1,793255796,7,3,1,491137963723] ++ [0,2,5,1189883694,3,1189883694,15,4,1,490741335825,0,1,7,1586511592,31,5,1,490344707927,0,1,15,1983139490,63,6,1,489948080029,0,1,31,2379767388,79,5,1,490344707927,0,1,15,4755909841061,95,6,1,489948080029,0,2,79,2379767388,31,4756306468959]) ++ ([127,7,1,489551452131,0,2,95,2776395286,63,2776395286,159,6,1,793255796,0,1,31,7694227186982,191,7,1,396627898,0,2,159,2776395286,63,8183778639113,223,7,1,396627898,0,2,159,4756703096857,95,3426860164917,255,8,1,0,0,3,223,3173023184,191,3173023184] ++ [127,3916411617048]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,159,191,223,255],16,255,-7423552190631,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,492327847417,0,3927517198192,[],[0,1,2,3,5,7,15,31,63,79,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨1,491931219519,0,3927120570294,[(0, 396627898)],[1,3,5,7,15,31,63,79,95,127,159,191,223,255]⟩] [⟨2,491931219519,0,3927120570294,[(0, 396627898)],[2,3,7,15,31,63,79,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,491534591621,0,3926327314498,[(2, 793255796),(1, 793255796)],[3,7,15,31,63,79,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,491534591621,0,3926327314498,[(1, 793255796)],[5,7,15,31,63,79,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,491137963723,0,3925137430804,[(5, 1189883694),(3, 1189883694)],[7,15,31,63,79,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,490741335825,0,3923550919212,[(7, 1586511592)],[15,31,63,79,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,490344707927,0,3921567779722,[(15, 1983139490)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,489948080029,0,3919188012334,[(31, 2379767388)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,490344707927,0,3432412955489,[(15, 4755909841061)],[79,95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,489948080029,0,3430033188101,[(79, 2379767388),(31, 4756306468959)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,489551452131,0,3916411617048,[(95, 2776395286),(63, 2776395286)],[127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,793255796,0,5949418470,[(31, 7694227186982)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,396627898,0,3173023184,[(159, 2776395286),(63, 8183778639113)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,396627898,0,3173023184,[(159, 4756703096857),(95, 3426860164917)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 3173023184),(191, 3173023184),(127, 3916411617048)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(15, 24, 19944075663900),(14, 9, 19693365705324),(13, 6, 3143869333341),(12, 3, 829873244463),(11, 9, -38188459275957),(10, 6, -15967777819212),(9, 3, -7991028211770),(8, 3, -22245669014319),(7, 3, -22252808316483),(6, 3, -22258757734953),(5, 3, -22263517269729),(4, 1, -7422362306937),(3, 2, -14844724613874),(2, 1, -7423155562733),(1, 1, -7423155562733),(0, 1, -7423552190631)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [98]
def batchB000 : List Choice := [⟨1,100,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,73,[71]⟩]
def batchB002 : List Choice := [⟨3,46,[44]⟩,⟨5,46,[44]⟩]
def batchB004 : List Choice := [⟨7,26,[24]⟩,⟨15,9,[8]⟩,⟨31,8,[4]⟩,⟨63,6,[1,3,5]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 57962024652917052274689492822554669579816920987725358553071459907102153227694443985083430059393462022771513523203233064751943631216725852489488013704043876165149418514431525688466499710366989448927213335641586708580095085655485641234037659892572785350427370013362795771998339431903765514372140355213417906971414398846353612607439698397262345252593657299428470033464630956994332281849793375069159948016735762445999452287565370859852341195100415355454015373327)] 7 4649696663225336076289)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 8, 824604736855710270832959339611926179767697513404781281574403649817732343758952215678096784863341567543751193012521656831230223838778589502770386366681340236262388828706167483082558385088159455208698295185588634883878521295529625772295086926140854840348948038922370793487)] 1 63),(Sparse.frame 127 [(562949953421312, 14, 57962024652917052274689492822554669579816920987725358553071459907102153227694443985083430059393462022771513523203233064751943631216725852489488013704043876165149418514431525688466499710366989448927213335641586708580095085655485641234037659892572785350427370013362795771998339431903765514372140355213417906971414398846353612607439698397262345252593657299428470033464630956994332281849793375069159948016735762445999452287565370859852341195100415355454015373327)] 1 63)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 100 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07979

namespace NOTTKernel.R07979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07979
