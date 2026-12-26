import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083847953816,[],[[50000000000000000,7,5,6],[30684407084690000000,1,7],[1942040285758000000000,5,6,7],[104809942270000000,1,0],[104809942270000000,1,1],[104809942270000000,1,2],[104809942270000000,1,3],[104809942270000000,1,4],[104809942270000000,1,5],[104809942270000000,1,6]]⟩
def wire : List Int := (([8,2,-27448101944751,31,0,0,0,3141807668058,0,0,1,1,0,3131326673831,0,1,0,10480994227,2,1,1,6316116959589,0,1,0,-3174309291531,3,2,1,6305635965362,0,2,2,20961988454,1,-6348618583062,5,2,1,3120845679604,0,1,1,20961988454,7,3,1,6295154971135] ++ ([0,2,5,-9522927874593,3,31442982681,9,2,1,3120845679604,0,1,1,20961988454,11,3,1,6295154971135,0,2,9,-9522927874593,3,31442982681,13,3,1,3110364685377,0,2,9,31442982681,5,31442982681,15,4,1,6284673976908,0,3,13,-12697237166124,11,41923976908,7,41923976908,21,3] ++ [1,3110364685377,0,1,5,31442982681,23,4,1,6284673976908,0,2,21,-12697237166124,7,41923976908,29,4,1,3099883691150,0,2,21,41923976908,13,41923976908,31,5,1,6274192982681,0,3,29,-15871546457655,23,52404971135,15,52404971135,39,4,1,41923976908,0,1,7,25012923976908,47,5])) ++ (([1,31442982681,0,2,39,52404971135,15,31266154971135,55,5,1,31442982681,0,2,39,52404971135,23,31266154971135,63,6,1,20961988454,0,3,55,62885965362,47,62885965362,31,37519385965362,66,2,1,7421555393846,0,1,2,-2210876868514,67,3,1,7411074399619,0,2,66,31442982681,3,-3316315302771] ++ [71,4,1,7400593405392,0,2,67,41923976908,7,-4421753737028,75,4,1,7400593405392,0,2,67,41923976908,11,-4421753737028,79,5,1,7390112411165,0,3,75,52404971135,71,52404971135,15,-5527192171285,87,5,1,7390112411165,0,2,71,52404971135,23,-5527192171285,95,6,1,7379631416938,0,3]) ++ ([87,62885965362,79,62885965362,31,-6632630605542,103,5,1,1147362411165,0,2,71,31266154971135,39,-5527192171285,111,6,1,1136881416938,0,3,103,62885965362,79,37519385965362,47,-6632630605542,119,6,1,1136881416938,0,3,103,62885965362,87,37519385965362,55,-6632630605542,127,7,1,1126400422711,0,4,119,73366959589] ++ [111,73366959589,95,43772616959589,63,-7738069039799,223,7,1,6253230994227,0,1,95,7884802958977,255,8,1,0,0,2,223,50025847953816,127,9011203381688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223,255],31,255,-27448101944751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3141807668058,0,16909864363382,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,3131326673831,0,16899383369155,[(0, 10480994227)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩] [⟨2,6316116959589,0,26453754226429,[(0, -3174309291531)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6305635965362,0,26432792237975,[(2, 20961988454),(1, -6348618583062)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3120845679604,0,16878421380701,[(1, 20961988454)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6295154971135,0,26401349255294,[(5, -9522927874593),(3, 31442982681)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3120845679604,0,19936381094943,[(1, 20961988454)],[9,11,13,15,29,31,47,63,75,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6295154971135,0,32644099255294,[(9, -9522927874593),(3, 31442982681)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3110364685377,0,19904938112262,[(9, 31442982681),(5, 31442982681)],[13,15,29,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6284673976908,0,32602175278386,[(13, -12697237166124),(11, 41923976908),(7, 41923976908)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3110364685377,0,19904938112262,[(5, 31442982681)],[21,23,29,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,6284673976908,0,32602175278386,[(21, -12697237166124),(7, 41923976908)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3099883691150,0,22920973849596,[(21, 41923976908),(13, 41923976908)],[29,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,6274192982681,0,38792520307251,[(29, -15871546457655),(23, 52404971135),(15, 52404971135)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,41923976908,0,1388425278386,[(7, 25012923976908)],[39,47,55,63,103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,31442982681,0,1336020307251,[(39, 52404971135),(15, 31266154971135)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,31442982681,0,1336020307251,[(39, 52404971135),(23, 31266154971135)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,20961988454,0,1273134341889,[(55, 62885965362),(47, 62885965362),(31, 37519385965362)],[63,127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,7421555393846,0,40486978237363,[(2, -2210876868514)],[66,67,71,75,79,87,95,103,111,119,127,223,255]⟩] [⟨19,7411074399619,0,40455535254682,[(66, 31442982681),(3, -3316315302771)],[67,71,75,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,7400593405392,0,40413611277774,[(67, 41923976908),(7, -4421753737028)],[71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,7400593405392,0,46656361277774,[(67, 41923976908),(11, -4421753737028)],[75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,7390112411165,0,46603956306639,[(75, 52404971135),(71, 52404971135),(15, -5527192171285)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7390112411165,0,46603956306639,[(71, 52404971135),(23, -5527192171285)],[87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,7379631416938,0,52783820341277,[(87, 62885965362),(79, 62885965362),(31, -6632630605542)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1147362411165,0,9147456306639,[(71, 31266154971135),(39, -5527192171285)],[103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1136881416938,0,9084570341277,[(103, 62885965362),(79, 37519385965362),(47, -6632630605542)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1136881416938,0,9084570341277,[(103, 62885965362),(87, 37519385965362),(55, -6632630605542)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1126400422711,0,9011203381688,[(119, 73366959589),(111, 73366959589),(95, 43772616959589),(63, -7738069039799)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨29,6253230994227,0,50025847953816,[(95, 7884802958977)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(223, 50025847953816),(127, 9011203381688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(30, 189, 1561594817955583),(29, 45, -1439189974801545),(28, 144, -547991652127664),(27, 26, -167571195707628),(26, 40, -216305762627120),(25, 9, -73436307851182),(24, 45, -1794006107955510),(23, 10, -381241453167980),(22, 20, -762482906335960),(21, 6, -218226043442146),(20, 6, -218226043442146),(19, 3, -103822164509071),(18, 1, -32833288104796),(17, 33, -89362290038418),(16, 7, -42224853791550),(15, 11, -58381304774514),(14, 3, -26225617721991),(13, 15, -552678868329300),(12, 3, -82029876007443),(11, 4, -141221070867504),(10, 1, -27385215979389),(9, 8, -282442141735008),(8, 2, -54770431958778),(7, 3, -101264389652715),(6, 1, -27416658962070),(5, 3, -101264389652715),(4, 1, -27416658962070),(3, 2, -64387688781414),(2, 1, -30622411236282),(1, 1, -27437620950524),(0, 1, -27448101944751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,19,[]⟩,⟨5,26,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,22,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03398

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03398

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03398

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03398

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03398

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03398

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03398

namespace NOTTKernel.R03398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03398
