import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,223],5)
def packet : Insertion.Rows.Replay.Packet := ⟨704503800000000000,7047433706769326871000,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,11,39,25,115,25,140],[[97910109072001486260000000,0,3,4],[88014277184449395780000000,0,5,6],[157382723513185410240000000,0,6,7],[1964111994117266994000000000,1,8],[341582189253232047120000000,23],[2661896411145972000000000,1,0],[2661896411145972000000000,1,1],[2661896411145972000000000,1,2],[2661896411145972000000000,1,3],[2661896411145972000000000,1,4],[2661896411145972000000000,1,5],[2661896411145972000000000,1,6],[2661896411145972000000000,1,7],[1,33,11,0,10247465677596961413600000000000],[1,34,11,1,3415821892532320471200000000000],[1,33,13,1,13663287570129281884800000000000],[1,34,13,0,6831643785064640942400000000000],[1,33,15,1,3415821892532320471200000000000],[1,34,15,0,426977736566540058900000000000],[1,33,31,1,3415821892532320471200000000000],[1,34,31,0,310529262957483679200000000000],[1,33,47,1,3415821892532320471200000000000],[1,34,47,0,310529262957483679200000000000],[1,33,63,1,6831643785064640942400000000000],[1,34,63,0,243987278038022890800000000000],[1,33,95,1,3415821892532320471200000000000],[1,34,95,0,243987278038022890800000000000],[1,33,127,1,10247465677596961413600000000000],[1,34,127,0,200930699560724733600000000000],[1,33,159,1,3415821892532320471200000000000],[1,34,159,0,310529262957483679200000000000],[1,33,191,1,10247465677596961413600000000000],[1,34,191,0,262755530194793882400000000000],[1,33,223,1,6831643785064640942400000000000],[1,34,223,0,273265751402585637696000000000],[1,33,255,1,27326575140258563769600000000000],[1,34,255,0,237622392523987511040000000000],[1,33,479,1,6831643785064640942400000000000],[1,34,479,0,273265751402585637696000000000],[1,33,511,1,34158218925323204712000000000000],[1,34,511,0,243987278038022890800000000000]]⟩
def wire : List Int := (([9,5,-4537480468823,26,0,0,0,281816388415,0,0,1,1,0,281438548521,0,1,0,377839894,2,1,0,281438548521,0,1,0,377839894,3,2,0,281060708627,0,2,2,755679788,1,755679788,5,2,1,281060708627,0,1,1,755679788,7,3,1,280682868733] ++ ([0,2,5,1133519682,3,1133519682,9,2,1,281060708627,0,1,1,755679788,11,3,1,280682868733,-4848549990124,2,9,1133519682,3,1133519682,13,3,1,280682868733,9697099980248,2,9,1133519682,5,1133519682,15,4,1,280305028839,606068748765,3,13,1511359576,11,1511359576,7,1511359576,23,4] ++ [1,280305028839,0,1,7,1391285397303,31,5,1,279927188945,440777271829,2,23,1889199470,15,1889199470,39,4,1,280305028839,0,1,7,1511359576,47,5,1,279927188945,440777271829,2,39,1889199470,15,1889199470,55,5,1,279927188945,0,2,39,1391663237197,23,1889199470,63,6,1,279549349051])) ++ ([346324999294,3,55,2267039364,47,2267039364,31,2267039364,87,5,1,279927188945,0,1,23,1251197963801,95,6,1,279549349051,346324999294,2,87,2267039364,31,1251575803695,119,6,1,279549349051,0,2,87,2267039364,55,2267039364,127,7,1,279171509157,285208822948,3,119,2644879258,95,2644879258,63,2644879258] ++ ([159,6,1,279549349051,440777271829,1,31,2236218417812,191,7,1,279171509157,372965383855,2,159,2644879258,63,2236596257706,223,7,1,279171509157,387883999209,2,159,1251953643589,95,2644879258,255,8,1,278793669263,337290434095,3,223,3022719152,191,3022719152,127,3022719152,479,8,1,377839894,387883999209,1,223,2230349354104] ++ [511,9,1,0,346324999294,2,479,3400559046,255,2509143023367])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479,511],26,511,-4537480468823,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,281816388415,0,2522745259551,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,281438548521,0,2522367419657,[(0, 377839894)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479,511]⟩] [⟨2,281438548521,0,2522367419657,[(0, 377839894)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,281060708627,0,2521611739869,[(2, 755679788),(1, 755679788)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,281060708627,0,2521611739869,[(1, 755679788)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,280682868733,0,2520478220187,[(5, 1133519682),(3, 1133519682)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,281060708627,0,2521611739869,[(1, 755679788)],[9,11,13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,280682868733,-4848549990124,2520478220187,[(9, 1133519682),(3, 1133519682)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,280682868733,9697099980248,2520478220187,[(9, 1133519682),(5, 1133519682)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,280305028839,606068748765,2518966860611,[(13, 1511359576),(11, 1511359576),(7, 1511359576)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,280305028839,0,2518966860611,[(7, 1391285397303)],[23,31,55,63,87,95,119,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,279927188945,440777271829,2517077661141,[(23, 1889199470),(15, 1889199470)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,280305028839,0,2518966860611,[(7, 1511359576)],[39,47,55,63,119,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,279927188945,440777271829,2517077661141,[(39, 1889199470),(15, 1889199470)],[47,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,279927188945,0,2517077661141,[(39, 1391663237197),(23, 1889199470)],[55,63,119,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,279549349051,346324999294,2514810621777,[(55, 2267039364),(47, 2267039364),(31, 2267039364)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,279927188945,0,2238661831772,[(23, 1251197963801)],[87,95,119,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,279549349051,346324999294,2236394792408,[(87, 2267039364),(31, 1251575803695)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,279549349051,0,2514810621777,[(87, 2267039364),(55, 2267039364)],[119,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,279171509157,285208822948,2512165742519,[(119, 2644879258),(95, 2644879258),(63, 2644879258)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,279549349051,440777271829,2514810621777,[(31, 2236218417812)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,279171509157,372965383855,2512165742519,[(159, 2644879258),(63, 2236596257706)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,279171509157,387883999209,2233749913150,[(159, 1251953643589),(95, 2644879258)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,278793669263,337290434095,2509143023367,[(223, 3022719152),(191, 3022719152),(127, 3022719152)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,377839894,387883999209,3400559046,[(223, 2230349354104)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,346324999294,0,[(479, 3400559046),(255, 2509143023367)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 140, 54484694201618),(24, 25, 20597460648796),(23, 115, -254749228110543),(22, 25, -35161273203804),(21, 39, -58202094937308),(20, 11, -16233666875311),(19, 51, -161733472671918),(18, 9, -24510019846905),(17, 14, -32736124717574),(16, 3, -5678190205065),(15, 28, -104622216949597),(14, 6, -18852232996116),(13, 11, -45001391584424),(12, 3, -13601106209649),(11, 11, -40832069471243),(10, 3, -9431784096468),(9, 8, -31421066568944),(8, 2, 10323773101578),(7, 3, -28151290258749),(6, 1, -4536346949141),(5, 3, -13605640288377),(4, 1, -4536346949141),(3, 2, -9072693898282),(2, 1, -4537102628929),(1, 1, -4537102628929),(0, 1, -4537480468823)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,28,[]⟩,⟨7,37,[]⟩]
def batchB002 : List Choice := [⟨9,61,[]⟩]
def batchB003 : List Choice := [⟨11,105,[]⟩]
def batchB004 : List Choice := [⟨13,7,[]⟩,⟨15,17,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨39,17,[]⟩,⟨47,8,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 13, 13293011461792472749296144885261456773600127526370634289860255654251940308026989179136630798570484206687142509361712947093035234010593721630119239622186468751488374064375946348252468635445160301697435429879799728588642019493657380511994196231877802776961412850782368226832236037659474985201859218808218988781624542019711511888615410623652348799138680580804997818206696415397459160610765107430715344076385208230007261489180051515549365186752842575897)] 7 9374369833872831576075)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 13, 13293011461792472749296144885261456773600127526370634289860255654251940308026989179136630798570484206687142509361712947093035234010593721630119239622186468751488374064375946348252468635445160301697435429879799728588642019493657380511994196231877802776961412850782368226832236037659474985201859218808218988781624542019711511888615410623652348799138680580804997818206696415397459160610765107430715344076385208230007261489180051515549365186752842575897)] 4 1091320281135)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 [] sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 [] sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 105 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB004))
end NOTTKernel.R01759

namespace NOTTKernel.R01759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,223],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01759
