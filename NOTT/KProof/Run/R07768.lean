import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023242813047,[],[[38060899341350000,7,5,6],[1635763506310000000000,5,6,8],[1193910065865000,12,4,6],[168211824684500000000,26,8,20,177],[25825347830000000,1,0],[25825347830000000,1,1],[25825347830000000,1,2],[25825347830000000,1,3],[25825347830000000,1,4],[25825347830000000,1,5],[25825347830000000,1,6],[25825347830000000,1,7],[25825347830000000,1,8]]⟩
def wire : List Int := (([9,1,-27024108732723,22,0,0,0,3387479306736,0,0,1,1,1,3384896771953,0,1,0,2582534783,2,1,1,3384896771953,0,1,0,2582534783,3,2,1,3382314237170,0,2,2,5165069566,1,5165069566,5,2,1,3382314237170,0,1,1,5165069566,7,3,1,3379731702387] ++ [0,2,5,7747604349,3,7747604349,15,4,1,5958916327044,0,1,7,-10316738498628,23,4,1,2183239101739,0,1,7,4785970402592,31,5,1,4762423726396,0,2,23,-12895923123285,15,5982463003240,47,5,1,1204240204997,0,1,15,23773380610235,63,6,1,7747604349,0,2,47,7178955603888]) ++ ([31,28528056732282,79,5,1,7684806779641,0,1,15,-8629452262985,95,6,1,6488314178993,0,2,79,7178955603888,31,-10355342715582,111,6,1,2930130657594,0,2,79,28528056732282,47,-10355342715582,127,7,1,1733638056946,0,3,111,8375448204536,95,33282732854329,63,-12081233168179,191,7,1,5165069566,0,1] ++ ([63,18077743481,255,8,1,1731055522163,0,2,191,-13807123620776,127,20660278264,335,6,1,5953751257478,0,1,79,10386333132978,351,7,1,4757258656830,0,2,335,8375448204536,95,12117388655141,367,7,1,1199075135431,0,2,335,33282732854329,111,12117388655141,383,8,1,2582534783,0,3,367,9571940805184] ++ [351,38037408976376,127,13848444177304,511,9,1,0,0,2,383,23242813047,255,15579499699467])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511],22,511,-27024108732723,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3387479306736,0,22224053042459,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] [⟨1,3384896771953,0,22221470507676,[(0, 2582534783)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩]) (HAppend.hAppend [⟨2,3384896771953,0,22221470507676,[(0, 2582534783)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend [⟨3,3382314237170,0,22216305438110,[(2, 5165069566),(1, 5165069566)],[3,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3382314237170,0,22216305438110,[(1, 5165069566)],[5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3379731702387,0,22208557833761,[(5, 7747604349),(3, 7747604349)],[7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5958916327044,0,32742790036295,[(7, -10316738498628)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2183239101739,0,17422587431169,[(7, 4785970402592)],[23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4762423726396,0,30318510554454,[(23, -12895923123285),(15, 5982463003240)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1204240204997,0,8969409426060,[(15, 23773380610235)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,7747604349,0,1790453822172,[(47, 7178955603888),(31, 28528056732282)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7684806779641,0,50240629005654,[(15, -8629452262985)],[79,95,111,127,255,335,351,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6488314178993,0,47154419844680,[(79, 7178955603888),(31, -10355342715582)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2930130657594,0,21712572273372,[(79, 28528056732282),(47, -10355342715582)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1733638056946,0,13871686990351,[(111, 8375448204536),(95, 33282732854329),(63, -12081233168179)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,5165069566,0,1772376078691,[(63, 18077743481)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1731055522163,0,15579499699467,[(191, -13807123620776),(127, 20660278264)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨17,5953751257478,0,42877916472560,[(79, 10386333132978)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4757258656830,0,38060651789423,[(335, 8375448204536),(95, 12117388655141)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1199075135431,0,9595183618231,[(335, 33282732854329),(111, 12117388655141)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2582534783,0,23242813047,[(367, 9571940805184),(351, 38037408976376),(127, 13848444177304)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 23242813047),(255, 15579499699467)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383]⟩
def initial : Sparse.Cells := [(21, 78, 194436126565071),(20, 45, 158322388534083),(19, 9, -58155068008215),(18, 12, -350366539079238),(17, 3, -106705413457980),(16, 33, -479055678638538),(15, 9, -47172373132962),(14, 24, -308115039596928),(13, 6, -124002185044068),(12, 9, -377843968131135),(11, 3, -137864412856914),(10, 9, -47335072824291),(9, 3, -40655914237254),(8, 6, -199384365792393),(7, 3, -66667929364299),(6, 3, -111976056067959),(5, 3, -81025840572075),(4, 1, -27016361128374),(3, 2, -54032722256748),(2, 1, -27021526197940),(1, 1, -27021526197940),(0, 1, -27024108732723)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,15,[]⟩,⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,12,[]⟩,⟨15,10,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩]
def batchB008 : List Choice := [⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R07768

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07768

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07768

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07768

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07768

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07768

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R07768

namespace NOTTKernel.R07768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07768
