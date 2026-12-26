import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,53],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035882854700,[],[[50000000000000000,7,3,4],[40602966290120000000,1,6],[944829493088000000000,5,4,6],[51261221000000000,1,0],[51261221000000000,1,1],[51261221000000000,1,2],[51261221000000000,1,3],[51261221000000000,1,4],[51261221000000000,1,5]]⟩
def wire : List Int := (([7,3,-32427807549013,23,0,0,0,4091053361612,0,0,1,1,1,6273506732600,0,1,0,-2182453370988,2,1,1,4085927239512,0,1,0,5126122100,3,2,1,6268380610500,0,2,2,-4364906741976,1,10252244200,5,2,1,6268380610500,0,1,1,10252244200,7,3,1,6263254488400] ++ [0,2,5,15378366300,3,15378366300,11,3,1,20504488400,0,1,3,18743628366300,15,4,1,15378366300,0,2,11,20504488400,7,24991504488400,17,2,1,9378721624324,0,1,1,-6210429783448,19,3,1,9373595502224,0,2,17,15378366300,3,-9315644675172,21,3,1,9373595502224,0,2]) ++ ([17,15378366300,5,-9315644675172,23,4,1,9368469380124,0,3,21,20504488400,19,20504488400,7,-12420859566896,27,4,1,3125719380124,0,2,19,24991504488400,11,-12420859566896,31,5,1,3120593258024,0,3,27,25630610500,23,31239380610500,15,-15526074458620,37,3,1,6263254488400,0,1,5,15378366300,39,4] ++ ([1,6258128366300,0,2,37,20504488400,7,20504488400,47,5,1,10252244200,0,2,39,31239380610500,15,25630610500,53,4,1,9368469380124,0,2,37,-12420859566896,21,20504488400,55,5,1,9363343258024,0,3,53,25630610500,39,-15526074458620,23,25630610500,63,6,1,3115467135924,0,3,55,37487256732600] ++ [47,-18631289350344,31,30756732600,117,5,1,6253002244200,0,1,53,15577335679620,119,6,1,6247876122100,0,2,117,30756732600,55,18692802815544,127,7,1,0,0,2,119,43735132854700,63,21808269951468])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,117,119,127],23,127,-32427807549013,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4091053361612,0,17606963446448,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,117,119,127]⟩] [⟨1,6273506732600,0,21976996310524,[(0, -2182453370988)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,117,119,127]⟩]) (HAppend.hAppend [⟨2,4085927239512,0,17601837324348,[(0, 5126122100)],[2,3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,6268380610500,0,21966744066324,[(2, -4364906741976),(1, 10252244200)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6268380610500,0,28209494066324,[(1, 10252244200)],[5,7,15,21,23,31,37,39,47,53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6263254488400,0,28194115700024,[(5, 15378366300),(3, 15378366300)],[7,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,20504488400,0,3223115700024,[(3, 18743628366300)],[11,15,27,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,15378366300,0,3202611211624,[(11, 20504488400),(7, 24991504488400)],[15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,9378721624324,0,46871540149268,[(1, -6210429783448)],[17,19,21,23,27,31,53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,9373595502224,0,46856161782968,[(17, 15378366300),(3, -9315644675172)],[19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,9373595502224,0,53098911782968,[(17, 15378366300),(5, -9315644675172)],[21,23,31,53,55,63,117,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,9368469380124,0,53078407294568,[(21, 20504488400),(19, 20504488400),(7, -12420859566896)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3125719380124,0,21864657294568,[(19, 24991504488400),(11, -12420859566896)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,3120593258024,0,21839026684068,[(27, 25630610500),(23, 31239380610500),(15, -15526074458620)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,6263254488400,0,34436865700024,[(5, 15378366300)],[37,39,47,53,55,63,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6258128366300,0,34416361211624,[(37, 20504488400),(7, 20504488400)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,10252244200,0,3176980601124,[(39, 31239380610500),(15, 25630610500)],[47,63,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,9368469380124,0,59321157294568,[(37, -12420859566896),(21, 20504488400)],[53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,9363343258024,0,59295526684068,[(53, 25630610500),(39, -15526074458620),(23, 25630610500)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3115467135924,0,21808269951468,[(55, 37487256732600),(47, -18631289350344),(31, 30756732600)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 53 (default : Site)) (HAppend.hAppend [⟨20,6253002244200,0,43765889587300,[(53, 15577335679620)],[117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,6247876122100,0,43735132854700,[(117, 30756732600),(55, 18692802815544)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 43735132854700),(63, 21808269951468)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,117,119]⟩
def initial : Sparse.Cells := [(22, 60, 462857714445108),(21, 18, -497067708502674),(20, 3, -84953439548859),(19, 42, -743254306398474),(18, 15, -692598581384775),(17, 3, -131685446587719),(16, 9, -80184695374673),(15, 4, -140444082777492),(14, 1, -34584630309501),(13, 18, -365651897661730),(12, 5, -114591744312865),(11, 8, -358646690900584),(10, 2, -84720965688122),(9, 3, -130824198532183),(8, 1, -40820690703449),(7, 5, -64826288091681),(6, 2, -33900340112090),(5, 3, -105941470421591),(4, 1, -34600008675801),(3, 2, -71387596844690),(2, 1, -32422681426913),(1, 1, -34610260920001),(0, 1, -32427807549013)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,38,[]⟩,⟨2,46,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,14,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06711

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06711

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06711

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06711

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06711

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06711

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06711

namespace NOTTKernel.R06711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,53],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06711
