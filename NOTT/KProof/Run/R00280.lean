import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1228208566605208725424787,[],[[17125600315532107629250400000,0,5,6],[5217278830073394618537480000,7,5,6],[429507555824400000,24,6,1214711769170000,8602688867880647],[19281139193155322035410000000,1,0],[19281139193155322035410000000,1,1],[19281139193155322035410000000,1,2],[19281139193155322035410000000,1,3],[19281139193155322035410000000,1,4],[19281139193155322035410000000,1,5],[19281139193155322035410000000,1,6]]⟩
def wire : List Int := (([7,0,-26474539871684,26,0,0,1,5473727699356,0,0,1,1,1,5457854683483,0,1,0,15873015873,2,1,1,5457854683483,0,1,0,15873015873,3,2,1,5441981667610,0,2,2,31746031746,1,31746031746,5,2,1,5441981667610,0,1,1,31746031746,7,3,1,5426108651737] ++ ([0,2,5,47619047619,3,47619047619,11,3,1,5426108651737,0,1,3,47619047619,15,4,1,5410235635864,0,2,11,63492063492,7,63492063492,21,3,1,5426108651737,0,1,5,47619047619,23,4,1,5410235635864,0,2,21,63492063492,7,63492063492,31,5,1,5394362619991,0,2] ++ [23,79365079365,15,79365079365,47,5,1,31746031746,0,1,15,26892448020590,63,6,1,15873015873,0,2,47,95238095238,31,32270937624708,64,1,1,5457854683483,0,1,0,1425721899385,65,2,1,5441981667610,0,2,64,31746031746,1,1441594915258,66,2,1,5441981667610,0,2,64,31746031746])) ++ ([2,1441594915258,67,3,1,5426108651737,0,3,66,47619047619,65,47619047619,3,1457467931131,69,3,1,5426108651737,0,2,65,47619047619,5,1457467931131,71,4,1,5410235635864,0,3,69,63492063492,67,63492063492,7,1473340947004,75,4,1,5410235635864,0,2,67,63492063492,11,1473340947004,79,5] ++ ([1,5394362619991,0,3,75,79365079365,71,79365079365,15,1489213962877,85,4,1,5410235635864,0,2,69,63492063492,21,1473340947004,87,5,1,5394362619991,0,3,85,79365079365,71,79365079365,23,1489213962877,95,6,1,5378489604118,0,3,87,95238095238,79,95238095238,31,1505086978750,111,6,1,15873015873] ++ [0,2,79,32270937624708,47,95238095238,127,7,1,0,0,3,111,111111111111,95,37649427228826,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,64,65,66,67,69,71,75,79,85,87,95,111,127],26,127,-26474539871684,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5473727699356,0,27257527385669,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,64,65,66,67,69,71,75,79,85,87,95,111,127]⟩] [⟨1,5457854683483,0,27241654369796,[(0, 15873015873)],[1,3,5,7,11,15,21,23,31,47,63,65,67,69,71,75,79,85,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,5457854683483,0,27241654369796,[(0, 15873015873)],[2,3,7,11,15,23,31,47,63,66,67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend [⟨3,5441981667610,0,27209908338050,[(2, 31746031746),(1, 31746031746)],[3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5441981667610,0,27209908338050,[(1, 31746031746)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5426108651737,0,27162289290431,[(5, 47619047619),(3, 47619047619)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5426108651737,0,27162289290431,[(3, 47619047619)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5410235635864,0,27098797226939,[(11, 63492063492),(7, 63492063492)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,5426108651737,0,32524905878676,[(5, 47619047619)],[21,23,31,63,85,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5410235635864,0,32461413815184,[(21, 63492063492),(7, 63492063492)],[23,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5394362619991,0,32382048735819,[(23, 79365079365),(15, 79365079365)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,31746031746,0,206349206349,[(15, 26892448020590)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,15873015873,0,111111111111,[(47, 95238095238),(31, 32270937624708)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5457854683483,0,32604270958041,[(0, 1425721899385)],[64,65,66,67,69,71,75,79,85,87,95,111,127]⟩] [⟨14,5441981667610,0,32572524926295,[(64, 31746031746),(1, 1441594915258)],[65,67,69,71,75,79,85,87,95,111,127]⟩]) (HAppend.hAppend [⟨15,5441981667610,0,32572524926295,[(64, 31746031746),(2, 1441594915258)],[66,67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend [⟨16,5426108651737,0,32524905878676,[(66, 47619047619),(65, 47619047619),(3, 1457467931131)],[67,71,75,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5426108651737,0,32524905878676,[(65, 47619047619),(5, 1457467931131)],[69,71,79,85,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,5410235635864,0,32461413815184,[(69, 63492063492),(67, 63492063492),(7, 1473340947004)],[71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,5410235635864,0,32461413815184,[(67, 63492063492),(11, 1473340947004)],[75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5394362619991,0,32382048735819,[(75, 79365079365),(71, 79365079365),(15, 1489213962877)],[79,95,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨21,5410235635864,0,37824030403429,[(69, 63492063492),(21, 1473340947004)],[85,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,5394362619991,0,37744665324064,[(85, 79365079365),(71, 79365079365),(23, 1489213962877)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5378489604118,0,37649427228826,[(87, 95238095238),(79, 95238095238),(31, 1505086978750)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,15873015873,0,111111111111,[(79, 32270937624708),(47, 95238095238)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 111111111111),(95, 37649427228826),(63, 111111111111)],[127]⟩]))))))).toArray,[0,1,2,3,5,7,11,15,21,23,31,47,63,64,65,66,67,69,71,75,79,85,87,95,111]⟩
def initial : Sparse.Cells := [(25, 98, 949602393698768),(24, 30, 189467928880145),(23, 54, -1335493313361306),(22, 20, -496531915001540),(21, 4, -99623843317768),(20, 25, -620664893751925),(19, 8, -199247686635536),(18, 12, -298871529953304),(17, 3, -74908358678802),(16, 6, -149816717357604),(15, 2, -50034143881106),(14, 2, -50034143881106),(13, 1, -25048817972299),(12, 14, 57669818934441),(11, 5, 2883191538180),(10, 9, -236128001702301),(9, 4, -105263238851816),(8, 1, -26379301776446),(7, 5, -131579048564770),(6, 2, -52758603552892),(5, 3, -79137905329338),(4, 1, -26426920824065),(3, 2, -52853841648130),(2, 1, -26458666855811),(1, 1, -26458666855811),(0, 1, -26474539871684)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00280

namespace NOTTKernel.R00280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00280

namespace NOTTKernel.R00280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00280

namespace NOTTKernel.R00280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00280

namespace NOTTKernel.R00280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00280

namespace NOTTKernel.R00280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00280

namespace NOTTKernel.R00280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00280
