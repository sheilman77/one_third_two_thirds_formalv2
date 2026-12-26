import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37805304722561460,[1,1,1,2,1,3,2,5,1,4,9,1,5,14],[[1654161856834788000000,0,3,4],[672823800090918000000,15],[17886276583182000000,4,3,4],[8956887835165200000000,1,5],[8841204275400000000,1,0],[8841204275400000000,1,1],[8841204275400000000,1,2],[8841204275400000000,1,3],[8841204275400000000,1,4],[1,33,5,0,20184714002727540000000000],[1,34,5,1,20184714002727540000000000],[1,33,7,0,20184714002727540000000000],[1,34,7,1,6728238000909180000000000],[1,33,15,0,20184714002727540000000000],[1,34,15,1,4036942800545508000000000],[1,33,21,0,20184714002727540000000000],[1,34,21,1,20184714002727540000000000],[1,33,23,0,40369428005455080000000000],[1,34,23,1,10092357001363770000000000],[1,33,31,0,60554142008182620000000000],[1,34,31,1,6728238000909180000000000],[1,33,53,0,20184714002727540000000000],[1,34,53,1,20184714002727540000000000],[1,33,55,0,60554142008182620000000000],[1,34,55,1,12110828401636524000000000],[1,33,63,0,121108284016365240000000000],[1,34,63,1,8650591715454660000000000]]⟩
def wire : List Int := ([6,7,-1414943338394,14,0,0,0,238124176097,0,0,1,1,0,237890281804,0,1,0,233894293,2,1,0,237890281804,0,1,0,233894293,3,2,1,241101151890,0,2,2,-6421740172,1,-6421740172,5,2,1,241101151890,-5339871429293,1,1,-6421740172,7,3,1,244312021976] ++ ([-1779957143098,2,5,-9632610258,3,-9632610258,11,3,1,190104301200,0,1,3,152990552070,15,4,1,193315171286,-1067974285859,2,11,-12843480344,7,203987402760,21,3,1,284740685238,-5339871429293,1,5,4245170968302,23,4,1,287951555324,-2669935714647,2,21,-12843480344,7,4201531434954,31,5,1,236954704634,-1779957143098,2] ++ [23,254984253450,15,-218197666740,53,4,1,47785980604,-5339871429293,1,21,947818818536,55,5,1,50996850690,-3203922857576,2,53,-16054350430,23,1184773523170,63,6,1,0,-2288516326840,2,55,305981104140,31,1421728227804]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,53,55,63],14,63,-1414943338394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,238124176097,0,1337489786911,[],[0,1,2,3,5,7,11,15,21,23,31,53,55,63]⟩] (HAppend.hAppend [⟨1,237890281804,0,1337255892618,[(0, 233894293)],[1,3,5,7,11,15,21,23,31,53,55,63]⟩] [⟨2,237890281804,0,1337255892618,[(0, 233894293)],[2,3,7,11,15,23,31,55,63]⟩])) (HAppend.hAppend [⟨3,241101151890,0,1343677632790,[(2, -6421740172),(1, -6421740172)],[3,7,11,15,23,31,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,241101151890,-5339871429293,1397885353566,[(1, -6421740172)],[5,7,15,21,23,31,53,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,244312021976,-1779957143098,1407517963824,[(5, -9632610258),(3, -9632610258)],[7,15,23,31,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,190104301200,0,1190687080720,[(3, 152990552070)],[11,15,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,193315171286,-1067974285859,1203530561064,[(11, -12843480344),(7, 203987402760)],[15,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,284740685238,-5339871429293,1237745572246,[(5, 4245170968302)],[21,23,31,53,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,287951555324,-2669935714647,1490754627310,[(21, -12843480344),(7, 4201531434954)],[23,31,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,236954704634,-1779957143098,1421728227804,[(23, 254984253450),(15, -218197666740)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨11,47785980604,-5339871429293,289926753710,[(21, 947818818536)],[53,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,50996850690,-3203922857576,305981104140,[(53, -16054350430),(23, 1184773523170)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,0,-2288516326840,0,[(55, 305981104140),(31, 1421728227804)],[63]⟩])))))).toArray,[3,5,7,11,15,21,23,31,53,55]⟩
def initial : Sparse.Cells := [(13, 14, 6714779069592),(12, 5, 3598783281889),(11, 1, -1568012826728),(10, 9, -11209463783235),(9, 4, 443756366366),(8, 1, -2515831645264),(7, 5, -11582168829702),(6, 2, -2536281264406),(5, 3, -9632162812887),(4, 1, -6761002613566),(3, 2, -2842262368546),(2, 1, -1414709444101),(1, 1, -1414709444101),(0, 1, -1414943338394)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,75,[1,2,17,24,25,26,31,32,38,39,40,41,42,47,48,49,54,58,59,60,61,62,66,67,68,69,70,71,72]⟩,⟨7,5,[4]⟩,⟨11,3,[]⟩]
def batchB004 : List Choice := [⟨15,4,[1]⟩,⟨21,21,[1,5,6,7,8,9,13,14,15,16,17,18,19,20]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨53,16,[1,2,3,4,5,6,7,8,9,10,11]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09688

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09688

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09688

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09688

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09688

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09688

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09688

namespace NOTTKernel.R09688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09688
