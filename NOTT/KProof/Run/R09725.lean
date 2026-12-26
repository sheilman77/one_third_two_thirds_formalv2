import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨30240000000000,302445610341507360,[1,1,1,2,1,3,2,5,3,8,1,4,9,7,24,8,32,8,40],[[5661873558130608000000,0,3,4],[8927545577726160000000,0,4,5],[5887044835044912000000,0,5,6],[3153531618295632000000,15],[30351130348291200000000,1,7],[57012926846400000000,1,0],[57012926846400000000,1,1],[57012926846400000000,1,2],[57012926846400000000,1,3],[57012926846400000000,1,4],[57012926846400000000,1,5],[57012926846400000000,1,6],[1,33,5,0,94605948548868960000000000],[1,34,5,1,94605948548868960000000000],[1,33,7,0,94605948548868960000000000],[1,34,7,1,31535316182956320000000000],[1,33,15,0,94605948548868960000000000],[1,34,15,1,18921189709773792000000000],[1,33,23,0,94605948548868960000000000],[1,34,23,1,31535316182956320000000000],[1,33,31,0,189211897097737920000000000],[1,34,31,1,23651487137217240000000000],[1,33,37,0,94605948548868960000000000],[1,34,37,1,94605948548868960000000000],[1,33,39,0,189211897097737920000000000],[1,34,39,1,47302974274434480000000000],[1,33,47,0,283817845646606880000000000],[1,34,47,1,31535316182956320000000000],[1,33,55,0,283817845646606880000000000],[1,34,55,1,40545406520943840000000000],[1,33,63,0,756847588390951680000000000],[1,34,63,1,31535316182956320000000000],[1,33,95,0,189211897097737920000000000],[1,34,95,1,23651487137217240000000000],[1,33,127,0,946059485488689600000000000],[1,34,127,1,29564358921521550000000000],[1,33,223,0,189211897097737920000000000],[1,34,223,1,23651487137217240000000000],[1,33,255,0,1135271382586427520000000000],[1,34,255,1,28381784564660688000000000]]⟩
def wire : List Int := (([8,7,-2165561924389,19,0,0,0,101687238215,0,0,1,1,0,101498703404,0,1,0,188534811,2,1,0,101498703404,0,1,0,188534811,3,2,1,101310168593,0,2,2,377069622,1,377069622,5,2,1,101310168593,-3128503589579,1,1,377069622,7,3,1,101121633782] ++ [-1042834529860,2,5,565604433,3,565604433,11,3,1,101121633782,0,1,3,565604433,15,4,1,100933098971,-625700717916,2,11,754139244,7,754139244,23,4,1,100933098971,-1042834529860,1,7,1873066823811,31,5,1,100744564160,-782125897395,2,23,942674055,15,942674055,37,3,1,101121633782,-3128503589579,1]) ++ ([5,2952796284898,39,4,1,100933098971,-1564251794790,2,37,754139244,7,2952984819709,47,5,1,100744564160,-1042834529860,2,39,942674055,15,2953173354520,55,5,1,100744564160,-1340787252677,2,39,1873255358622,23,942674055,63,6,1,100556029349,-1042834529860,3,55,1131208866,47,1131208866,31,1131208866,95,6,1,100556029349] ++ [-782125897395,1,31,1947905294529,127,7,1,100367494538,-977657371744,2,95,1319743677,63,1319743677,223,7,1,188534811,-782125897395,1,95,702572461766,255,8,1,0,-938551076874,2,223,1508278488,127,802939956304]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127,223,255],19,255,-2165561924389,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,101687238215,0,808218931012,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127,223,255]⟩] [⟨1,101498703404,0,808030396201,[(0, 188534811)],[1,3,5,7,11,15,23,31,37,39,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,101498703404,0,808030396201,[(0, 188534811)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] [⟨3,101310168593,0,807653326579,[(2, 377069622),(1, 377069622)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,101310168593,-3128503589579,807653326579,[(1, 377069622)],[5,7,15,23,31,37,39,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,101121633782,-1042834529860,807087722146,[(5, 565604433),(3, 565604433)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,101121633782,0,807087722146,[(3, 565604433)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,100933098971,-625700717916,806333582902,[(11, 754139244),(7, 754139244)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,100933098971,-1042834529860,806333582902,[(7, 1873066823811)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,100744564160,-782125897395,805390908847,[(23, 942674055),(15, 942674055)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,101121633782,-3128503589579,807087722146,[(5, 2952796284898)],[37,39,47,55,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,100933098971,-1564251794790,806333582902,[(37, 754139244),(7, 2952984819709)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,100744564160,-1042834529860,805390908847,[(39, 942674055),(15, 2953173354520)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,100744564160,-1340787252677,805390908847,[(39, 1873255358622),(23, 942674055)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,100556029349,-1042834529860,804259699981,[(55, 1131208866),(47, 1131208866),(31, 1131208866)],[63,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,100556029349,-782125897395,704080740254,[(31, 1947905294529)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,100367494538,-977657371744,802939956304,[(95, 1319743677),(63, 1319743677)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,188534811,-782125897395,1508278488,[(95, 702572461766)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,-938551076874,0,[(223, 1508278488),(127, 802939956304)],[255]⟩]))))))).toArray,[3,5,7,11,15,23,31,37,39,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(18, 40, 6847192681869),(17, 8, 3261881707109),(16, 32, -22120833854880),(15, 8, -2358697987019),(14, 24, -19804367665517),(13, 7, 390463429522),(12, 9, -2280039764571),(11, 4, -3102790762416),(10, 1, -2340703624637),(9, 8, -17941940343251),(8, 3, -4002595264716),(7, 5, -13946886470975),(6, 2, -4328861431046),(5, 3, -9621795736149),(4, 1, -5293499909535),(3, 2, -4329992639912),(2, 1, -2165373389578),(1, 1, -2165373389578),(0, 1, -2165561924389)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,57,[]⟩]
def hB001P00000_2 : List Nat := [105]
def batchB001 : List Choice := [⟨5,122,(HAppend.hAppend [] hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,28,[]⟩,⟨11,25,[19]⟩,⟨15,14,[8]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩]
def batchB007 : List Choice := [⟨37,10,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 323499983737436660130214354953793486216128111106124433212735940763012078706461329907455551840816574309520545036658224999853101999564297691038171897991247405906478705035887850343931888966184057422183039124685548627925964211403598320305789579191935728553001839086666491961937549760444627598678845195217995095645034837842546820974992131597255790820169330373915574752401641111427675589060680105928734675432604917735753538183362618871890224540499963756562)] 10 39948022688047616048416205846533)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 6, 117574069911201589081882919676572583420267836106416719157596411909784975327429045273749035467202409756575735585505043490697242885800233008514527346328991845254948820424690872956596423501869074)] 1 63),(Sparse.frame 126 [(562949953421312, 8, 101623124658670065514370618483865748795883968583378167643579495163613463572683322841393157433693869667486060392648979216504443321743447718370318192510001339551965113120729680326880791734421113527597099382513237012455714583538651461934790745248952664395729567762)] 2 129071),(Sparse.frame 127 [(281474976710656, 14, 323499983737436660130214354953793486216128111106124433212735940763012078706461329907455551840816574309520545036658224999853101999564297691038171897991247405906478705035887850343931888966184057422183039124685548627925964211403598320305789579191935728553001839086666491961937549760444627598678845195217995095645034837842546820974992131597255790820169330373915574752401641111427675589060680105928734675432604917735753538183362618871890224540499963756562)] 7 4650561917578756814871)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 122 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB007))
end NOTTKernel.R09725

namespace NOTTKernel.R09725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09725
