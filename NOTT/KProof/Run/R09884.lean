import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,77],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029728451599,[],[[173634910685100000,4,1,2],[29484977527600000,7,5,6],[27957711977620000000,1,7],[1339770305262000000000,5,6,7],[1183327693814000,28,4,6,3],[37160564500000000,1,0],[37160564500000000,1,1],[37160564500000000,1,2],[37160564500000000,1,3],[37160564500000000,1,4],[37160564500000000,1,5],[37160564500000000,1,6]]⟩
def wire : List Int := (([8,7,-23035517694122,23,0,0,0,2948189807888,0,0,1,1,0,3070879966417,0,1,0,-122690158529,2,1,0,1081718429609,0,1,0,1866471378279,3,2,1,1204408588138,0,2,2,-245380317058,1,3732942756558,5,2,1,4677106801840,0,1,1,-3212453670846,7,3,1,2810635423561] ++ [0,2,5,5599414134837,3,-4818680506269,13,3,1,6746010167101,0,1,5,-6206710095783,15,4,1,4879538788822,0,2,13,7465885513116,7,-8275613461044,19,3,1,17364837874,0,1,3,3561131250792,23,4,1,1623591673297,0,2,19,-6424907341692,7,4748175001056,31,5,1,3692495038558,0,2]) ++ ([23,-10344516826305,15,5935218751320,47,5,1,1194475863164,0,1,15,18425314628290,63,6,1,7432112900,0,2,47,7122262501584,31,22110377553948,77,4,1,8194578946701,0,1,13,-5794275118400,79,5,1,6328107568422,0,2,77,9332356891395,15,-7242843898000,95,6,1,5141063818158,0,2,79,7122262501584] ++ ([31,-8691412677600,111,6,1,2643044642764,0,2,79,22110377553948,47,-8691412677600,127,7,1,1456000892500,0,3,111,8309306251848,95,25795440479606,63,-10139981457200,205,5,1,6738578054201,0,1,77,7280004462500,207,6,1,4872106675922,0,2,205,11198828269674,79,8736005355000,223,7,1,3685062925658,0,2] ++ [207,8309306251848,95,10192006247500,239,7,1,1187043750264,0,2,207,25795440479606,111,10192006247500,255,8,1,0,0,3,239,9496350002112,223,29480503405264,127,11648007140000])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,205,207,223,239,255],23,255,-23035517694122,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2948189807888,0,12031201380764,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] [⟨1,3070879966417,0,14143053076101,[(0, -122690158529)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1081718429609,0,10164730002485,[(0, 1866471378279)],[2,3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1204408588138,0,10410110319543,[(2, -245380317058),(1, 3732942756558)],[3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4677106801840,0,23621475546336,[(1, -3212453670846)],[5,7,13,15,23,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2810635423561,0,18022061411499,[(5, 5599414134837),(3, -4818680506269)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,6746010167101,0,34521488325790,[(5, -6206710095783)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4879538788822,0,27055602812674,[(13, 7465885513116),(7, -8275613461044)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,17364837874,0,6848979068751,[(3, 3561131250792)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1623591673297,0,13273886410443,[(19, -6424907341692),(7, 4748175001056)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3692495038558,0,23618403236748,[(23, -10344516826305),(15, 5935218751320)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1194475863164,0,8630288184384,[(15, 18425314628290)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7432112900,0,1508025682800,[(47, 7122262501584),(31, 22110377553948)],[63,127,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨13,8194578946701,0,51131090694955,[(13, -5794275118400)],[77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6328107568422,0,41798733803560,[(77, 9332356891395),(15, -7242843898000)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5141063818158,0,37443447619606,[(79, 7122262501584),(31, -8691412677600)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,2643044642764,0,19688356249612,[(79, 22110377553948),(47, -8691412677600)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1456000892500,0,11648007140000,[(111, 8309306251848),(95, 25795440479606),(63, -10139981457200)],[127,255]⟩] (List.replicate 77 (default : Site))) (HAppend.hAppend [⟨18,6738578054201,0,46490618751392,[(77, 7280004462500)],[205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4872106675922,0,35291790481718,[(205, 11198828269674),(79, 8736005355000)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3685062925658,0,29480503405264,[(207, 8309306251848),(95, 10192006247500)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1187043750264,0,9496350002112,[(207, 25795440479606),(111, 10192006247500)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 9496350002112),(223, 29480503405264),(127, 11648007140000)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(22, 71, 260076986748001),(21, 15, -59805803287904),(20, 20, -437414202743995),(19, 6, -155410079288279),(18, 1, -31091642275180),(17, 36, -394086582397060),(16, 9, -150896423104761),(15, 14, -474548048431804),(14, 5, -179197292057773),(13, 1, -38371646737680),(12, 13, -72742274898011),(11, 4, -47485368106328),(10, 9, -252739354783551),(9, 5, -103571019037818),(8, 2, -33717429227410),(7, 4, -121186626619488),(6, 1, -32577371619280),(5, 3, -71248300130192),(4, 1, -26370661523497),(3, 2, -40839691728994),(2, 1, -21169046315843),(1, 1, -23158207852651),(0, 1, -23035517694122)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09884

namespace NOTTKernel.R09884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09884

namespace NOTTKernel.R09884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09884

namespace NOTTKernel.R09884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09884

namespace NOTTKernel.R09884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09884

namespace NOTTKernel.R09884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09884

namespace NOTTKernel.R09884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,77],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09884
