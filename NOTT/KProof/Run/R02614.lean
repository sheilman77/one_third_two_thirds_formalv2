import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015301267009,[],[[125711724959000000,4,3,4],[204328112555200000,4,4,5],[33498008124290000,7,5,6],[20451937839280000000,1,7],[1306519686878000000000,5,6,7],[19126583760000000,1,0],[19126583760000000,1,1],[19126583760000000,1,2],[19126583760000000,1,3],[19126583760000000,1,4],[19126583760000000,1,5],[19126583760000000,1,6]]⟩
def wire : List Int := (([8,2,-16815265701096,28,0,0,0,2058582392556,0,0,1,1,0,2148187869951,0,1,0,-89605477395,2,1,1,2056669734180,0,1,0,1912658376,3,2,1,2386544213286,0,2,2,-659748958212,1,-476712686670,5,2,1,2146275211575,0,1,1,3825316752,7,3,1,4672495099659] ++ ([0,2,5,-7578659664252,3,-6857852659119,9,2,1,797639826215,0,1,1,2701096087472,11,3,1,1035996169550,0,2,9,-715069030005,3,4051644131208,13,3,1,795727167839,0,2,9,5737975128,5,4051644131208,15,4,1,3321947055923,0,3,13,-10104879552336,11,-9143803545492,7,5402192174944,19,3] ++ [1,1358198677238,0,1,3,3085036608144,23,4,1,3644149563611,0,2,19,-9143803545492,7,4113382144192,27,4,1,7650633502,0,2,19,5402192174944,11,4113382144192,31,5,1,2293601519875,0,3,27,-11429754431865,23,6752740218680,15,5141727680240,39,4,1,2382718896537,0,1,7,9159104812488,47,5])) ++ ([1,1032170852801,0,2,39,6752740218680,15,11448881015610,55,5,1,1354373360489,0,2,39,5141727680240,23,11448881015610,63,6,1,3825316753,0,3,55,8103288262416,47,6170073216288,31,13738657218732,71,4,1,5407343879956,0,1,7,-2939395121188,79,5,1,4056795836220,0,2,71,6752740218680,15,-3674243901485] ++ ([87,5,1,4378998343908,0,2,71,5141727680240,23,-3674243901485,95,6,1,3028450300172,0,3,87,8103288262416,79,6170073216288,31,-4409092681782,103,5,1,3117567676834,0,2,71,11448881015610,39,-3674243901485,111,6,1,1767019633098,0,3,103,8103288262416,79,13738657218732,47,-4409092681782,119,6,1,2089222140786] ++ [0,3,103,6170073216288,87,13738657218732,55,-4409092681782,127,7,1,738674097050,0,4,119,9453836306152,111,7198418752336,95,16028433421854,63,-5143941462079,247,7,1,1350548043736,0,1,119,5170718679350,255,8,1,0,0,2,247,10804384349888,127,5909392776400])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255],28,255,-16815265701096,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2058582392556,0,9084157825452,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,2148187869951,0,9173763302847,[(0, -89605477395)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨2,2056669734180,0,10579631418376,[(0, 1912658376)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,2386544213286,0,11239380376588,[(2, -659748958212),(1, -476712686670)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2146275211575,0,12331170125091,[(1, 3825316752)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4672495099659,0,22847369561777,[(5, -7578659664252),(3, -6857852659119)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,797639826215,0,6472667215375,[(1, 2701096087472)],[9,11,13,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1035996169550,0,7187736245380,[(9, -715069030005),(3, 4051644131208)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,795727167839,0,8279525993883,[(9, 5737975128),(5, 4051644131208)],[13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3321947055923,0,18384405546219,[(13, -10104879552336),(11, -9143803545492),(7, 5402192174944)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,1358198677238,0,8476546276132,[(3, 3085036608144)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3644149563611,0,20317620592347,[(19, -9143803545492),(7, 4113382144192)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7650633502,0,3074354101188,[(19, 5402192174944),(11, 4113382144192)],[27,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2293601519875,0,14504108533053,[(27, -11429754431865),(23, 6752740218680),(15, 5141727680240)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2382718896537,0,13688264749289,[(7, 9159104812488)],[39,47,55,63,103,111,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,1032170852801,0,6935524530609,[(39, 6752740218680),(15, 11448881015610)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,1354373360489,0,8868739576737,[(39, 5141727680240),(23, 11448881015610)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3825316753,0,765451314321,[(55, 8103288262416),(47, 6170073216288),(31, 13738657218732)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5407343879956,0,32659980806762,[(7, -2939395121188)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4056795836220,0,26846468747468,[(71, 6752740218680),(15, -3674243901485)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,4378998343908,0,29101886301284,[(71, 5141727680240),(23, -3674243901485)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3028450300172,0,21937826198254,[(87, 8103288262416),(79, 6170073216288),(31, -4409092681782)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3117567676834,0,21211099791152,[(71, 11448881015610),(39, -3674243901485)],[103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1767019633098,0,13107811528736,[(103, 8103288262416),(79, 13738657218732),(47, -4409092681782)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2089222140786,0,15363229082552,[(103, 6170073216288),(87, 13738657218732),(55, -4409092681782)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,738674097050,0,5909392776400,[(119, 9453836306152),(111, 7198418752336),(95, 16028433421854),(63, -5143941462079)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨26,1350548043736,0,10804384349888,[(119, 5170718679350)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 10804384349888),(127, 5909392776400)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(27, 146, 209814753611545),(26, 22, -151786239197090),(25, 124, -608860167162501),(24, 22, -265542050142790),(23, 28, -324004480640609),(22, 6, -104117153004369),(21, 37, -713715542212536),(20, 8, -192496488559126),(19, 11, -264206383127487),(18, 3, -81868282073886),(17, 37, -117864420478993),(16, 8, -80585364172623),(15, 11, -106925883989699),(14, 3, -45572782272858),(13, 18, -310346113732343),(12, 5, -47210323592042),(11, 5, -107682170018535),(10, 2, -28684612649805),(9, 8, -173202370497761),(8, 2, -27047438846422),(7, 3, -41670241724701),(6, 1, -14203775091019),(5, 3, -73050096710322),(4, 1, -16901045861739),(3, 2, -34854685866093),(2, 1, -16813353042720),(1, 1, -16904871178491),(0, 1, -16815265701096)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,26,[]⟩,⟨3,20,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,32,[]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,7,[]⟩,⟨15,4,[]⟩,⟨19,11,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R02614

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02614

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02614

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02614

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02614

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02614

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R02614

namespace NOTTKernel.R02614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02614
