import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024449107175,[],[[148740028231700000,3,3,4,3],[42562998588410000,7,4,5],[21957332270730000000,1,7],[2063622770165000000000,5,5,7],[30561383970000000,1,0],[30561383970000000,1,1],[30561383970000000,1,2],[30561383970000000,1,3],[30561383970000000,1,4],[30561383970000000,1,5],[30561383970000000,1,6]]⟩
def wire : List Int := (([8,2,-18591907065440,25,0,0,0,2217126195850,0,0,1,1,0,2352398283709,0,1,0,-135272087859,2,1,1,5335596157533,0,1,0,-3118469961683,3,2,1,5470868245392,0,2,2,-270544175718,1,-6236939923366,5,2,1,2349342145312,0,1,1,6112276794,7,3,1,5467812106995] ++ ([0,2,5,-9355409885049,3,9168415191,9,2,1,723613636740,0,1,1,3257569293938,11,3,1,3842083598423,0,2,9,-9355409885049,3,4886353940907,13,3,1,720557498343,0,2,9,9168415191,5,4886353940907,15,4,1,3839027460026,0,3,13,-12473879846732,11,12224553588,7,6515138587876,23,4] ++ [1,1637953062160,0,1,7,15319436179340,31,5,1,9168415191,0,2,23,8143923234845,15,19149295224175,34,2,1,5461594337647,0,1,2,-251996360228,35,3,1,5596866425506,0,2,34,-405816263577,3,-377994540342,39,4,1,5593810287109,0,2,35,12224553588,7,-503992720456,43,4,1,3968081778537])) ++ ([0,2,35,6515138587876,11,-503992720456,47,5,1,3965025640140,0,3,43,15280691985,39,8143923234845,15,-629990900570,55,5,1,1763951242274,0,2,39,19149295224175,23,-629990900570,63,6,1,135166595305,0,3,55,9772707881814,47,22979154269010,31,-755989080684,87,5,1,1634896923763,0,1,23,15280691985] ++ ([95,6,1,6112276794,0,2,87,9772707881814,31,18336830382,119,6,1,1760895103877,0,2,87,-755989080684,55,18336830382,127,7,1,132110456908,0,3,119,11401492528783,95,-881987260798,63,21392968779,191,7,1,3056138397,0,1,63,924773198356,255,8,1,0,0,2,191,24449107176] ++ [127,1056883655264])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,191,255],25,255,-18591907065440,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2217126195850,0,10000114223561,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,191,255]⟩] [⟨1,2352398283709,0,10135386311420,[(0, -135272087859)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,5335596157533,0,23395216878506,[(0, -3118469961683)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,5470868245392,0,23665761054224,[(2, -270544175718),(1, -6236939923366)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2349342145312,0,11755002543198,[(1, 6112276794)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5467812106995,0,23656592639033,[(5, -9355409885049),(3, 9168415191)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,723613636740,0,6877817017482,[(1, 3257569293938)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3842083598423,0,19354753002611,[(9, -9355409885049),(3, 4886353940907)],[11,15,31,43,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,720557498343,0,6868648602291,[(9, 9168415191),(5, 4886353940907)],[13,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3839027460026,0,19342528449023,[(13, -12473879846732),(11, 12224553588),(7, 6515138587876)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1637953062160,0,8337156459693,[(7, 15319436179340)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,9168415191,0,193233224848,[(23, 8143923234845),(15, 19149295224175)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,5461594337647,0,29477633701532,[(2, -251996360228)],[34,35,39,43,47,55,63,119,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5596866425506,0,29883449965109,[(34, -405816263577),(3, -377994540342)],[35,39,43,47,55,63,119,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5593810287109,0,29871225411521,[(35, 12224553588),(7, -503992720456)],[39,47,55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3968081778537,0,23943657266527,[(35, 6515138587876),(11, -503992720456)],[43,47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3965025640140,0,23928376574542,[(43, 15280691985),(39, 8143923234845),(15, -629990900570)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1763951242274,0,10721930187346,[(39, 19149295224175),(23, -629990900570)],[55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,135166595305,0,949222305532,[(55, 9772707881814),(47, 22979154269010),(31, -755989080684)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,1634896923763,0,9947604276280,[(23, 15280691985)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,6112276794,0,174896394466,[(87, 9772707881814),(31, 18336830382)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,1760895103877,0,12458376184047,[(87, -755989080684),(55, 18336830382)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,132110456908,0,1056883655264,[(119, 11401492528783),(95, -881987260798),(63, 21392968779)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,3056138397,0,24449107176,[(63, 924773198356)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 24449107176),(127, 1056883655264)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,191]⟩
def initial : Sparse.Cells := [(24, 106, 247256589968413),(23, 40, 102218732516621),(22, 66, 74305571917328),(21, 12, -93688742117035),(20, 14, -22559297993402),(19, 3, -28999029596703),(18, 40, 65227804582381),(17, 9, -62586776751718),(16, 20, -388326897918560),(15, 6, -114033133550960),(14, 6, -146547703722400),(13, 3, -70069219011118),(12, 1, -21962373387351),(11, 11, -23080097176343),(10, 3, -29044871672658),(9, 8, -171661357001620),(8, 2, -29295154379768),(7, 3, -61997352142102),(6, 1, -15469609859361),(5, 3, -75003180210678),(4, 1, -18721066876505),(3, 2, -46945040279506),(2, 1, -21710377027123),(1, 1, -18727179153299),(0, 1, -18591907065440)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,25,[7,8,16,20,21,22]⟩,⟨11,4,[]⟩,⟨13,21,[3,4,12,16,17,18]⟩,⟨15,7,[]⟩,⟨23,23,[2,3,4,5,6]⟩]
def batchB009 : List Choice := [⟨31,63,[1,2,3,4,5,6,7,8,17,21,22,26,27,28,32,33,34,35,39,40,41,42,43,47,48,49,50,51,55,56,57,58,59,60]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,7,[1,2,3,4]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R03959

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03959

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03959

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03959

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03959

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03959

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R03959

namespace NOTTKernel.R03959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03959
