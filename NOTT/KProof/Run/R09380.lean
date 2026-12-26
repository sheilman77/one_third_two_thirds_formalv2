import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002126755701,[],[[481496764929600000,0,3,4],[34054360668700000,0,5,6],[448284670305900000,0,6,7],[3616420409580000000,32,8,100,997,9970,5],[2363061890000000,1,0],[2363061890000000,1,1],[2363061890000000,1,2],[2363061890000000,1,3],[2363061890000000,1,4],[2363061890000000,1,5],[2363061890000000,1,6],[2363061890000000,1,7],[2363061890000000,1,8]]⟩
def wire : List Int := (([9,7,-6835417375545,23,0,0,0,363768796659,0,0,1,1,0,363532490470,0,1,0,236306189,2,1,0,363532490470,0,1,0,236306189,3,2,1,363296184281,0,2,2,472612378,1,472612378,5,2,1,363296184281,0,1,1,472612378,7,3,1,363059878092] ++ [0,2,5,708918567,3,708918567,11,3,1,363059878092,0,1,3,708918567,15,4,1,362823571903,0,2,11,945224756,7,945224756,21,3,1,363059878092,0,1,5,4815676567863,23,4,1,362823571903,0,2,21,945224756,7,4815912874052,31,5,1,362587265714,0,2]) ++ ([23,1181530945,15,1181530945,47,5,1,362587265714,0,1,15,1181530945,63,6,1,362350959525,0,2,47,1417837134,31,1417837134,85,4,1,362823571903,0,1,21,341488831443,87,5,1,362587265714,0,2,85,1181530945,23,341725137632,95,6,1,362350959525,0,2,87,1417837134] ++ ([31,341961443821,127,7,1,362114653336,0,2,95,1654143323,63,1654143323,175,6,1,362350959525,0,1,47,4484264540193,191,7,1,362114653336,0,2,175,1654143323,63,4484500846382,255,8,1,361878347147,0,2,191,1890449512,127,1890449512,431,7,1,472612378,0,1,175,2533148430029] ++ [447,8,1,236306189,0,2,431,1890449512,191,2895026777176,511,9,1,0,0,2,447,2126755701,255,3256905124323])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511],23,511,-6835417375545,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,363768796659,0,3265412147127,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511]⟩] [⟨1,363532490470,0,3265175840938,[(0, 236306189)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,363532490470,0,3265175840938,[(0, 236306189)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend [⟨3,363296184281,0,3264703228560,[(2, 472612378),(1, 472612378)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,363296184281,0,3264703228560,[(1, 472612378)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,363059878092,0,3263994309993,[(5, 708918567),(3, 708918567)],[7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,363059878092,0,3263994309993,[(3, 708918567)],[11,15,31,47,63,95,127,175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,362823571903,0,3263049085237,[(11, 945224756),(7, 945224756)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,363059878092,0,3263994309993,[(5, 4815676567863)],[21,23,31,63,85,87,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,362823571903,0,3263049085237,[(21, 945224756),(7, 4815912874052)],[23,31,63,87,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,362587265714,0,3261867554292,[(23, 1181530945),(15, 1181530945)],[31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,362587265714,0,3261867554292,[(15, 1181530945)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,362350959525,0,3260449717158,[(47, 1417837134),(31, 1417837134)],[63,127,191,255,447,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨13,362823571903,0,3263049085237,[(21, 341488831443)],[85,87,95,127,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,362587265714,0,3261867554292,[(85, 1181530945),(23, 341725137632)],[87,95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,362350959525,0,3260449717158,[(87, 1417837134),(31, 341961443821)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,362114653336,0,3258795573835,[(95, 1654143323),(63, 1654143323)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,362350959525,0,2537165635242,[(47, 4484264540193)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,362114653336,0,2897153532877,[(175, 1654143323),(63, 4484500846382)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,361878347147,0,3256905124323,[(191, 1890449512),(127, 1890449512)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) (HAppend.hAppend [⟨20,472612378,0,4017205213,[(175, 2533148430029)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,236306189,0,2126755701,[(431, 1890449512),(191, 2895026777176)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 2126755701),(255, 3256905124323)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(22, 71, 34686348954911),(21, 24, 30629404663962),(20, 5, 927700937560),(19, 47, -149068638689056),(18, 19, -25313257287502),(17, 5, -11738041212585),(16, 28, -123844232528618),(15, 14, -47524049900782),(14, 5, -8381807633635),(13, 1, -1677543057672),(12, 14, -76366498640880),(11, 5, -34159363913550),(10, 9, -42226984447206),(9, 4, -8072346657436),(8, 1, -2019031889115),(7, 5, -34165271568275),(6, 2, -13667999076822),(5, 3, -20501998615233),(4, 1, -6834708456978),(3, 2, -13669416913956),(2, 1, -6835181069356),(1, 1, -6835181069356),(0, 1, -6835417375545)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,135,[]⟩]
def batchB001 : List Choice := [⟨5,65,[]⟩]
def batchB002 : List Choice := [⟨7,50,[]⟩]
def batchB003 : List Choice := [⟨11,77,[71]⟩]
def batchB004 : List Choice := [⟨15,41,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,10,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨85,4,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩]
def batchB013 : List Choice := [⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB013)))⟩
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 2183488712415111101493948233682010781053833207779640202433236871187466626719537762839308812253960285207139662090078952812408741349187135677897238640942187669513095562140355341715625530670193313607579325643397742718391403135850253766707896871334786133640143468402650010777084970238800465821710405976168606652869094611166583620119234003116719593491326537330406789508908729332850742349896465500997001818274918582416201608292785724319867397202804427457229982489950534729772375501556153139433376089200156410484220937180354597626951577915556219601605102570430351355840261947803156502)] 11 164915665596711232494083849819535363)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 13, 706890243558759487292379810556754517322322565152341100927165892178053553542768608075536814966922995387467557570911931557966198655619202406685558748504569498083029931179622611018830780060383066456149211779903464256873377736131120856999844089217691160034038560196068733148454884576485206905087361245990431869585365131276947165945523832579046288549414724945397233095254149858532106804066585634021985567492277478985639168097747031521005758905514786838)] 1 127),(Sparse.frame 127 [(2251799813685248, 17, 2183488712415111101493948233682010781053833207779640202433236871187466626719537762839308812253960285207139662090078952812408741349187135677897238640942187669513095562140355341715625530670193313607579325643397742718391403135850253766707896871334786133640143468402650010777084970238800465821710405976168606652869094611166583620119234003116719593491326537330406789508908729332850742349896465500997001818274918582416201608292785724319867397202804427457229982489950534729772375501556153139433376089200156410484220937180354597626951577915556219601605102570430351355840261947803156502)] 8 19198710284744300005734415)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 135 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 39 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB013)))
end NOTTKernel.R09380

namespace NOTTKernel.R09380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09380
