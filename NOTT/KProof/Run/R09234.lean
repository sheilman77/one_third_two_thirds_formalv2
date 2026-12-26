import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,75],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040739903864,[],[[32623912824030000,7,5,6],[34371321120510000000,1,7],[1567960375932000000000,5,6,7],[1737608717597000,28,4,6,5],[50924879830000000,1,0],[50924879830000000,1,1],[50924879830000000,1,2],[50924879830000000,1,3],[50924879830000000,1,4],[50924879830000000,1,5],[50924879830000000,1,6]]⟩
def wire : List Int := (([8,7,-28904620216195,23,0,0,0,3472779527931,0,0,1,1,0,3467687039948,0,1,0,5092487983,2,1,0,3467687039948,0,1,0,5092487983,3,2,1,3462594551965,0,2,2,10184975966,1,10184975966,5,2,1,3462594551965,0,1,1,10184975966,7,3,1,3457502063982] ++ [0,2,5,15277463949,3,15277463949,11,3,1,5836329793156,0,1,3,-7121205723573,15,4,1,5831237305173,0,2,11,20369951932,7,-9494940964764,21,3,1,1719893346385,0,1,5,5228103616740,23,4,1,1714800858402,0,2,21,20369951932,7,6970804822320,31,5,1,4088536099593,0,2]) ++ ([23,-11868676205955,15,8713506027900,47,5,1,1752886181546,0,1,15,20391755618135,63,6,1,10184975966,0,2,47,10456207233480,31,24470106741762,75,4,1,7695316553309,0,1,11,-7435947040612,79,5,1,7690224065326,0,2,75,25462439915,15,-9294933800765,95,6,1,5947522859746,0,2,79,10456207233480] ++ ([31,-11153920560918,111,6,1,3611872941699,0,2,79,24470106741762,47,-11153920560918,127,7,1,1869171736119,0,3,111,12198908439060,95,28548457865389,63,-13012907321071,203,5,1,5826144817190,0,1,75,9345858680595,207,6,1,5821052329207,0,2,203,30554927898,79,11215030416714,223,7,1,4078351123627,0,2] ++ [207,12198908439060,95,13084202152833,239,7,1,1742701205580,0,2,207,28548457865389,111,13084202152833,255,8,1,0,0,3,239,13941609644640,223,32626808989016,127,14953373888952])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239,255],23,255,-28904620216195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3472779527931,0,19805648136309,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨1,3467687039948,0,19800555648326,[(0, 5092487983)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3467687039948,0,21538164365923,[(0, 5092487983)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨3,3462594551965,0,21527979389957,[(2, 10184975966),(1, 10184975966)],[3,7,11,15,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3462594551965,0,19790370672360,[(1, 10184975966)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3457502063982,0,21512701926008,[(5, 15277463949),(3, 15277463949)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5836329793156,0,32808799371428,[(3, -7121205723573)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5831237305173,0,32788429419496,[(11, 20369951932),(7, -9494940964764)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1719893346385,0,14562267055620,[(5, 5228103616740)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1714800858402,0,14541897103688,[(21, 20369951932),(7, 6970804822320)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4088536099593,0,26410573309643,[(23, -11868676205955),(15, 8713506027900)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1752886181546,0,12396673801361,[(15, 20391755618135)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,10184975966,0,1940466567881,[(47, 10456207233480),(31, 24470106741762)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,7695316553309,0,51521380979150,[(11, -7435947040612)],[75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7690224065326,0,51495918539235,[(75, 25462439915),(15, -9294933800765)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5947522859746,0,43501831754341,[(79, 10456207233480),(31, -11153920560918)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3611872941699,0,27025811797473,[(79, 24470106741762),(47, -11153920560918)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1869171736119,0,14953373888952,[(111, 12198908439060),(95, 28548457865389),(63, -13012907321071)],[127,255]⟩] (List.replicate 75 (default : Site))) (HAppend.hAppend [⟨18,5826144817190,0,42520622437927,[(75, 9345858680595)],[203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5821052329207,0,42490067510029,[(203, 30554927898),(79, 11215030416714)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4078351123627,0,32626808989016,[(207, 12198908439060),(95, 13084202152833)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1742701205580,0,13941609644640,[(207, 28548457865389),(111, 13084202152833)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 13941609644640),(223, 32626808989016),(127, 14953373888952)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(22, 88, 341605865081249),(21, 21, -186104079532547),(20, 25, -618842797916322),(19, 9, -310039061862692),(18, 2, -68201273671672),(17, 42, -589932988068706),(16, 12, -290011564292352),(15, 16, -627941146450498),(14, 7, -320404110963814),(13, 2, -86892991032862),(12, 14, -92961801945806),(11, 5, -85128597716282),(10, 9, -280345201072782),(9, 4, -89350650581505),(8, 1, -23661239135506),(7, 5, -187087375806957),(6, 2, -72021096951638),(5, 3, -86622195864891),(4, 1, -28889342752246),(3, 2, -57778685504492),(2, 1, -28899527728212),(1, 1, -28899527728212),(0, 1, -28904620216195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,11,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09234

namespace NOTTKernel.R09234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09234

namespace NOTTKernel.R09234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09234

namespace NOTTKernel.R09234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09234

namespace NOTTKernel.R09234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09234

namespace NOTTKernel.R09234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09234

namespace NOTTKernel.R09234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,75],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09234
