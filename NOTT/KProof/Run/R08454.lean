import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,103],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054850944001,[],[[186672721206900000,4,4,5],[33703180802590000,7,5,6],[16920154081300000000,1,7],[1685159040130000000000,5,6,7],[1392636627413000,13,3,5,6],[68563680000000000,1,0],[68563680000000000,1,1],[68563680000000000,1,2],[68563680000000000,1,3],[68563680000000000,1,4],[68563680000000000,1,5],[68563680000000000,1,6]]⟩
def wire : List Int := (([8,7,-12345331534532,29,0,0,0,1740009984127,0,0,1,1,0,1733153616127,0,1,0,6856368000,2,1,0,1733153616127,0,1,0,6856368000,3,2,1,1726297248127,0,2,2,13712736000,1,13712736000,5,2,1,4385046588145,0,1,1,-5303785944036,7,3,1,4514087961184] ++ ([0,2,5,-387124119117,3,-8363372139171,11,3,1,326804252714,0,1,3,4198478986239,15,4,1,3114594965771,0,2,11,-11151162852228,7,5597971981652,21,3,1,2375565267038,0,1,5,6028443963321,23,4,1,2504606640077,0,2,21,-516165492156,7,8037925284428,31,5,1,1105113644664,0,2] ++ [23,6997464977065,15,10047406605535,39,4,1,3422687052521,0,1,7,4365603634652,47,5,1,2023194057108,0,2,39,6997464977065,15,5457004543315,55,5,1,1413205731414,0,2,39,10047406605535,23,5457004543315,63,6,1,13712736001,0,3,55,8396957972478,47,12056887926642,31,6548405451978,69,3,1,4378190220144])) ++ (([0,1,5,20569104003,71,4,1,4507231593183,0,2,69,-516165492156,7,27425472004,79,5,1,3107738597770,0,2,71,6997464977065,15,34281840005,85,4,1,2368708899037,0,2,69,8037925284428,21,27425472004,87,5,1,2497750272076,0,3,85,-645206865195,71,10047406605535,23,34281840005,95,6] ++ [1,1098257276663,0,3,87,8396957972478,79,12056887926642,31,41138208006,103,5,1,3415830684520,0,2,71,5457004543315,39,34281840005,111,6,1,2016337689107,0,3,103,8396957972478,79,6548405451978,47,41138208006,119,6,1,1406349363413,0,3,103,12056887926642,87,6548405451978,55,41138208006,127,7,1,6856368000]) ++ ([0,4,119,9796450967891,111,14066369247749,95,7639806360641,63,47994576007,231,6,1,3408974316520,0,1,103,41138208000,239,7,1,2009481321107,0,2,231,9796450967891,111,47994576000,247,7,1,1399492995413,0,2,231,14066369247749,119,47994576000,255,8,1,0,0,3,247,11195943963304,239,16075850568856] ++ [127,54850944000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,231,239,247,255],29,255,-12345331534532,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1740009984127,0,9766542815531,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1733153616127,0,9759686447531,[(0, 6856368000)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1733153616127,0,9759686447531,[(0, 6856368000)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend [⟨3,1726297248127,0,9745973711531,[(2, 13712736000),(1, 13712736000)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4385046588145,0,19160994420215,[(1, -5303785944036)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4514087961184,0,21686641233478,[(5, -387124119117),(3, -8363372139171)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,326804252714,0,5547494725292,[(3, 4198478986239)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3114594965771,0,16698657577520,[(11, -11151162852228),(7, 5597971981652)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2375565267038,0,13132550456894,[(5, 6028443963321)],[21,23,31,55,63,85,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2504606640077,0,13648715949050,[(21, -516165492156),(7, 8037925284428)],[23,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1105113644664,0,6651250971985,[(23, 6997464977065),(15, 10047406605535)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3422687052521,0,18547210098020,[(7, 4365603634652)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2023194057108,0,12159733446649,[(39, 6997464977065),(15, 5457004543315)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1413205731414,0,8499803492485,[(39, 10047406605535),(23, 5457004543315)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,13712736001,0,102845520007,[(55, 8396957972478),(47, 12056887926642),(31, 6548405451978)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4378190220144,0,23484333696352,[(5, 20569104003)],[69,71,79,85,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4507231593183,0,26139021882654,[(69, -516165492156),(7, 27425472004)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3107738597770,0,19751545231283,[(71, 6997464977065),(15, 34281840005)],[79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2368708899037,0,15446408411924,[(69, 8037925284428),(21, 27425472004)],[85,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2497750272076,0,16091615277119,[(85, -645206865195),(71, 10047406605535),(23, 34281840005)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1098257276663,0,7694657304641,[(87, 8396957972478),(79, 12056887926642),(31, 41138208006)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3415830684520,0,21908189838533,[(71, 5457004543315),(39, 34281840005)],[103,111,119,127,231,239,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2016337689107,0,14121220191749,[(103, 8396957972478),(79, 6548405451978),(47, 41138208006)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1406349363413,0,9851301911891,[(103, 12056887926642),(87, 6548405451978),(55, 41138208006)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6856368000,0,54850944000,[(119, 9796450967891),(111, 14066369247749),(95, 7639806360641),(63, 47994576007)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3408974316520,0,25262313211053,[(103, 41138208000)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2009481321107,0,16075850568856,[(231, 9796450967891),(111, 47994576000)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1399492995413,0,11195943963304,[(231, 14066369247749),(119, 47994576000)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 11195943963304),(239, 16075850568856),(127, 54850944000)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(28, 162, 964968346141970),(27, 31, -102381152553861),(26, 31, -225284630048121),(25, 7, -101551247767660),(24, 100, 441723403846992),(23, 24, -100446359344444),(22, 24, -193460408879698),(21, 7, -101839215223660),(20, 28, -94993296613152),(19, 10, -107016914952620),(18, 2, -21170158397380),(17, 9, -130466597360692),(16, 4, -77461235451800),(15, 1, -17621692006565),(14, 24, 42849335586810),(13, 7, -41760466630480),(12, 8, -79198056834542),(11, 3, -46308843465135),(10, 9, -50361599236452),(9, 4, -47421861155210),(8, 1, -11613817147247),(7, 5, -81166631017177),(6, 2, -16252566888586),(5, 3, -59405654369091),(4, 1, -17642261110568),(3, 2, -24649524861064),(2, 1, -12338475166532),(1, 1, -12338475166532),(0, 1, -12345331534532)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08454

namespace NOTTKernel.R08454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08454

namespace NOTTKernel.R08454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08454

namespace NOTTKernel.R08454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08454

namespace NOTTKernel.R08454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08454

namespace NOTTKernel.R08454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08454

namespace NOTTKernel.R08454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,103],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08454
