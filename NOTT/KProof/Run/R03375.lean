import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047664021202,[],[[349341317318900000,4,1,2],[30131736536230000,7,4,5],[4738496962690000000,1,6],[2769606754576000000,27,7958],[256765868229000000,21],[68091458860000000,1,0],[68091458860000000,1,1],[68091458860000000,1,2],[68091458860000000,1,3],[68091458860000000,1,4],[68091458860000000,1,5]]⟩
def wire : List Int := (([7,6,-24928012642683,23,0,0,0,4052163541625,-16617640527456,0,1,1,0,4042909006519,-16617640527456,1,0,9254535106,2,1,1,40854875313,0,1,0,4011308666312,3,2,1,31600340207,0,2,2,18509070212,1,8022617332624,5,2,1,8024116866422,-16617640527456,1,1,-7962415719806,7,3,1,4012808200110] ++ [0,2,5,12033925998936,3,-11943623579709,9,2,1,4036099860633,-16617640527456,1,1,13618291772,11,3,1,24791194321,0,2,9,12033925998936,3,20427437658,13,3,1,8017307720536,-16617640527456,2,9,-11943623579709,5,20427437658,15,4,1,4005999054224,0,3,13,16045234665248,11,-15924831439612,7,27236583544,21,3]) ++ ([1,4255209755306,-16617640527456,1,5,11306721333348,23,4,1,243901088994,0,2,21,16045234665248,7,15075628444464,29,4,1,4248400609420,-16617640527456,2,21,27236583544,13,15075628444464,31,5,1,237091943108,0,3,29,20056543331560,23,34045729430,15,18844535555580,37,3,1,11030481374159,-16617640527456,1,5,-9019093523211,39,4] ++ ([1,7019172707847,0,2,37,16045234665248,7,-12025458030948,45,4,1,11023672228273,-16617640527456,2,37,27236583544,13,-12025458030948,47,5,1,7012363561961,0,3,45,20056543331560,39,34045729430,15,-15031822538685,53,4,1,7261574263043,-16617640527456,2,37,15075628444464,21,-12025458030948,55,5,1,3250265596731,0,3,53,20056543331560] ++ [39,18844535555580,23,-15031822538685,61,5,1,7254765117157,-16617640527456,3,53,34045729430,45,18844535555580,29,-15031822538685,63,6,1,3243456450845,0,4,61,24067851997872,55,40854875316,47,22613442666696,31,-18038187046422,127,7,1,0,0,1,63,22704195155915])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127],23,127,-24928012642683,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4052163541625,-16617640527456,11635957399643,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127]⟩] [⟨1,4042909006519,-16617640527456,15628756995743,[(0, 9254535106)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127]⟩]) (HAppend.hAppend [⟨2,40854875313,0,7624648733331,[(0, 4011308666312)],[2,3,7,11,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend [⟨3,31600340207,0,7606139663119,[(2, 18509070212),(1, 8022617332624)],[3,7,11,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,8024116866422,-16617640527456,31809608282323,[(1, -7962415719806)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4012808200110,0,19775682283387,[(5, 12033925998936),(3, -11943623579709)],[7,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4036099860633,-16617640527456,19619638224397,[(1, 13618291772)],[9,11,13,15,29,31,45,47,61,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,24791194321,0,7585712225461,[(9, 12033925998936),(3, 20427437658)],[11,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,8017307720536,-16617640527456,39555778330321,[(9, -11943623579709),(5, 20427437658)],[13,15,29,31,45,47,61,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4005999054224,0,23510543665073,[(13, 16045234665248),(11, -15924831439612),(7, 27236583544)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,4255209755306,-16617640527456,20745288504171,[(5, 11306721333348)],[21,23,29,31,53,55,61,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,243901088994,0,4700053838923,[(21, 16045234665248),(7, 15075628444464)],[23,31,55,63,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4248400609420,-16617640527456,24722551441053,[(21, 27236583544),(13, 15075628444464)],[29,31,61,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,237091943108,0,4666008109493,[(29, 20056543331560),(23, 34045729430),(15, 18844535555580)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,11030481374159,-16617640527456,57634820252059,[(5, -9019093523211)],[37,39,45,47,53,55,61,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,7019172707847,0,41589585586811,[(37, 16045234665248),(7, -12025458030948)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,11023672228273,-16617640527456,65374181154171,[(37, 27236583544),(13, -12025458030948)],[45,47,61,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,7012363561961,0,45317637822611,[(45, 20056543331560),(39, 34045729430),(15, -15031822538685)],[47,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,7261574263043,-16617640527456,42801593362791,[(37, 15075628444464),(21, -12025458030948)],[53,55,61,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3250265596731,0,22745050031231,[(53, 20056543331560),(39, 18844535555580),(23, -15031822538685)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,7254765117157,-16617640527456,46772047153787,[(53, 34045729430),(45, 18844535555580),(29, -15031822538685)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3243456450845,0,22704195155915,[(61, 24067851997872),(55, 40854875316),(47, 22613442666696),(31, -18038187046422)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(63, 22704195155915)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩
def initial : Sparse.Cells := [(22, 48, 243524614167915),(21, 48, -846276753316005),(20, 8, -378598368562203),(19, 10, -192352011311952),(18, 2, -93659830486025),(17, 15, -558507811773021),(16, 3, -185486378196553),(15, 4, -144460237447167),(14, 1, -58517907878050),(13, 15, -111339884928723),(12, 3, -110958390389170),(11, 4, -42831163164372),(10, 1, -38192093021491),(9, 8, -218465350314589),(8, 2, -102944790840151),(7, 3, -50624694622665),(6, 1, -41522780343261),(5, 3, -82528830668977),(4, 1, -49498814354839),(3, 2, -37794335681112),(2, 1, -20916703976371),(1, 1, -41536398635033),(0, 1, -41545653170139)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,28,[]⟩,⟨7,6,[]⟩,⟨9,17,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,14,[]⟩,⟨23,4,[]⟩,⟨29,4,[]⟩]
def batchB011 : List Choice := [⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB011))⟩
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB011))
end NOTTKernel.R03375

namespace NOTTKernel.R03375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03375
