import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000746402783,[],[[186924711769600000,0,1,2],[359480581595500000,0,2,3],[428626401632000000,0,3,4],[2497896789980000000,1,6],[1066289690000000,1,0],[1066289690000000,1,1],[1066289690000000,1,2],[1066289690000000,1,3],[1066289690000000,1,4],[1066289690000000,1,5]]⟩
def wire : List Int := (([7,2,-5345031793366,21,0,0,0,250429452812,0,0,1,1,0,250322823843,0,1,0,106628969,2,1,1,250322823843,0,1,0,106628969,3,2,1,250216194874,0,2,2,213257938,1,213257938,5,2,1,250216194874,0,1,1,1869460375634,7,3,1,250109565905] ++ [0,2,5,319886907,3,319886907,9,2,1,250216194874,0,1,1,3595019073893,11,3,1,250109565905,0,2,9,319886907,3,3595125702862,13,3,1,250109565905,0,2,9,1869567004603,5,319886907,15,4,1,250002936936,0,3,13,426515876,11,426515876,7,426515876,18,2]) ++ ([1,250216194874,0,1,2,4286477274258,19,3,1,250109565905,0,2,18,319886907,3,4286583903227,23,4,1,250002936936,0,2,19,426515876,7,4286690532196,27,4,1,250002936936,0,2,19,3595232331831,11,426515876,31,5,1,249896307967,0,3,27,533144845,23,533144845,15,533144845] ++ ([39,4,1,250002936936,0,1,7,426515876,47,5,1,249896307967,0,2,39,533144845,15,533144845,55,5,1,249896307967,0,2,39,4286797161165,23,533144845,63,6,1,249789678998,0,3,55,639773814,47,639773814,31,639773814,95,6,1,106628969,0,1,31,1498738073988] ++ [127,7,1,0,0,2,95,746402783,63,1748527752986])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,95,127],21,127,-5345031793366,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,250429452812,0,1501083911306,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,95,127]⟩] [⟨1,250322823843,0,1500977282337,[(0, 106628969)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,250322823843,0,1500977282337,[(0, 106628969)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,95,127]⟩] [⟨3,250216194874,0,1500764024399,[(2, 213257938),(1, 213257938)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,250216194874,0,1500764024399,[(1, 1869460375634)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,250109565905,0,1500444137492,[(5, 319886907),(3, 319886907)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,250216194874,0,1500764024399,[(1, 3595019073893)],[9,11,13,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,250109565905,0,1500444137492,[(9, 319886907),(3, 3595125702862)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,250109565905,0,1500444137492,[(9, 1869567004603),(5, 319886907)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,250002936936,0,1500017621616,[(13, 426515876),(11, 426515876),(7, 426515876)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,250216194874,0,1500764024399,[(2, 4286477274258)],[18,19,23,27,31,55,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,250109565905,0,1500444137492,[(18, 319886907),(3, 4286583903227)],[19,23,27,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,250002936936,0,1500017621616,[(19, 426515876),(7, 4286690532196)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,250002936936,0,1500017621616,[(19, 3595232331831),(11, 426515876)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,249896307967,0,1499484476771,[(27, 533144845),(23, 533144845),(15, 533144845)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,250002936936,0,1749700671645,[(7, 426515876)],[39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,249896307967,0,1749167526800,[(39, 533144845),(15, 533144845)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,249896307967,0,1749167526800,[(39, 4286797161165),(23, 533144845)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,249789678998,0,1748527752986,[(55, 639773814),(47, 639773814),(31, 639773814)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,106628969,0,746402783,[(31, 1498738073988)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 746402783),(63, 1748527752986)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(20, 60, 7524376748864),(19, 20, 5107537080354),(18, 40, -67539198506590),(17, 9, -5776020847207),(16, 11, -36921544212537),(15, 3, -14162649393332),(14, 20, -24867224399406),(13, 6, 2363833922634),(12, 6, -4476961806440),(11, 3, -3174384009696),(10, 1, -1058447890139),(9, 8, -22764759412500),(8, 2, -3355483987757),(7, 3, -5248758610791),(6, 1, -1749906090504),(5, 3, -14163928940960),(4, 1, -3475464788763),(3, 2, -10689423812918),(2, 1, -5344925164397),(1, 1, -5344925164397),(0, 1, -5345031793366)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,71,[]⟩]
def batchB001 : List Choice := [⟨3,44,[]⟩]
def hB002P00000_1 : List Nat := (steps [(32,63,0,4239137577590011819269353814537606578250075129425060625839957828024188593881689599654946182203)])
def hB002P00000_2 : List Nat := (steps [(128,72,0,412395667136521810395362544955337610456320844447007281649950812909510585799412484061139165907014697948947429089171356353985001759486321670857080979682)])
def batchB002 : List Choice := [⟨5,184,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,22,[10,11]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,6,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 64026200630432516100176223182325316524688434907845294729420767773080312580710817337188272454747431308313023926293547903052596664076548579710745951682442872966343336111935654700959250741589055642068225984334600569801406149803224042321707328887273760575961101293599858825817865435526609019768356042160105908207290751344054907303592027011528864629724781331935420503326481050334633783032676405268)] 6 1694039684050597893)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 6, 45177698258874680865306639361422824617430183369633548923798120690439657651448811665850386424863538068719619927366252360198564711882900769131857847101755552666145497122774276780643991828736073138156044308)] 2 194607),(Sparse.frame 126 [(1125899906842624, 7, 7525806388695708101975752177127771294719314149461210448166336979123516376181012401900592081660288330528333968465430852390049992109743139305853878687948294832669901601681019464259571824849067141619401687107195472401206632122059124756)] 2 96287),(Sparse.frame 127 [(562949953421312, 12, 64026200630432516100176223182325316524688434907845294729420767773080312580710817337188272454747431308313023926293547903052596664076548579710745951682442872966343336111935654700959250741589055642068225984334600569801406149803224042321707328887273760575961101293599858825817865435526609019768356042160105908207290751344054907303592027011528864629724781331935420503326481050334633783032676405268)] 3 197212175)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  Sparse.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 184 :=
  Sparse.segment view sB002P00000_1 96 hB002P00000_2 [] 88 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02144

namespace NOTTKernel.R02144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02144
