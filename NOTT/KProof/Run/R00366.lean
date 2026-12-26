import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223433942687672195603440,[],[[5329111566224173542826990000,7,6,7],[612859197153000000,24,5,242942353834000,1567040913534253],[438714080284700000,24,7,1214711769170000,9492800247880647],[10902716897090244504300000000,1,0],[10902716897090244504300000000,1,1],[10902716897090244504300000000,1,2],[10902716897090244504300000000,1,3],[10902716897090244504300000000,1,4],[10902716897090244504300000000,1,5],[10902716897090244504300000000,1,6],[10902716897090244504300000000,1,7]]⟩
def wire : List Int := (([8,0,-39322598873583,20,0,0,1,5684663667472,0,0,1,1,1,5675688108682,0,1,0,8975558790,2,1,1,5675688108682,0,1,0,8975558790,3,2,1,5666712549892,0,2,2,17951117580,1,17951117580,5,2,1,6757136396440,0,1,1,-2162896575516,7,3,1,6748160837650] ++ [0,2,5,26926676370,3,-3244344863274,15,4,1,6739185278860,0,1,7,35902235160,31,5,1,6730209720070,0,1,15,44877793950,47,5,1,5504491325764,0,1,15,6173469765480,63,6,1,5495515766974,0,2,47,53853352740,31,7408163718576,95,6,1,1243669511886,0,1,31,32919241249104]) ++ ([127,7,1,8975558790,0,2,95,8642857671672,63,38405781457288,133,3,1,6748160837650,0,1,5,26926676370,135,4,1,6739185278860,0,2,133,35902235160,7,35902235160,143,5,1,6730209720070,0,2,135,44877793950,15,44877793950,159,6,1,6721234161280,0,2,143,53853352740,31,53853352740] ++ [175,6,1,5495515766974,0,2,143,7408163718576,47,53853352740,191,7,1,5486540208184,0,3,175,62828911530,159,8642857671672,63,62828911530,223,7,1,1234693953096,0,2,159,38405781457288,95,62828911530,255,8,1,0,0,3,223,9877551624768,191,43892321665472,127,71804470320]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255],20,255,-39322598873583,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5684663667472,0,38497265233302,[],[0,1,2,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] [⟨1,5675688108682,0,38488289674512,[(0, 8975558790)],[1,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,5675688108682,0,38488289674512,[(0, 8975558790)],[2,3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨3,5666712549892,0,38470338556932,[(2, 17951117580),(1, 17951117580)],[3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6757136396440,0,41741610096576,[(1, -2162896575516)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6748160837650,0,41714683420206,[(5, 26926676370),(3, -3244344863274)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6739185278860,0,41678781185046,[(7, 35902235160)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6730209720070,0,41633903391096,[(15, 44877793950)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5504491325764,0,38531439280348,[(15, 6173469765480)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,5495515766974,0,38477585927608,[(47, 53853352740),(31, 7408163718576)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1243669511886,0,8714662141992,[(31, 32919241249104)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,8975558790,0,71804470320,[(95, 8642857671672),(63, 38405781457288)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,6748160837650,0,48417966463906,[(5, 26926676370)],[133,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,6739185278860,0,48382064228746,[(133, 35902235160),(7, 35902235160)],[135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6730209720070,0,48337186434796,[(135, 44877793950),(15, 44877793950)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6721234161280,0,48283333082056,[(143, 53853352740),(31, 53853352740)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,5495515766974,0,43955150577002,[(143, 7408163718576),(47, 53853352740)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5486540208184,0,43892321665472,[(175, 62828911530),(159, 8642857671672),(63, 62828911530)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1234693953096,0,9877551624768,[(159, 38405781457288),(95, 62828911530)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 9877551624768),(191, 43892321665472),(127, 71804470320)],[255]⟩]))))))).toArray,[0,1,2,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(19, 48, 330423079565660),(18, 13, -62975403592979),(17, 26, -893887242390342),(16, 10, -349826192924736),(15, 10, -419692141400178),(14, 7, -293943387679995),(13, 4, -167835611608212),(12, 1, -41449593213939),(11, 9, 17030950891845),(10, 3, -27529563500271),(9, 6, -211802747366628),(8, 3, -107901511332993),(7, 3, -126287287247583),(6, 3, -126421920629433),(5, 3, -126529627334913),(4, 1, -41476519890309),(3, 2, -78591344394426),(2, 1, -39313623314793),(1, 1, -39313623314793),(0, 1, -39322598873583)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00366

namespace NOTTKernel.R00366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00366

namespace NOTTKernel.R00366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00366

namespace NOTTKernel.R00366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00366

namespace NOTTKernel.R00366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00366

namespace NOTTKernel.R00366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00366

namespace NOTTKernel.R00366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00366
