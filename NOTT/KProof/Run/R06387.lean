import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,11,75],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054066940655,[],[[402121529530500000,4,5,6],[1126564366797000000000,5,3,6],[1957569409389000000000,5,6,7],[2894650928508000000,27,8688],[67583675820000000,1,0],[67583675820000000,1,1],[67583675820000000,1,2],[67583675820000000,1,3],[67583675820000000,1,4],[67583675820000000,1,5],[67583675820000000,1,6],[67583675820000000,1,7]]⟩
def wire : List Int := (([8,6,-23901708920832,22,0,0,0,2948717869162,-17367905571048,0,1,1,0,4068523868377,-17367905571048,1,0,-1119805999215,2,1,1,2941959501580,0,1,0,6758367582,3,2,1,4061765500795,0,2,2,-2239611998430,1,13516735164,5,2,1,4061765500795,-17367905571048,1,1,13516735164,7,3,1,4055007133213] ++ [0,2,5,20275102746,3,20275102746,9,2,1,1808636767201,-17367905571048,1,1,4519774202352,11,3,1,4052192282507,0,2,9,-6730666545918,3,28719654864,13,3,1,1801878399619,-17367905571048,2,9,20275102746,5,6779661303528,15,4,1,4045433914925,0,3,13,-8974222061224,11,27033470328,7,38292873152,23,4]) ++ ([1,4340993239130,0,1,7,-1143944423668,31,5,1,4331420020842,0,2,23,47866091440,15,-1429930529585,55,5,1,20275102745,0,1,23,21603590681925,63,6,1,10701884457,0,2,55,57439309728,31,25924308818310,75,4,1,4985330284751,0,1,11,-3732552008976,79,5,1,4978571917169,0,2] ++ ([75,33791837910,15,-4665690011220,95,6,1,5264558023086,0,2,79,-1715916635502,31,-5598828013464,127,7,1,943839886701,0,2,95,30245026954695,63,-6531966015708,203,5,1,4041490398050,0,1,75,4719199433505,207,6,1,4034732030468,0,2,203,40550205492,79,5663039320206,223,7,1,4320718136385,0,2] ++ [207,-2001902741419,95,6606879206907,255,8,1,0,0,2,223,34565745091080,127,7550719093608])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,203,207,223,255],22,255,-23901708920832,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2948717869162,-17367905571048,19323260117783,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩] [⟨1,4068523868377,-17367905571048,21078958610499,[(0, -1119805999215)],[1,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩]) (HAppend.hAppend [⟨2,2941959501580,0,19316501750201,[(0, 6758367582)],[2,3,7,11,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩] (HAppend.hAppend [⟨3,4061765500795,0,21556113748631,[(2, -2239611998430),(1, 13516735164)],[3,7,11,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4061765500795,-17367905571048,21556113748631,[(1, 13516735164)],[5,7,13,15,23,31,55,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4055007133213,0,21535838645885,[(5, 20275102746),(3, 20275102746)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1808636767201,-17367905571048,16559184408147,[(1, 4519774202352)],[9,11,13,15,31,63,75,79,95,127,203,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4052192282507,0,25540164836953,[(9, -6730666545918),(3, 28719654864)],[11,15,31,63,75,79,95,127,203,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1801878399619,-17367905571048,16538909305401,[(9, 20275102746),(5, 6779661303528)],[13,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4045433914925,0,25513131366625,[(13, -8974222061224),(11, 27033470328),(7, 38292873152)],[15,31,63,79,95,127,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4340993239130,0,22679783069553,[(7, -1143944423668)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4331420020842,0,26943061896210,[(23, 47866091440),(15, -1429930529585)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,20275102745,0,1076192387628,[(23, 21603590681925)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,10701884457,0,1018753077900,[(55, 57439309728),(31, 25924308818310)],[63,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4985330284751,0,36113621250711,[(11, -3732552008976)],[75,79,95,127,203,207,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,4978571917169,0,36079829412801,[(75, 33791837910),(15, -4665690011220)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5264558023086,0,37795746048303,[(79, -1715916635502),(31, -5598828013464)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,943839886701,0,7550719093608,[(95, 30245026954695),(63, -6531966015708)],[127,255]⟩]) (HAppend.hAppend (List.replicate 75 (default : Site)) (HAppend.hAppend [⟨18,4041490398050,0,32604392555153,[(75, 4719199433505)],[203,207,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4034732030468,0,32563842349661,[(203, 40550205492),(79, 5663039320206)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4320718136385,0,34565745091080,[(207, -2001902741419),(95, 6606879206907)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 34565745091080),(127, 7550719093608)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,203,207,223]⟩
def initial : Sparse.Cells := [(21, 72, 386335112369278),(20, 36, -952984651353945),(19, 14, -350551362463493),(18, 3, -75357586416861),(17, 36, -176872946925545),(16, 22, -719757993062540),(15, 11, -337608859185374),(14, 3, -89515184717376),(13, 14, -31058022646383),(12, 3, -14710794838437),(11, 11, -301686942738540),(10, 3, -79521566884212),(9, 8, -210869529891968),(8, 2, -73445613638400),(7, 3, -78317528690448),(6, 1, -37869646288743),(5, 3, -76089733613208),(4, 1, -42375903755931),(3, 2, -51142560736563),(2, 1, -23894950553250),(1, 1, -42389420491095),(0, 1, -41269614491880)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,12,[]⟩,⟨7,5,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06387

namespace NOTTKernel.R06387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06387

namespace NOTTKernel.R06387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06387

namespace NOTTKernel.R06387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06387

namespace NOTTKernel.R06387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06387

namespace NOTTKernel.R06387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06387

namespace NOTTKernel.R06387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,11,75],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06387
