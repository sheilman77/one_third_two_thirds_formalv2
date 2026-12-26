import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003987260144,[],[[863694267515900000,0,5,6],[68152866242050000000,25,7,20,173],[4984075180000000,1,0],[4984075180000000,1,1],[4984075180000000,1,2],[4984075180000000,1,3],[4984075180000000,1,4],[4984075180000000,1,5],[4984075180000000,1,6],[4984075180000000,1,7]]⟩
def wire : List Int := (([8,1,-14695958985024,20,0,0,0,1367044584985,0,0,1,1,1,1366546177467,0,1,0,498407518,2,1,1,1366546177467,0,1,0,498407518,3,2,1,1366047769949,0,2,2,996815036,1,996815036,5,2,1,1366047769949,0,1,1,996815036,7,3,1,1365549362431] ++ [0,2,5,1495222554,3,1495222554,11,3,1,1365549362431,0,1,3,1495222554,15,4,1,1365050954913,0,2,11,1993630072,7,1993630072,21,3,1,1365549362431,0,1,5,1495222554,23,4,1,1365050954913,0,2,21,1993630072,7,1993630072,31,5,1,1364552547395,0,2]) ++ ([23,2492037590,15,2492037590,43,4,1,1365050954913,0,1,11,1993630072,47,5,1,1364552547395,0,2,43,2492037590,15,2492037590,63,6,1,1364054139877,0,2,47,2990445108,31,2990445108,87,5,1,1364552547395,0,1,23,8639434712749,95,6,1,1364054139877,0,2,87,2990445108] ++ [31,8639933120267,127,7,1,1363555732359,0,2,95,3488852626,63,3488852626,215,6,1,996815036,0,1,87,8181334394154,223,7,1,498407518,0,2,215,3488852626,95,9544890126513,255,8,1,0,0,2,223,3987260144,127,10908445858872]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223,255],20,255,-14695958985024,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1367044584985,0,10922401269376,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223,255]⟩] [⟨1,1366546177467,0,10921902861858,[(0, 498407518)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,1366546177467,0,10921902861858,[(0, 498407518)],[2,3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩] [⟨3,1366047769949,0,10920906046822,[(2, 996815036),(1, 996815036)],[3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1366047769949,0,10920906046822,[(1, 996815036)],[5,7,15,21,23,31,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1365549362431,0,10919410824268,[(5, 1495222554),(3, 1495222554)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1365549362431,0,10919410824268,[(3, 1495222554)],[11,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1365050954913,0,10917417194196,[(11, 1993630072),(7, 1993630072)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1365549362431,0,10919410824268,[(5, 1495222554)],[21,23,31,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1365050954913,0,10917417194196,[(21, 1993630072),(7, 1993630072)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1364552547395,0,10914925156606,[(23, 2492037590),(15, 2492037590)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,1365050954913,0,10917417194196,[(11, 1993630072)],[43,47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1364552547395,0,10914925156606,[(43, 2492037590),(15, 2492037590)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1364054139877,0,10911934711498,[(47, 2990445108),(31, 2990445108)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨14,1364552547395,0,8188810506924,[(23, 8639434712749)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1364054139877,0,9548877386657,[(87, 2990445108),(31, 8639933120267)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1363555732359,0,10908445858872,[(95, 3488852626),(63, 3488852626)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,996815036,0,7476112770,[(87, 8181334394154)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,498407518,0,3987260144,[(215, 3488852626),(95, 9544890126513)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 3987260144),(127, 10908445858872)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(19, 46, 56900421513301),(18, 17, 53985557067578),(17, 4, 8519176788236),(16, 29, -313497848884013),(15, 13, -78631146775831),(14, 4, -24206160788380),(13, 16, -234967878834336),(12, 7, -102819380105778),(11, 2, -29381949819688),(10, 9, -132196345850286),(9, 4, -58763899639376),(8, 1, -14692968539916),(7, 5, -73454874549220),(6, 2, -29385937079832),(5, 3, -44078905619748),(4, 1, -14694463762470),(3, 2, -29388927524940),(2, 1, -14695460577506),(1, 1, -14695460577506),(0, 1, -14695958985024)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,53,[]⟩,⟨2,41,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,22,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨63,1,[]⟩]
def batchB013 : List Choice := [⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R07043

namespace NOTTKernel.R07043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07043
