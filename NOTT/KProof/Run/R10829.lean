import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,47],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007032347693,[],[[493670886076000000,0,1,2],[25316455696200000,8,1,2],[1265822784810000000000,5,2,5],[12668274059090000000,1,6],[10046210990000000,1,0],[10046210990000000,1,1],[10046210990000000,1,2],[10046210990000000,1,3],[10046210990000000,1,4],[10046210990000000,1,5]]⟩
def wire : List Int := (([7,3,-9323047824021,16,0,0,0,2538677917313,0,0,1,1,1,2537673296214,0,1,0,1004621099,3,2,1,5023105495,0,1,1,5065300381438,4,1,1,2537673296214,0,1,0,4937713481859,5,2,1,2536668675115,0,2,4,2009242198,1,4938718102958,7,3,1,4018484396] ++ [0,2,5,7597950572157,3,3013863297,11,3,1,4018484396,0,1,3,3013863297,15,4,1,3013863297,0,2,11,4018484396,7,4018484396,19,3,1,4018484396,0,1,3,3013863297,23,4,1,3013863297,0,2,19,4018484396,7,4018484396,27,4,1,3013863297,0,2]) ++ ([19,4018484396,11,4018484396,31,5,1,2009242198,0,3,27,5023105495,23,5023105495,15,5023105495,47,5,1,1267832027008,0,1,15,-6324090818555,63,6,1,1266827405909,0,2,47,6027726594,31,-7588908982266,111,6,1,1004621099,0,1,47,7600964435454,127,7,1,0,0,2] ++ [111,7032347693,63,8867791841363]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,111,127],16,127,-9323047824021,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2538677917313,0,6357243314822,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,111,127]⟩] (HAppend.hAppend [⟨1,2537673296214,0,6356238693723,[(0, 1004621099)],[1,3,5,7,11,15,19,23,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,5023105495,0,1290938312285,[(1, 5065300381438)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩] [⟨3,2537673296214,0,8887884263343,[(0, 4937713481859)],[4,5,7,15,23,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨4,2536668675115,0,8885875021145,[(4, 2009242198),(1, 4938718102958)],[5,7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4018484396,0,1287924448988,[(5, 7597950572157),(3, 3013863297)],[7,15,23,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4018484396,0,1287924448988,[(3, 3013863297)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3013863297,0,1283905964592,[(11, 4018484396),(7, 4018484396)],[15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,4018484396,0,1287924448988,[(3, 3013863297)],[19,23,27,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,3013863297,0,1283905964592,[(19, 4018484396),(7, 4018484396)],[23,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3013863297,0,1283905964592,[(19, 4018484396),(11, 4018484396)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,2009242198,0,1278882859097,[(27, 5023105495),(23, 5023105495),(15, 5023105495)],[31,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1267832027008,0,7607996783147,[(15, -6324090818555)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1266827405909,0,8867791841363,[(47, 6027726594),(31, -7588908982266)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,1004621099,0,7032347693,[(47, 7600964435454)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 7032347693),(63, 8867791841363)],[127]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,111]⟩
def initial : Sparse.Cells := [(15, 18, 11425645416698),(14, 4, 3045361433192),(13, 14, -115796931186348),(12, 4, -27358496308624),(11, 10, -12573455961440),(10, 2, -8499420947582),(9, 4, -2062133034404),(8, 1, -4253728958187),(7, 4, -2062133034404),(6, 1, -4253728958187),(5, 3, 2175521986199),(4, 2, -8766650199928),(3, 1, -4385334342162),(2, 1, -4256742821484),(1, 1, -9322043202922),(0, 1, -9323047824021)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,136,[]⟩]
def batchB001 : List Choice := [⟨3,118,[]⟩]
def batchB002 : List Choice := [⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,18,[]⟩,⟨15,0,[]⟩,⟨19,18,[]⟩,⟨23,0,[]⟩,⟨27,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 14, 1022028193435385860903428308087527587745559140537655364614046753844025853606121140416523974621343905280848177505082458625757897010742170587561830302661337420219734200371190260696303378562310431144372504045565076479962602672856839452027683314019511426363739046564920861047493145513096591188114119834121314182808270405953663777166773492692781733718059491108550045811659120698494931316283884063098322019283678666582413758151261649319519545940577786706057166245715987537840283663)] 5 475152278099969)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 6, 943493552716859223026899133306004470864996229209484839579862279453849776167916320493586215876252499261459376976391947729442782208944385410577631486348309649895891451919)] 1 31),(Sparse.frame 125 [(2251799813685248, 6, 8952195522261422904968435753244541277613407995625471951848405264167985730458525162852652345605113043278597408841033607769241956616006957689409767204534177209877374175874392243843956366661011152936975)] 3 130078743),(Sparse.frame 126 [(4503599627370496, 12, 117724412660819755464544404431286504632444378008047151437310739749331218996496951067514235355529254023017870092132202678724139858056217614666755950153559012071590636060361115667285614380056519672557467376364982030161611881431323696229646591737526790895489055875125771794314304299521220862489861407065423836389140874364513078742304328127640501698868318376683131596986731202885214337455498666011901498331799781391)] 1 27),(Sparse.frame 127 [(2251799813685248, 14, 1022028193435385860903428308087527587745559140537655364614046753844025853606121140416523974621343905280848177505082458625757897010742170587561830302661337420219734200371190260696303378562310431144372504045565076479962602672856839452027683314019511426363739046564920861047493145513096591188114119834121314182808270405953663777166773492692781733718059491108550045811659120698494931316283884063098322019283678666582413758151261649319519545940577786706057166245715987537840283663)] 3 113285131)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 136 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 40 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 12, 708025768235617349754803247323178548547207767622436999875271177117698010318838389192865551042640999778087986249156886364464670707849998439971782373434161488016827850444498304436266570228874037344997535855284633670332349260277753733050389562778225604135554576896491830252089186519910604596502407543166846938106994262078226335413824782420143957275381691117818178509824822747451557553495958775482695695)] 8 4686580628363360549746691)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 4, 3800072329711356628202152664509079732851312594999097679560314138280879116004642238287467526520014343699599487224210554458898447)] 2 63515),(Sparse.frame 126 [(2251799813685248, 8, 965402855336290918579094679420935137202030193739500038361210716757854982777797423162895380673852291133163851250357889587864300053937928888662731332769846265017361709135101246809512549336062619295780590392921204700252568783019581020443395992585940842523859048003788815)] 1 31),(Sparse.frame 127 [(1125899906842624, 12, 708025768235617349754803247323178548547207767622436999875271177117698010318838389192865551042640999778087986249156886364464670707849998439971782373434161488016827850444498304436266570228874037344997535855284633670332349260277753733050389562778225604135554576896491830252089186519910604596502407543166846938106994262078226335413824782420143957275381691117818178509824822747451557553495958775482695695)] 5 545589792118799)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 118 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10829

namespace NOTTKernel.R10829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,47],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10829
