import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061795897010,[],[[142758319986600000,4,6,7],[2473732469122000000000,5,7,8],[3624951861889000,28,5,7,5],[24737324691220000000,32,8,100,997,9970,5],[68662107790000000,1,0],[68662107790000000,1,1],[68662107790000000,1,2],[68662107790000000,1,3],[68662107790000000,1,4],[68662107790000000,1,5],[68662107790000000,1,6],[68662107790000000,1,7],[68662107790000000,1,8]]⟩
def wire : List Int := (([9,7,-19554338215037,29,0,0,0,2535528366131,0,0,1,1,0,2528662155352,0,1,0,6866210779,2,1,0,2528662155352,0,1,0,6866210779,3,2,1,2521795944573,0,2,2,13732421558,1,13732421558,5,2,1,2521795944573,0,1,1,13732421558,7,3,1,2514929733794] ++ ([0,2,5,20598632337,3,20598632337,11,3,1,2514929733794,0,1,3,20598632337,15,4,1,5085724049088,0,2,11,-10283177261176,7,-10283177261176,21,3,1,2618857790745,0,1,5,-291185538516,23,4,1,2611991579966,0,2,21,27464843116,7,-388247384688,31,5,1,5182785895260,0,2] ++ [23,-12853971576470,15,-485309230860,47,5,1,1453905976420,0,1,15,18159090363340,63,6,1,1550967822592,0,2,47,-582371077032,31,21790908436008,85,4,1,1080480323150,0,1,21,6153509870380,87,5,1,1073614112371,0,2,85,34331053895,23,7691887337975,95,6,1,3644408427665,0,2,87,-15424765891764])) ++ ([31,9230264805570,127,7,1,12590354997,0,2,95,25422726508676,63,10768642273165,143,5,1,5079999904870,0,1,15,28620721090,159,6,1,5177061751042,0,2,143,-582371077032,31,34344865308,175,6,1,1448181832202,0,2,143,21790908436008,47,34344865308,191,7,1,1545243678374,0,3,175,-679432923204] ++ ([159,25422726508676,63,40069009526,223,7,1,3638684283447,0,2,159,10768642273165,95,40069009526,255,8,1,6866210779,0,3,223,29054544581344,191,12307019740760,127,45793153744,399,6,1,5073133694091,0,1,143,41197264674,415,7,1,5170195540263,0,2,399,-679432923204,159,48063475453,431,7,1,1441315621423] ++ [0,2,399,25422726508676,175,48063475453,447,8,1,1538377467595,0,3,431,-776494769376,415,29054544581344,191,54929686232,479,8,1,3631818072668,0,2,415,12307019740760,223,54929686232,511,9,1,0,0,3,479,32686362654012,447,13845397208355,255,61795897011])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,399,415,431,447,479,511],29,511,-19554338215037,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2535528366131,0,16022803685763,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2528662155352,0,16015937474984,[(0, 6866210779)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2528662155352,0,17443520674849,[(0, 6866210779)],[2,3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend [⟨3,2521795944573,0,17429788253291,[(2, 13732421558),(1, 13732421558)],[3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2521795944573,0,16002205053426,[(1, 13732421558)],[5,7,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2514929733794,0,17409189620954,[(5, 20598632337),(3, 20598632337)],[7,15,23,31,47,63,87,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2514929733794,0,18169773349052,[(3, 20598632337)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5085724049088,0,28452950610228,[(11, -10283177261176),(7, -10283177261176)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2618857790745,0,16293390591942,[(5, -291185538516)],[21,23,31,63,85,87,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2611991579966,0,17797437005642,[(21, 27464843116),(7, -388247384688)],[23,31,63,87,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5182785895260,0,32667139759928,[(23, -12853971576470),(15, -485309230860)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1453905976420,0,10293860246888,[(15, 18159090363340)],[47,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1550967822592,0,10876231323920,[(47, -582371077032),(31, 21790908436008)],[63,127,191,255,447,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1080480323150,0,10139880721562,[(21, 6153509870380)],[85,87,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,1073614112371,0,10105549667667,[(85, 34331053895),(23, 7691887337975)],[87,95,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3644408427665,0,25530315559431,[(87, -15424765891764),(31, 9230264805570)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,12590354997,0,107589050755,[(95, 25422726508676),(63, 10768642273165)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5079999904870,0,33480291150575,[(15, 28620721090)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5177061751042,0,37791542146447,[(143, -582371077032),(31, 34344865308)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1448181832202,0,11689382714567,[(143, 21790908436008),(47, 34344865308)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1545243678374,0,12368815637771,[(175, -679432923204),(159, 25422726508676),(63, 40069009526)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3638684283447,0,29116340478355,[(159, 10768642273165),(95, 40069009526)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,6866210779,0,61795897011,[(223, 29054544581344),(191, 12307019740760),(127, 45793153744)],[255,511]⟩] (List.replicate 143 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5073133694091,0,38491628947655,[(143, 41197264674)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,5170195540263,0,42899941789699,[(399, -679432923204),(159, 48063475453)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1441315621423,0,13068902438979,[(399, 25422726508676),(175, 48063475453)],[431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1538377467595,0,13845397208355,[(431, -776494769376),(415, 29054544581344),(191, 54929686232)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3631818072668,0,32686362654012,[(415, 12307019740760),(223, 54929686232)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 32686362654012),(447, 13845397208355),(255, 61795897011)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(28, 213, 1429743655971262),(27, 47, -970945443681577),(26, 72, -490869912893071),(25, 15, -118936594017625),(24, 19, -585123664939314),(23, 5, -148632501128875),(22, 94, 352622554486752),(21, 28, -621193185031199),(20, 38, -329285907517844),(19, 10, -97898360186660),(18, 14, -433766887850761),(17, 5, -148838487452245),(16, 28, 20625440304451),(15, 14, -338748255138112),(14, 5, -62371160128294),(13, 1, -13671415250836),(12, 14, -147305467503211),(11, 5, -58186139240995),(10, 9, -282325648801128),(9, 4, -79501625283253),(8, 1, -19824925121216),(7, 5, -148981591057695),(6, 2, -39026281900726),(5, 3, -58539422851089),(4, 1, -19533739582700),(3, 2, -39067479165400),(2, 1, -19547472004258),(1, 1, -19547472004258),(0, 1, -19554338215037)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09357

namespace NOTTKernel.R09357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09357

namespace NOTTKernel.R09357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09357

namespace NOTTKernel.R09357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09357

namespace NOTTKernel.R09357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09357

namespace NOTTKernel.R09357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09357

namespace NOTTKernel.R09357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09357
