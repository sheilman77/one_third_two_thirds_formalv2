import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000859715275,[],[[158802140785200000,0,0,1],[302161212566900000,0,1,2],[501899742615500000,0,3,4],[3715409833790000000,1,4],[1719430550000000,1,0],[1719430550000000,1,1],[1719430550000000,1,2],[1719430550000000,1,3]]⟩
def wire : List Int := ([5,3,-5578729616305,14,0,0,0,372228755599,0,0,1,1,1,372056812544,0,1,0,171943055,2,1,1,372056812544,0,1,0,1588193350907,3,2,1,371884869489,0,2,2,343886110,1,343886110,5,2,1,371884869489,0,1,1,3021956011779,7,3,1,371712926434] ++ ([0,2,5,515829165,3,515829165,13,3,1,371712926434,0,1,5,515829165,15,4,1,371540983379,0,2,13,687772220,7,687772220,17,2,1,515829165,0,1,1,5762079392913,19,3,1,343886110,0,2,17,515829165,3,6133620376292,21,3,1,343886110,0,2] ++ [17,3022127954834,5,6133620376292,23,4,1,171943055,0,3,21,687772220,19,687772220,7,6505161359671,29,4,1,171943055,0,2,21,687772220,13,1486163933516,31,5,1,0,0,3,29,859715275,23,859715275,15,1857704916895]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,17,19,21,23,29,31],14,31,-5578729616305,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,372228755599,0,1859424347445,[],[0,1,2,3,5,7,13,15,17,19,21,23,29,31]⟩] (HAppend.hAppend [⟨1,372056812544,0,1859252404390,[(0, 171943055)],[1,3,5,7,13,15,17,19,21,23,29,31]⟩] [⟨2,372056812544,0,1859252404390,[(0, 1588193350907)],[2,3,7,15,19,23,31]⟩])) (HAppend.hAppend [⟨3,371884869489,0,1858908518280,[(2, 343886110),(1, 343886110)],[3,7,15,19,23,31]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,371884869489,0,1487539477956,[(1, 3021956011779)],[5,7,13,15,21,23,29,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,371712926434,0,1858392689115,[(5, 515829165),(3, 515829165)],[7,15,23,31]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨6,371712926434,0,1487023648791,[(5, 515829165)],[13,15,29,31]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,371540983379,0,1857704916895,[(13, 687772220),(7, 687772220)],[15,31]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,515829165,0,2063316660,[(1, 5762079392913)],[17,19,21,23,29,31]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,343886110,0,1547487495,[(17, 515829165),(3, 6133620376292)],[19,23,31]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,343886110,0,1547487495,[(17, 3022127954834),(5, 6133620376292)],[21,23,29,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,171943055,0,859715275,[(21, 687772220),(19, 687772220),(7, 6505161359671)],[23,31]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,171943055,0,859715275,[(21, 687772220),(13, 1486163933516)],[29,31]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,0,0,0,[(29, 859715275),(23, 859715275),(15, 1857704916895)],[31]⟩])))))).toArray,[1,2,3,5,7,13,15,17,19,21,23,29]⟩
def initial : Sparse.Cells := [(13, 15, 15538606610754),(12, 3, 5714122034968),(11, 8, 17061003124011),(10, 2, 6782668389318),(9, 3, 2882872134984),(8, 1, 183521719663),(7, 4, -14676795083830),(6, 1, -2556085832306),(5, 3, -12123460340404),(4, 1, -2556601661471),(3, 2, -9568406166428),(2, 1, -3990536265398),(1, 1, -5578557673250),(0, 1, -5578729616305)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,71,[1,9,15,16,23,24,26,27,35,36,37,39,41,42,44,45,46,48,52,53,55,59,60,61,63,65,66,68,69,70]⟩]
def batchB001 : List Choice := [⟨2,79,[1,2,15,16,17,19,27,28,29,31,33,34,35,37,38,39,40,42,43,51,52,53,55,57,58,59,61,62,63,64,66,70,71,72,73,75,76,77,78]⟩]
def batchB002 : List Choice := [⟨3,40,[1,2,3,6,7,12,13,14,16,18,19,20,22,23,24,25,27,31,32,33,34,36,37,38,39]⟩,⟨5,16,[9,11,13,14,15]⟩,⟨7,11,[1,3,4,5,7,8,9,10]⟩,⟨13,8,[1,3,5,6,7]⟩,⟨15,4,[1,2,3]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07414

namespace NOTTKernel.R07414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07414
