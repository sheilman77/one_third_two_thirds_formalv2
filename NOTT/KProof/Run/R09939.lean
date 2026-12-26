import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001096511738,[],[[399965704178000000,0,1,2],[132536896178300000,0,3,4],[271162900251700000,0,4,5],[176234613281600000,0,5,6],[580165125430000000,1,5],[1432956376290000000,1,6],[1566445340000000,1,0],[1566445340000000,1,1],[1566445340000000,1,2],[1566445340000000,1,3],[1566445340000000,1,4]]⟩
def wire : List Int := (([7,7,-4898294603787,19,0,0,0,202095372842,0,0,1,1,0,201938728308,0,1,0,156644534,2,1,0,201938728308,0,1,0,156644534,3,2,1,201782083774,0,2,2,313289068,1,313289068,5,2,1,201782083774,0,1,1,3999970330848,7,3,1,201625439240] ++ [0,2,5,469933602,3,469933602,13,3,1,201625439240,0,1,5,469933602,15,4,1,201468794706,0,2,13,626578136,7,626578136,23,4,1,201468794706,0,1,7,1325995539919,31,5,1,201312150172,0,2,23,783222670,15,783222670,35,3,1,143765571231,0,1]) ++ ([3,2885678540146,39,4,1,143608926697,0,2,35,626578136,7,2943695052689,47,5,1,143452282163,0,2,39,783222670,15,3001711565232,55,5,1,143452282163,0,2,39,1326152184453,23,290082562715,63,6,1,143295637629,0,3,55,939867204,47,939867204,31,348099075258,79,5,1,58173157077] ++ [0,1,15,2478824320961,95,6,1,58016512543,0,2,79,939867204,31,2622119958590,111,6,1,156644534,0,2,79,3059728077775,47,859773825774,127,7,1,0,0,3,111,1096511738,95,406115587801,63,1003069463403]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,79,95,111,127],19,127,-4898294603787,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,202095372842,0,1353518206671,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,79,95,111,127]⟩] [⟨1,201938728308,0,1353361562137,[(0, 156644534)],[1,3,5,7,13,15,23,31,35,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,201938728308,0,1353361562137,[(0, 156644534)],[2,3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩] [⟨3,201782083774,0,1353048273069,[(2, 313289068),(1, 313289068)],[3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,201782083774,0,1353048273069,[(1, 3999970330848)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,201625439240,0,1352578339467,[(5, 469933602),(3, 469933602)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,201625439240,0,1352578339467,[(5, 469933602)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,201468794706,0,1351951761331,[(13, 626578136),(7, 626578136)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,201468794706,0,1294091893322,[(7, 1325995539919)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,201312150172,0,1351168538661,[(23, 783222670),(15, 783222670)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,143765571231,0,862280138318,[(3, 2885678540146)],[35,39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,143608926697,0,861653560182,[(35, 626578136),(7, 2943695052689)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,143452282163,0,860870337512,[(39, 783222670),(15, 3001711565232)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,143452282163,0,1004009330607,[(39, 1326152184453),(23, 290082562715)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,143295637629,0,1003069463403,[(55, 939867204),(47, 939867204),(31, 348099075258)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,58173157077,0,407055455005,[(15, 2478824320961)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,58016512543,0,406115587801,[(79, 939867204),(31, 2622119958590)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,156644534,0,1096511738,[(79, 3059728077775),(47, 859773825774)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 1096511738),(95, 406115587801),(63, 1003069463403)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,35,39,47,55,63,79,95,111]⟩
def initial : Sparse.Cells := [(18, 48, 13385497188269),(17, 13, 12843378187024),(16, 11, -1610238627188),(15, 4, -1672301266384),(14, 24, -26402835611644),(13, 8, -5097773051510),(12, 9, -5461197289658),(11, 5, -5884361113708),(10, 2, -4024292260078),(9, 7, -18296536539750),(8, 3, -6714420548212),(7, 4, -11587598550228),(6, 1, -897697694803),(5, 3, -10692407167969),(4, 1, -898167628405),(3, 2, -9795649340370),(2, 1, -4898137959253),(1, 1, -4898137959253),(0, 1, -4898294603787)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,35,43,72,76,85]
def hB000P00000_2 : List Nat := [116,123,124,126,128,130]
def batchB000 : List Choice := [⟨3,141,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,21,[]⟩,⟨7,15,[12]⟩,⟨13,10,[8]⟩,⟨15,8,[4]⟩,⟨23,11,[10]⟩,⟨31,6,[1,3,5]⟩,⟨35,8,[1,2]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 585174955512591304670500992806785902896086531492404312415398747582609129891010459933162575094661161236354373701222463798741893606005870111622714333299209807083934960029460625870188662086115094479754797127958025348350923222723340948847870528256010291808862520061769171282157528228417029140083328102834637020959186877800568989764739673249726729418919503271280674913163792511603506971752637412953392692361435697561571681900959694342121189426130607702034)] 11 102587810978750893207468124670015491)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 8, 112692294026486150771374267195335653132595597501381714197093509007781230958546200565061134513650093202900199651975083053329030479768718276077942196553199675874148032799501046818556186946495378972591077140265287203158033514951475525386734481458174842425885909010)] 2 161823),(Sparse.frame 126 [(562949953421312, 12, 20012892726224390499914448984641192173055307345767447847116398474212491492656680402409225914262716853247341216091089382257256009080255560637263828096262397844763800008390600052858440730583228069769534951348610914785894321390075692966395451074187430740877675350492262514456198341724642085963897047234531432878314962886886357146259381367504507837860009713519239709828853452829714420929212399634)] 7 5831441909478536050711),(Sparse.frame 127 [(281474976710656, 14, 585174955512591304670500992806785902896086531492404312415398747582609129891010459933162575094661161236354373701222463798741893606005870111622714333299209807083934960029460625870188662086115094479754797127958025348350923222723340948847870528256010291808862520061769171282157528228417029140083328102834637020959186877800568989764739673249726729418919503271280674913163792511603506971752637412953392692361435697561571681900959694342121189426130607702034)] 9 24458840126693461706034690063)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 141 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 45 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09939

namespace NOTTKernel.R09939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09939
