import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215494003319306396858770,[],[[31852810375044097955665100000,0,2,3],[32080981268012984264737600000,0,3,4],[51776771367407285213090100000,0,4,5],[280418241477612664619400000,4,3,4],[439040718739924045285700000,4,4,5],[41500832331300000,24,5,1214711769170000,7714446721778647],[1303723582177328097950000000,1,0],[1303723582177328097950000000,1,1],[1303723582177328097950000000,1,2],[1303723582177328097950000000,1,3],[1303723582177328097950000000,1,4],[1303723582177328097950000000,1,5]]⟩
def wire : List Int := (([6,0,-5822663531641,27,0,0,1,421447992120,0,0,1,1,1,424686569163,0,1,0,-3238577043,2,1,1,424686569162,0,1,0,-3238577042,3,2,1,427925146205,0,2,2,-6477154086,1,-6477154084,5,2,1,423613291028,0,1,1,2146556270,7,3,1,426851868070] ++ ([0,2,5,-9715731126,3,3219834405,9,2,1,398847523783,0,1,1,2673930643463,11,3,1,402086100825,0,2,9,-9715731126,3,2699769688843,13,3,1,397774245648,0,2,9,3219834405,5,77517136140,15,4,1,401012822690,0,3,13,-12954308168,11,4293112540,7,103356181520,18,2] ++ [1,406242990112,0,1,2,2677923664228,19,3,1,409481567155,0,2,18,-9715731129,3,2696367243278,23,4,1,408408289020,0,2,19,4293112540,7,2714810822328,27,4,1,383642521775,0,2,19,2725608734223,11,73774316200,31,5,1,382569243640,0,3,27,5366390675,23,129195226900,15,92217895250])) ++ ([33,2,1,42117325523,0,1,1,5027612325233,35,3,1,45355902565,0,2,33,-9715731126,3,5410181568873,37,3,1,41044047388,0,2,33,3219834405,5,5410181568873,39,4,1,44282624430,0,3,37,-12954308168,35,4293112540,7,5792750812513,41,3,1,16278280143,0,2,33,2699769688843] ++ ([9,5410181568873,43,4,1,19516857185,0,3,41,-12954308168,35,2725608734223,11,5792750812513,45,4,1,15205002008,0,3,41,4293112540,37,103356181520,13,5792750812513,47,5,1,18443579050,0,4,45,-16192885210,43,5366390675,39,129195226900,15,6175320056153,51,4,1,26912323515,0,2,35,2714810822328] ++ [19,1530276974560,55,5,1,25839045380,0,3,51,5366390675,39,2733254401378,23,1912846218200,59,5,1,1073278135,0,3,51,2751447779603,43,92217895250,27,1912846218200,63,6,1,0,0,4,59,6439668810,55,155034272280,47,110661474300,31,2295415461840])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63],27,63,-5822663531641,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,421447992120,0,2451104164289,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63]⟩] (HAppend.hAppend [⟨1,424686569163,0,2454342741332,[(0, -3238577043)],[1,3,5,7,9,11,13,15,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63]⟩] [⟨2,424686569162,0,2487732218929,[(0, -3238577042)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,427925146205,0,2494209373015,[(2, -6477154086),(1, -6477154084)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,423613291028,0,2452196185062,[(1, 2146556270)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,426851868070,0,2490989538610,[(5, -9715731126),(3, 3219834405)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,398847523783,0,1983344472084,[(1, 2673930643463)],[9,11,13,15,27,31,41,43,45,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,402086100825,0,1993060203210,[(9, -9715731126),(3, 2699769688843)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,397774245648,0,2374679048922,[(9, 3219834405),(5, 77517136140)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,401012822690,0,2387633357090,[(13, -12954308168),(11, 4293112540),(7, 103356181520)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,406242990112,0,1680961906386,[(2, 2677923664228)],[18,19,23,27,31,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,409481567155,0,1690677637515,[(18, -9715731129),(3, 2696367243278)],[19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,408408289020,0,2067880490480,[(19, 4293112540),(7, 2714810822328)],[23,31,55,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,383642521775,0,1919285887010,[(19, 2725608734223),(11, 73774316200)],[27,31,59,63]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,382569243640,0,2295415461840,[(27, 5366390675),(23, 129195226900),(15, 92217895250)],[31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,42117325523,0,201044605015,[(1, 5027612325233)],[33,35,37,39,41,43,45,47,51,55,59,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,45355902565,0,244149813740,[(33, -9715731126),(3, 5410181568873)],[35,39,43,47,51,55,59,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,41044047388,0,197824770610,[(33, 3219834405),(5, 5410181568873)],[37,39,45,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,44282624430,0,239856701200,[(37, -12954308168),(35, 4293112540),(7, 5792750812513)],[39,47,55,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,16278280143,0,85703255892,[(33, 2699769688843),(9, 5410181568873)],[41,43,45,47,59,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,19516857185,0,98657564060,[(41, -12954308168),(35, 2725608734223),(11, 5792750812513)],[43,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,15205002008,0,94468589090,[(41, 4293112540),(37, 103356181520),(13, 5792750812513)],[45,47,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,18443579050,0,110661474300,[(45, -16192885210),(43, 5366390675),(39, 129195226900),(15, 6175320056153)],[47,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,26912323515,0,160400662955,[(35, 2714810822328),(19, 1530276974560)],[51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,25839045380,0,155034272280,[(51, 5366390675),(39, 2733254401378),(23, 1912846218200)],[55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,1073278135,0,6439668810,[(51, 2751447779603),(43, 92217895250),(27, 1912846218200)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(59, 6439668810),(55, 155034272280),(47, 110661474300),(31, 2295415461840)],[63]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59]⟩
def initial : Sparse.Cells := [(26, 90, 77411847529717),(25, 20, 38527728801405),(24, 20, 13276646771378),(23, 6, 1653144273731),(22, 30, 36344046025317),(21, 6, 5856856242513),(20, 8, 18609552786350),(19, 2, 4159690009044),(18, 8, -2987611816399),(17, 2, -1208643932587),(16, 3, -1652400902368),(15, 1, -798289783451),(14, 20, -63194206355983),(13, 6, -10458475407494),(12, 6, -18764196550228),(11, 3, -9429718214565),(10, 1, -3147978444455),(9, 8, -35516647265711),(8, 2, -8894990047090),(7, 3, -9426906344198),(6, 1, -3151971465221),(5, 3, -17491790140267),(4, 1, -5823755552414),(3, 2, -11664758525537),(2, 1, -5825902108683),(1, 1, -5825902108684),(0, 1, -5822663531641)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [64,81]
def hB000P00000_2 : List Nat := [97,106,111,115]
def batchB000 : List Choice := [⟨0,124,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨1,69,[15,32,48,53,57]⟩]
def batchB002 : List Choice := [⟨2,39,[21,30,35]⟩,⟨3,23,[13,18,21]⟩]
def batchB004 : List Choice := [⟨5,56,[1,22,23,25,31,33,39,40,42,44,45,47,49,51,52]⟩,⟨7,14,[9,12,13]⟩,⟨9,7,[6]⟩,⟨11,5,[4]⟩]
def batchB008 : List Choice := [⟨13,10,[8,9]⟩,⟨15,4,[2,3]⟩,⟨18,35,[1,14,15,16,21,26,27,31]⟩,⟨19,11,[1,9]⟩,⟨23,5,[1,4]⟩,⟨27,2,[]⟩,⟨31,2,[1]⟩]
def batchB015 : List Choice := [⟨33,45,[1,2,15,22,26,28,29,34,41,43,44]⟩,⟨35,6,[]⟩,⟨37,8,[1]⟩,⟨39,1,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB008 batchB015)))⟩
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 27, 13289495550381600546254818585804011108411377489376582746251155358208867477193876963518774383704849237403049398549592079327027782805549087531098085539417303410667592144374009926629121200780449004450715549560114889687698619785874065854931089370405785982766996780990650333383084320763931414880963516218844065901305407381832448757084687871710790174905359442290160077064076836305316291453537759448853836196877821302694845143710970516303616360805832311314009937104968535358922692880824937605684856383397605033082609290325831162446997038211631629575664179267474858491759396676351645309095749423671715015500716714868769317847338779106555163882806956194766835104338738168384694131626968899883997804238543632604690053941676371332382592683162046880927634914099968884064933252720281089684554110167599085769041794411334746860072499894808545462237443123937512170637741937006208247454828565644518240084358627993370523844760515862554)] 18 7261252759590438827413053357806708750589277205550287816704)]
theorem rootB000 : Sparse.beginGate view 0 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 27, 13289495550381600546254818585804011108411377489376582746251155358208867477193876963518774383704849237403049398549592079327027782805549087531098085539417303410667592144374009926629121200780449004450715549560114889687698619785874065854931089370405785982766996780990650333383084320763931414880963516218844065901305407381832448757084687871710790174905359442290160077064076836305316291453537759448853836196877821302694845143710970516303616360805832311314009937104968535358922692880824937605684856383397605033082609290325831162446997038211631629575664179267474858491759396676351645309095749423671715015500716714868769317847338779106555163882806956194766835104338738168384694131626968899883997804238543632604690053941676371332382592683162046880927634914099968884064933252720281089684554110167599085769041794411334746860072499894808545462237443123937512170637741937006208247454828565644518240084358627993370523844760515862554)] 8 5593865649383870688172050)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 124 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 28 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 0 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB008 passB015)))
end NOTTKernel.R00180

namespace NOTTKernel.R00180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00180
