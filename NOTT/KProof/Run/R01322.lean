import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039813716728,[],[[36783273150120000,7,5,6],[30750311966460000,7,6,7],[162332074417100000000,25,7,20,173],[49767145910000000,1,0],[49767145910000000,1,1],[49767145910000000,1,2],[49767145910000000,1,3],[49767145910000000,1,4],[49767145910000000,1,5],[49767145910000000,1,6],[49767145910000000,1,7]]⟩
def wire : List Int := (([8,4,-25426346877804,26,0,0,0,3286455205068,0,0,1,1,1,3281478490477,0,1,0,4976714591,2,1,1,3281478490477,0,1,0,4976714591,3,2,1,4040800779813,0,2,2,-1518644578672,1,-1518644578672,5,2,1,3276501775886,0,1,1,9953429182,7,3,1,4035824065222] ++ ([0,2,5,-2277966868008,3,14930143773,9,2,1,3276501775886,0,1,1,9953429182,11,3,1,4035824065222,0,2,9,-2277966868008,3,14930143773,13,3,1,3271525061295,0,2,9,14930143773,5,14930143773,15,4,1,4030847350631,0,3,13,-3037289157344,11,19906858364,7,19906858364,23,4] ++ [1,4945095604778,0,1,7,-3637086158224,31,5,1,4940118890187,0,2,23,24883572955,15,-4546357697780,63,6,1,342566606438,0,1,31,27585313702494,87,5,1,4779116004627,0,1,23,829898000755,95,6,1,4774139290036,0,2,87,29860287546,31,995877600906,127,7,1,176587006287,0,2])) ++ ([95,32182865986243,63,1161857201057,131,3,1,3864213773526,0,1,3,529761018861,135,4,1,3859237058935,0,2,131,19906858364,7,706348025148,139,4,1,3859237058935,0,2,131,19906858364,11,706348025148,143,5,1,3854260344344,0,3,139,24883572955,135,24883572955,15,882935031435,151,5,1,4768508598491] ++ ([0,2,135,-4546357697780,23,882935031435,159,6,1,4763531883900,0,3,151,29860287546,143,-5455629237336,31,1059522037722,191,7,1,165979600151,0,2,159,32182865986243,63,1236109044009,215,6,1,4602528998340,0,2,151,995877600906,87,1059522037722,223,7,1,4597552283749,0,3,215,34837002137,159,1161857201057] ++ [95,1236109044009,255,8,1,0,0,3,223,36780418269992,191,1327836801208,127,1412696050296])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255],26,255,-25426346877804,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3286455205068,0,22595472980133,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨1,3281478490477,0,22590496265542,[(0, 4976714591)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩] [⟨2,3281478490477,0,24119094273396,[(0, 4976714591)],[2,3,7,11,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend [⟨3,4040800779813,0,25637738852068,[(2, -1518644578672),(1, -1518644578672)],[3,7,11,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3276501775886,0,22580542836360,[(1, 9953429182)],[5,7,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4035824065222,0,25622808708295,[(5, -2277966868008),(3, 14930143773)],[7,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3276501775886,0,22580542836360,[(1, 9953429182)],[9,11,13,15,31,63,95,127,139,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4035824065222,0,25622808708295,[(9, -2277966868008),(3, 14930143773)],[11,15,31,63,95,127,139,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3271525061295,0,22565612692587,[(9, 14930143773),(5, 14930143773)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4030847350631,0,25602901849931,[(13, -3037289157344),(11, 19906858364),(7, 19906858364)],[15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4945095604778,0,30174143120666,[(7, -3637086158224)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4940118890187,0,30149259547711,[(23, 24883572955),(15, -4546357697780)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,342566606438,0,2563945845217,[(31, 27585313702494)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4779116004627,0,33625422324085,[(23, 829898000755)],[87,95,127,215,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4774139290036,0,33595562036539,[(87, 29860287546),(31, 995877600906)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,176587006287,0,1412696050296,[(95, 32182865986243),(63, 1161857201057)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3864213773526,0,28099863981434,[(3, 529761018861)],[131,135,139,143,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3859237058935,0,28079957123070,[(131, 19906858364),(7, 706348025148)],[135,143,151,159,191,215,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,3859237058935,0,28079957123070,[(131, 19906858364),(11, 706348025148)],[139,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3854260344344,0,28055073550115,[(139, 24883572955),(135, 24883572955),(15, 882935031435)],[143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4768508598491,0,33540563074997,[(135, -4546357697780),(23, 882935031435)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,4763531883900,0,33510702787451,[(151, 29860287546),(143, -5455629237336),(31, 1059522037722)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,165979600151,0,1327836801208,[(159, 32182865986243),(63, 1236109044009)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,4602528998340,0,36815255272129,[(151, 995877600906),(87, 1059522037722)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,4597552283749,0,36780418269992,[(215, 34837002137),(159, 1161857201057),(95, 1236109044009)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 36780418269992),(191, 1327836801208),(127, 1412696050296)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(25, 135, 525947917367022),(24, 62, -1846898439886162),(23, 11, -323550527469925),(22, 48, 2693212005611),(21, 37, -1156534241619057),(20, 8, -244734997119669),(19, 18, -476917304864794),(18, 5, -132201202452139),(17, 5, -132201202452139),(16, 2, -52820507446048),(15, 25, -9286355207315),(14, 14, -427491120875922),(13, 3, -89961117270670),(12, 11, -45135787350422),(11, 11, -348574238077856),(10, 3, -92450811272935),(9, 8, -219827215941546),(8, 2, -50792973180516),(7, 3, -81539552798263),(6, 1, -25411416734031),(5, 3, -81539552798263),(4, 1, -25411416734031),(3, 2, -53880029483770),(2, 1, -25421370163213),(1, 1, -25421370163213),(0, 1, -25426346877804)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01322

namespace NOTTKernel.R01322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01322

namespace NOTTKernel.R01322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01322

namespace NOTTKernel.R01322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01322

namespace NOTTKernel.R01322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01322

namespace NOTTKernel.R01322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01322

namespace NOTTKernel.R01322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01322
