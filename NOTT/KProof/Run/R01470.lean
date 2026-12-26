import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,127],5)
def packet : Insertion.Rows.Replay.Packet := ⟨35112000000000,351328337803115904,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,8,19,19,66,66],[[137413164637074480000,7,4,5],[1546703465772696000000,4,5,6],[156289704575632320000000,1,7],[30630872064639184800000,23],[260422253894880000000,1,0],[260422253894880000000,1,1],[260422253894880000000,1,2],[260422253894880000000,1,3],[260422253894880000000,1,4],[260422253894880000000,1,5],[260422253894880000000,1,6],[1,33,11,0,918926161939175544000000000],[1,34,11,1,306308720646391848000000000],[1,33,13,1,1225234882585567392000000000],[1,34,13,0,612617441292783696000000000],[1,33,15,1,306308720646391848000000000],[1,34,15,0,38288590080798981000000000],[1,33,31,1,306308720646391848000000000],[1,34,31,0,27846247331490168000000000],[1,33,47,1,306308720646391848000000000],[1,34,47,0,27846247331490168000000000],[1,33,63,1,612617441292783696000000000],[1,34,63,0,21879194331885132000000000],[1,33,79,1,306308720646391848000000000],[1,34,79,0,38288590080798981000000000],[1,33,95,1,612617441292783696000000000],[1,34,95,0,32243023225935984000000000],[1,33,111,1,612617441292783696000000000],[1,34,111,0,32243023225935984000000000],[1,33,127,1,1837852323878351088000000000],[1,34,127,0,27846247331490168000000000],[1,33,255,1,1837852323878351088000000000],[1,34,255,0,27846247331490168000000000]]⟩
def wire : List Int := (([8,5,-3902032307051,21,0,0,0,450309467852,0,0,1,1,0,449567777678,0,1,0,741690174,2,1,0,449567777678,0,1,0,741690174,3,2,0,448826087504,0,2,2,1483380348,1,1483380348,5,2,1,448826087504,0,1,1,1483380348,7,3,1,577424917100] ++ [0,2,5,-385796488788,3,-385796488788,9,2,1,448826087504,0,1,1,1483380348,11,3,1,448084397330,-8723761695329,2,9,2225070522,3,2225070522,13,3,1,448084397330,17447523390658,2,9,2225070522,5,2225070522,15,4,1,608752038817,1090470211916,3,13,-642670565948,11,-642670565948,7,-125308486868,23,4]) ++ ([1,88054818668,0,1,7,1957480393728,31,5,1,119381940385,793069245029,2,23,-156635608585,15,2446850492160,39,4,1,495465457585,0,1,7,327837838060,47,5,1,526792579302,793069245029,2,39,-156635608585,15,409797297575,55,5,1,6095359153,0,2,39,2446850492160,23,409797297575,63,6,1,37422480870] ++ ([623125835380,3,55,-187962730302,47,2936220590592,31,491756757090,79,5,1,1016447194583,1090470211916,1,15,-2038475778830,95,6,1,527077096151,918290704771,2,79,2936220590592,31,-2446170934596,111,6,1,934487735068,918290704771,2,79,491756757090,47,-2446170934596,127,7,1,445117636636,793069245029,3,111,3425590689024,95,573716216605,63,-2853866090362] ++ [255,8,1,0,793069245029,1,127,3560941093088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255],21,255,-3902032307051,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,450309467852,0,2502818545461,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] [⟨1,449567777678,0,2502076855287,[(0, 741690174)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,449567777678,0,2502076855287,[(0, 741690174)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] [⟨3,448826087504,0,2500593474939,[(2, 1483380348),(1, 1483380348)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,448826087504,0,2500593474939,[(1, 1483380348)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,577424917100,0,2886389963727,[(5, -385796488788),(3, -385796488788)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,448826087504,0,3005236756550,[(1, 1483380348)],[9,11,13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,448084397330,-8723761695329,3003011686028,[(9, 2225070522),(3, 2225070522)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,448084397330,17447523390658,3003011686028,[(9, 2225070522),(5, 2225070522)],[13,15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,608752038817,1090470211916,3645682251976,[(13, -642670565948),(11, -642670565948),(7, -125308486868)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,88054818668,0,928909569999,[(7, 1957480393728)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,119381940385,793069245029,1198831759816,[(23, -156635608585),(15, 2446850492160)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,495465457585,0,2965962764584,[(7, 327837838060)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,526792579302,793069245029,3643295593318,[(39, -156635608585),(15, 409797297575)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6095359153,0,519112272424,[(39, 2446850492160),(23, 409797297575)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,37422480870,623125835380,707075002726,[(55, -187962730302),(47, 2936220590592),(31, 491756757090)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1016447194583,1090470211916,7070877900285,[(15, -2038475778830)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,527077096151,918290704771,4134657309693,[(79, 2936220590592),(31, -2446170934596)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,934487735068,918290704771,6986531782112,[(79, 491756757090),(47, -2446170934596)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,445117636636,793069245029,3560941093088,[(111, 3425590689024),(95, 573716216605),(63, -2853866090362)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,793069245029,0,[(127, 3560941093088)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(20, 66, 41235359148642),(19, 66, -193786752995166),(18, 19, -102766935763413),(17, 19, -62025871871713),(16, 8, -43518044831642),(15, 28, -25072526036831),(14, 6, -10287724287333),(13, 11, -36275064707937),(12, 3, -11873297661771),(11, 11, -15089711484253),(10, 3, -6984369994767),(9, 8, -27210238601002),(8, 2, 27099882449302),(7, 3, -37864031584008),(6, 1, -3899807236529),(5, 3, -12856811175951),(4, 1, -3899807236529),(3, 2, -7799614473058),(2, 1, -3901290616877),(1, 1, -3901290616877),(0, 1, -3902032307051)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,33,[]⟩,⟨7,24,[]⟩,⟨9,20,[]⟩]
def batchB003 : List Choice := [⟨11,57,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,0,[]⟩]
def batchB010 : List Choice := [⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R01470

namespace NOTTKernel.R01470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,127],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01470
