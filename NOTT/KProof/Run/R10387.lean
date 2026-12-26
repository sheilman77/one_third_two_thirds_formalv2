import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨136080000000000,1360921902980391360,[1,1,1,2,1,3,3,3,6,3,9,6,15,3,12,27,6,21,48],[[63787651609680936000000,0,3,4],[5530721237838720000000,0,7,8],[254704267530972000000,2,1,2],[6910706264037912000000,31],[202793112053859600000000,32,8,200,1849,9245,3],[135447755990400000000,1,0],[135447755990400000000,1,1],[135447755990400000000,1,2],[135447755990400000000,1,3],[135447755990400000000,1,4],[135447755990400000000,1,5],[135447755990400000000,1,6],[135447755990400000000,1,7],[135447755990400000000,1,8],[1,34,3,1,310981781881706040000000000],[1,34,5,1,621963563763412080000000000]]⟩
def wire : List Int := (([9,7,-4336243648195,19,0,0,0,298945659841,0,0,1,1,0,298846124453,0,1,0,99535388,2,1,0,261411634810,0,1,0,37534025031,3,2,1,261312099422,-2285286462976,2,2,199070776,1,75068050062,5,2,1,336181078708,-4570572925951,1,1,-74669908510,7,3,1,298647053677] ++ [0,2,5,112602075093,3,-112004862765,15,4,1,298547518289,0,1,7,398141552,23,4,1,298547518289,0,1,7,4687909282769,31,5,1,298447982901,0,2,23,497676940,15,497676940,47,5,1,298447982901,0,1,15,497676940,63,6,1,298348447513,0,2,47,597212328]) ++ ([31,597212328,95,6,1,298348447513,0,1,31,597212328,127,7,1,298248912125,0,2,95,696747716,63,696747716,175,6,1,298348447513,0,1,47,597212328,191,7,1,298248912125,0,2,175,696747716,63,696747716,255,8,1,298149376737,0,2,191,796283104,127,796283104] ++ [351,7,1,199070776,0,1,95,2493477238999,383,8,1,99535388,0,2,351,796283104,127,2791626615736,511,9,1,0,0,2,383,895818492,255,2683344390633]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,351,383,511],19,511,-4336243648195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,298945659841,0,2422390604457,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩] [⟨1,298846124453,0,2459725558712,[(0, 99535388)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,261411634810,0,2384856579426,[(0, 37534025031)],[2,3,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩] [⟨3,261312099422,-2285286462976,2384657508650,[(2, 199070776),(1, 75068050062)],[3,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,336181078708,-4570572925951,2609264446508,[(1, -74669908510)],[5,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,298647053677,0,2496662371415,[(5, 112602075093),(3, -112004862765)],[7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,298547518289,0,2496264229863,[(7, 398141552)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,298547518289,0,2496264229863,[(7, 4687909282769)],[23,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,298447982901,0,2495766552923,[(23, 497676940),(15, 497676940)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,298447982901,0,2685434633781,[(15, 497676940)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,298348447513,0,2684837421453,[(47, 597212328),(31, 597212328)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,298348447513,0,2495169340595,[(31, 597212328)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,298248912125,0,2684140673737,[(95, 696747716),(63, 696747716)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,298348447513,0,2684837421453,[(47, 597212328)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,298248912125,0,2684140673737,[(175, 696747716),(63, 696747716)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,298149376737,0,2683344390633,[(191, 796283104),(127, 796283104)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,199070776,0,1692101596,[(95, 2493477238999)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,99535388,0,895818492,[(351, 796283104),(127, 2791626615736)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 895818492),(255, 2683344390633)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,175,191,255,351,383]⟩
def initial : Sparse.Cells := [(18, 48, 4497847583035),(17, 21, 7496787494362),(16, 6, 2868738468791),(15, 27, -75468050646750),(14, 12, -38238422381465),(13, 3, -13077329194427),(12, 15, -37251127909093),(11, 6, -12092124965203),(10, 9, -25169454159630),(9, 3, -13079120831411),(8, 6, -12095708239171),(7, 3, 981919561420),(6, 3, -13080613862231),(5, 3, -13081808286887),(4, 1, -8981386947268),(3, 2, -13130159541085),(2, 1, -4298709623164),(1, 1, -4336144112807),(0, 1, -4336243648195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,100,[]⟩]
def batchB001 : List Choice := [⟨5,102,[]⟩]
def batchB002 : List Choice := [⟨7,18,[]⟩,⟨15,19,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,10,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,3,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 36736957620969767709398011856511132481572827147118843363285602671190468336706605089528168351338905636632009955322726507118542165431548885388218640858019063834334350301004087421474153643773158813968205299370707280977892913960832859605124614208038527398048682774337344761915004920395696565161614656114518782964642712494322872551197747655998611980084312839988453521111338898599668214455259005174958324150376242017608206029183550634842374315412826801855751060859546469121292663106684041510208780912492562)] 12 678154320984048610061968715943820408835)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 36736957620969767709398011856511132481572827147118843363285602671190468336706605089528168351338905636632009955322726507118542165431548885388218640858019063834334350301004087421474153643773158813968205299370707280977892913960832859605124614208038527398048682774337344761915004920395696565161614656114518782964642712494322872551197747655998611980084312839988453521111338898599668214455259005174958324150376242017608206029183550634842374315412826801855751060859546469121292663106684041510208780912492562)] 4 2191234791551)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 100 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 25191169645485099853791711017192950368889846329181551477749124778992713560741182074839290145408534113737444257001627992504831333795349672158293370454721717868083513172803099104315533080099784746046768158859076177208328131327412568838431672242588307398591632351941756706149727134086781762169036948188222906492844705731081296708197210626475331579555887272530713460516444619261264845087794902142848651800422383735314888890279701628378404420777989899725363065921109367387152419319847045313859239118503954)] 12 678154320984048610061968715943820408837)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 25191169645485099853791711017192950368889846329181551477749124778992713560741182074839290145408534113737444257001627992504831333795349672158293370454721717868083513172803099104315533080099784746046768158859076177208328131327412568838431672242588307398591632351941756706149727134086781762169036948188222906492844705731081296708197210626475331579555887272530713460516444619261264845087794902142848651800422383735314888890279701628378404420777989899725363065921109367387152419319847045313859239118503954)] 6 9190704851141720127)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 102 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10387

namespace NOTTKernel.R10387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10387
