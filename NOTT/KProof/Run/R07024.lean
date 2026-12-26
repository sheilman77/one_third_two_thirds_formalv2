import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,21,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000406466320,[],[[454356610751500000,0,0,1],[295018614536600000,0,3,4],[199554781092000000,0,4,5],[34858988669900000,0,6,7],[8105502475000000000,25,7,20,173],[508082900000000,1,0],[508082900000000,1,1],[508082900000000,1,2],[508082900000000,1,3],[508082900000000,1,4],[508082900000000,1,5],[508082900000000,1,6],[508082900000000,1,7]]⟩
def wire : List Int := (([8,1,-4687537707293,21,0,0,0,162516515820,0,0,1,1,1,162465707530,0,1,0,50808290,2,1,1,162465707530,0,1,0,4543616915805,3,2,1,162414899240,0,2,2,101616580,1,101616580,5,2,1,162414899240,0,1,1,101616580,7,3,1,162364090950] ++ [0,2,5,152424870,3,152424870,11,3,1,162364090950,0,1,3,152424870,15,4,1,162313282660,0,2,11,203233160,7,203233160,21,3,1,162364090950,0,1,5,2950338570236,23,4,1,162313282660,0,2,21,203233160,7,2950389378526,31,5,1,162262474370,0,2]) ++ ([23,254041450,15,254041450,43,4,1,162313282660,0,1,11,1995751044080,47,5,1,162262474370,0,2,43,254041450,15,1995801852370,63,6,1,162211666080,0,2,47,304849740,31,304849740,85,4,1,162313282660,0,1,21,203233160,87,5,1,162262474370,0,2,85,254041450] ++ ([23,254041450,95,6,1,162211666080,0,2,87,304849740,31,304849740,127,7,1,162160857790,0,2,95,355658030,63,355658030,175,6,1,101616580,0,1,47,1321555033439,191,7,1,50808290,0,2,175,355658030,63,1483715891229,255,8,1,0,0,2,191,406466320] ++ [127,1297286862320])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,175,191,255],21,255,-4687537707293,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,162516515820,0,1298709494440,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,175,191,255]⟩] [⟨1,162465707530,0,1298658686150,[(0, 50808290)],[1,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,162465707530,0,1298658686150,[(0, 4543616915805)],[2,3,7,11,15,23,31,43,47,63,87,95,127,175,191,255]⟩] [⟨3,162414899240,0,1298557069570,[(2, 101616580),(1, 101616580)],[3,7,11,15,23,31,43,47,63,87,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,162414899240,0,1298557069570,[(1, 101616580)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,162364090950,0,1298404644700,[(5, 152424870),(3, 152424870)],[7,15,23,31,47,63,87,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,162364090950,0,1298404644700,[(3, 152424870)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,162313282660,0,1298201411540,[(11, 203233160),(7, 203233160)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,162364090950,0,1298404644700,[(5, 2950338570236)],[21,23,31,63,85,87,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,162313282660,0,1298201411540,[(21, 203233160),(7, 2950389378526)],[23,31,63,87,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,162262474370,0,1297947370090,[(23, 254041450),(15, 254041450)],[31,63,95,127,191,255]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,162313282660,0,1298201411540,[(11, 1995751044080)],[43,47,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,162262474370,0,1297947370090,[(43, 254041450),(15, 1995801852370)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,162211666080,0,1297642520350,[(47, 304849740),(31, 304849740)],[63,127,191,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨14,162313282660,0,1298201411540,[(21, 203233160)],[85,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,162262474370,0,1297947370090,[(85, 254041450),(23, 254041450)],[87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,162211666080,0,1297642520350,[(87, 304849740),(31, 304849740)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,162160857790,0,1297286862320,[(95, 355658030),(63, 355658030)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,101616580,0,762124350,[(47, 1321555033439)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,50808290,0,406466320,[(175, 355658030),(63, 1483715891229)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 406466320),(127, 1297286862320)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,175,191]⟩
def initial : Sparse.Cells := [(20, 53, 1933795171195),(19, 23, 5832377190077),(18, 7, 4042989152457),(17, 30, -42826536613842),(16, 14, -20884650526488),(15, 5, -4139381080370),(14, 1, -1736843479027),(13, 16, -21952555828254),(12, 7, -5207896081616),(11, 2, -839397519431),(10, 9, -16749537342478),(9, 4, -2403807808593),(8, 1, -1737046712187),(7, 5, -14348015906935),(6, 2, -4830899607591),(5, 3, -9518132465144),(4, 1, -4687385282423),(3, 2, -4831204457331),(2, 1, -143920791488),(1, 1, -4687486899003),(0, 1, -4687537707293)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,198,[]⟩]
def batchB001 : List Choice := [⟨2,25,[]⟩,⟨3,35,[]⟩]
def batchB003 : List Choice := [⟨5,39,[]⟩,⟨7,11,[]⟩,⟨11,29,[]⟩]
def batchB006 : List Choice := [⟨15,20,[17]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,1,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 19, 4358146706748835759043245836263663207907758780631499850844776759249860252751270065872027179590826452511496304468291824953402273965891649348638171031188015087374904630559861814974466730449325881108827577906837979597135691965810686905941167339399578363375985669387873276245038260940240394087249548041022743387509193634515987672038457584220547592038863405832266286615061924925301861439977328920335553296857387587029208488588401719068224455316375245382079821170083441233377583054865346845619697153194057534371623174241622767138895608379271151362594622716657646809444072623229221489234774843129491017647225736387880171656007700)] 16 5941713041151070217457787794548105458071958647216129)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 19, 2955715394661096004944745050985843520414831256660181048962149208823481334810785205277025701110174131718798415747760362516283188369508173129516718860495292488687651424518098276363260098680080748159454212803326829887308033323974730480199891673990185210587486923946408366798988798970766335393589452534775682286073068333969063792239162883969166279821706581931148607545072480217115359326187159476331752326340735232986556067791401326342567580407993474433104511230135017089802510418590039451453862867253356503027282351831648762823511767426987797782680011113672646870327910161022331665864709631383851160375266609172860018199349664339356569707797049364)] 3 532871255),(Sparse.frame 127 [(562949953421312, 19, 4358146706748835759043245836263663207907758780631499850844776759249860252751270065872027179590826452511496304468291824953402273965891649348638171031188015087374904630559861814974466730449325881108827577906837979597135691965810686905941167339399578363375985669387873276245038260940240394087249548041022743387509193634515987672038457584220547592038863405832266286615061924925301861439977328920335553296857387587029208488588401719068224455316375245382079821170083441233377583054865346845619697153194057534371623174241622767138895608379271151362594622716657646809444072623229221489234774843129491017647225736387880171656007700)] 15 2901227070874546004618060446556692118199198558211)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 19, 4358146706748835759043245836263663207907758780631499850844776759249860252751270065872027179590826452511496304468291824953402273965891649348638171031188015087374904630559861814974466730449325881108827577906837979597135691965810686905941167339399578363375985669387873276245038260940240394087249548041022743387509193634515987672038457584220547592038863405832266286615061924925301861439977328920335553296857387587029208488588401719068224455316375245382079821170083441233377583054865346845619697153194057534371623174241622767138895608379271151362594622716657646809444072623229221489234774843129491017647225736387880171656007700)] 6 4577329226763597871)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 [] sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 [] [] 198 :=
  FilterStep.segment view sB000P00000_2 192 [] [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R07024

namespace NOTTKernel.R07024
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,21,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07024
