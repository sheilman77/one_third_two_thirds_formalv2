import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002498136008,[],[[334707215434600000,0,3,4],[606517949659400000,0,4,5],[20638124413400000,0,5,6],[3816793719270000000,1,7],[3122670010000000,1,0],[3122670010000000,1,1],[3122670010000000,1,2],[3122670010000000,1,3],[3122670010000000,1,4],[3122670010000000,1,5],[3122670010000000,1,6]]⟩
def wire : List Int := (([8,7,-6793972986203,24,0,0,0,383865240934,0,0,1,1,0,383552973933,0,1,0,312267001,2,1,0,383552973933,0,1,0,312267001,3,2,1,383240706932,0,2,2,624534002,1,624534002,5,2,1,383240706932,0,1,1,624534002,7,3,1,382928439931] ++ [0,2,5,936801003,3,936801003,11,3,1,382928439931,0,1,3,936801003,15,4,1,382616172930,0,2,11,1249068004,7,1249068004,21,3,1,382928439931,0,1,5,3348008955349,23,4,1,382616172930,0,2,21,1249068004,7,3348321222350,31,5,1,382303905929,0,2]) ++ ([23,1561335005,15,1561335005,37,3,1,382928439931,0,1,5,6066116297597,39,4,1,382616172930,0,2,37,1249068004,7,6066428564598,47,5,1,382303905929,0,2,39,1561335005,15,6066740831599,53,4,1,382616172930,0,2,37,3348321222350,21,1249068004,55,5,1,382303905929,0,3] ++ ([53,1561335005,39,3348633489351,23,1561335005,63,6,1,381991638928,0,3,55,1873602006,47,1873602006,31,1873602006,75,4,1,382616172930,0,1,11,207630312138,79,5,1,382303905929,0,2,75,1561335005,15,207942579139,95,6,1,381991638928,0,2,79,1873602006,31,208254846140,111,6] ++ [1,381991638928,0,2,79,6067053098600,47,1873602006,127,7,1,381679371927,0,3,111,2185869007,95,2185869007,63,2185869007,191,7,1,312267001,0,1,63,2671755603489,255,8,1,0,0,2,191,2498136008,127,3053434975416])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191,255],24,255,-6793972986203,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,383865240934,0,2680811346518,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191,255]⟩] [⟨1,383552973933,0,2680499079517,[(0, 312267001)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,383552973933,0,2680499079517,[(0, 312267001)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,383240706932,0,2679874545515,[(2, 624534002),(1, 624534002)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,383240706932,0,2679874545515,[(1, 624534002)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,382928439931,0,2678937744512,[(5, 936801003),(3, 936801003)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,382928439931,0,2678937744512,[(3, 936801003)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,382616172930,0,2677688676508,[(11, 1249068004),(7, 1249068004)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,382928439931,0,2678937744512,[(5, 3348008955349)],[21,23,31,53,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,382616172930,0,2677688676508,[(21, 1249068004),(7, 3348321222350)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,382303905929,0,2676127341503,[(23, 1561335005),(15, 1561335005)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,382928439931,0,2678937744512,[(5, 6066116297597)],[37,39,47,53,55,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,382616172930,0,2677688676508,[(37, 1249068004),(7, 6066428564598)],[39,47,55,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,382303905929,0,2676127341503,[(39, 1561335005),(15, 6066740831599)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,382616172930,0,2677688676508,[(37, 3348321222350),(21, 1249068004)],[53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,382303905929,0,2676127341503,[(53, 1561335005),(39, 3348633489351),(23, 1561335005)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,381991638928,0,2674253739497,[(55, 1873602006),(47, 1873602006),(31, 1873602006)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,382616172930,0,3059055781434,[(11, 207630312138)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,382303905929,0,3057494446429,[(75, 1561335005),(15, 207942579139)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,381991638928,0,3055620844423,[(79, 1873602006),(31, 208254846140)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,381991638928,0,3055620844423,[(79, 6067053098600),(47, 1873602006)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,381679371927,0,3053434975416,[(111, 2185869007),(95, 2185869007),(63, 2185869007)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,312267001,0,2498136008,[(63, 2671755603489)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 2498136008),(127, 3053434975416)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(23, 88, 39644777407570),(22, 28, 16533049393756),(21, 60, -160164318319370),(20, 16, -10111105412470),(19, 16, -91908257543384),(18, 7, -46080354159378),(17, 2, -13168938144118),(16, 28, -58276107503936),(15, 10, -4096270785450),(14, 2, -822376827100),(13, 9, -6516985361346),(12, 4, -2902683278396),(11, 1, -726919887603),(10, 9, -47715312213308),(9, 4, -13775112647388),(8, 1, -3445027229851),(7, 5, -33954251580965),(6, 2, -13584198768394),(5, 3, -20376298152591),(4, 1, -6793036185200),(3, 2, -13586072370400),(2, 1, -6793660719202),(1, 1, -6793660719202),(0, 1, -6793972986203)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [95]
def batchB000 : List Choice := [⟨3,107,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨5,56,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨11,44,[30,31,43]⟩,⟨15,16,[6]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,9,[8]⟩]
def batchB015 : List Choice := [⟨79,5,[4]⟩,⟨95,3,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB015))⟩
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 2162698880232952998790237548962045566733190701978161625665116446242027471374756691870361795856132679675611568603297778960288830028659739156831880811835576753129499866165747613139036425139081379664591928436743569873871094901844995130248795535455247837771570005937334676150646060772889044924680774281924350614773906297322442594745207280461872908097756032904996231858264561383803447136383472753035666310378051738193481619388404891566438785259526399779473533089774053137913169792332024691444227525706081374106348878168160580597834139761404426447736061414755971865078600382856519703)] 9 29413019610636995561581983747)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 6, 340505053504191081219542416048553283496864357246447137602125665510290748147341834246966369526233192207488159835540880584222783196059777865110433213546292299896367701957795007950262943452618839810863265411095)] 1 95),(Sparse.frame 127 [(2251799813685248, 17, 2162698880232952998790237548962045566733190701978161625665116446242027471374756691870361795856132679675611568603297778960288830028659739156831880811835576753129499866165747613139036425139081379664591928436743569873871094901844995130248795535455247837771570005937334676150646060772889044924680774281924350614773906297322442594745207280461872908097756032904996231858264561383803447136383472753035666310378051738193481619388404891566438785259526399779473533089774053137913169792332024691444227525706081374106348878168160580597834139761404426447736061414755971865078600382856519703)] 3 398620747)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 107 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB015))
end NOTTKernel.R08169

namespace NOTTKernel.R08169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08169
