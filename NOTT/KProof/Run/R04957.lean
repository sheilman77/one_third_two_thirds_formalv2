import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,13,143],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10088865297614,[],[[6120997500100000,3,5,6,5],[49693950125000000,7,6,7],[27251813340600000000,1,8],[2254087600397000000000,5,7,8],[98739219570000000,1,0],[98739219570000000,1,1],[98739219570000000,1,2],[98739219570000000,1,3],[98739219570000000,1,4],[98739219570000000,1,5],[98739219570000000,1,6],[98739219570000000,1,7]]⟩
def wire : List Int := (([9,2,-27013183818920,33,0,0,0,2804172709714,0,0,1,1,0,2794298787757,0,1,0,9873921957,2,1,1,2794298787757,0,1,0,9873921957,3,2,1,2790117393476,0,2,2,8362788562,1,8362788562,5,2,1,2784424865800,0,1,1,19747843914,7,3,1,2780243471519] ++ ([0,2,5,12544182843,3,29621765871,9,2,1,2784424865800,0,1,1,19747843914,11,3,1,2780243471519,0,2,9,12544182843,3,29621765871,13,3,1,6263781674597,0,2,9,-10438070426391,5,-10438070426391,15,4,1,6259600280316,0,3,13,16725577124,11,-13917427235188,7,-13917427235188,23,4] ++ [1,2770369549562,0,1,7,39495687828,31,5,1,6249726358359,0,2,23,-17396784043985,15,49369609785,35,3,1,2713340968843,0,1,3,230329273899,39,4,1,2703467046886,0,2,35,39495687828,7,307105698532,43,4,1,2703467046886,0,2,35,39495687828,11,307105698532,47,5,1,6182823855683])) ++ (([0,3,43,-17396784043985,39,-17396784043985,15,383882123165,55,5,1,2693593124929,0,2,39,49369609785,23,383882123165,63,6,1,6172949933726,0,3,55,-20876140852782,47,59243531742,31,460658547798,95,6,1,96524268547,0,1,31,36919212538872,127,7,1,19747843914,0,2,95,537434972431,63,43072414628684] ++ [141,4,1,6715127564346,0,1,13,-1805383558996,143,5,1,6710946170065,0,2,141,20906971405,15,-2256729448745,159,6,1,6701072248108,0,2,143,59243531742,31,-2708075338494,175,6,1,6634169745432,0,2,143,460658547798,47,-2708075338494,191,7,1,6624295823475,0,3,175,69117453699,159,537434972431]) ++ ([63,-3159421228243,223,7,1,547870158296,0,2,159,43072414628684,95,-3159421228243,255,8,1,471093733663,0,3,223,614211397064,191,49225616718496,127,-3610767117992,399,6,1,6239852436402,0,1,143,2826562401978,415,7,1,6229978514445,0,2,399,69117453699,159,3297656135641,431,7,1,6163076011769,0,2] ++ [399,537434972431,175,3297656135641,447,8,1,6153202089812,0,3,431,78991375656,415,614211397064,191,3768749869304,479,8,1,76776424633,0,2,415,49225616718496,223,3768749869304,511,9,1,0,0,3,479,690987821697,447,55378818808308,255,4239843602967])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511],33,511,-27013183818920,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2804172709714,0,20770601588835,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2794298787757,0,20760727666878,[(0, 9873921957)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2794298787757,0,20766420194554,[(0, 9873921957)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2790117393476,0,20758057405992,[(2, 8362788562),(1, 8362788562)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2784424865800,0,20740979822964,[(1, 19747843914)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2780243471519,0,20728435640121,[(5, 12544182843),(3, 29621765871)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2784424865800,0,24230210553718,[(1, 19747843914)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2780243471519,0,24217666370875,[(9, 12544182843),(3, 29621765871)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,6263781674597,0,38151819183187,[(9, -10438070426391),(5, -10438070426391)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6259600280316,0,38135093606063,[(13, 16725577124),(11, -13917427235188),(7, -13917427235188)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2770369549562,0,20688939952293,[(7, 39495687828)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,6249726358359,0,38085723996278,[(23, -17396784043985),(15, 49369609785)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2713340968843,0,22914215558490,[(3, 230329273899)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2703467046886,0,22874719870662,[(35, 39495687828),(7, 307105698532)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2703467046886,0,26363950601416,[(35, 39495687828),(11, 307105698532)],[43,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,6182823855683,0,43760734645401,[(43, -17396784043985),(39, -17396784043985),(15, 383882123165)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2693593124929,0,22825350260877,[(39, 49369609785),(23, 383882123165)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6172949933726,0,43701491113659,[(55, -20876140852782),(47, 59243531742),(31, 460658547798)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,96524268547,0,1166511457406,[(31, 36919212538872)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,19747843914,0,629076484975,[(95, 537434972431),(63, 43072414628684)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,6715127564346,0,47612302822832,[(13, -1805383558996)],[141,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6710946170065,0,47591395851427,[(141, 20906971405),(15, -2256729448745)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6701072248108,0,47532152319685,[(143, 59243531742),(31, -2708075338494)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,6634169745432,0,53534577775162,[(143, 460658547798),(47, -2708075338494)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6624295823475,0,53465460321463,[(175, 69117453699),(159, 537434972431),(63, -3159421228243)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,547870158296,0,4459737691001,[(159, 43072414628684),(95, -3159421228243)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,471093733663,0,4239843602967,[(223, 614211397064),(191, 49225616718496),(127, -3610767117992)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨27,6239852436402,0,49985721993892,[(143, 2826562401978)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6229978514445,0,49916604540193,[(399, 69117453699),(159, 3297656135641)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,6163076011769,0,55457810183964,[(399, 537434972431),(175, 3297656135641)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,6153202089812,0,55378818808308,[(431, 78991375656),(415, 614211397064),(191, 3768749869304)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,76776424633,0,690987821697,[(415, 49225616718496),(223, 3768749869304)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 690987821697),(447, 55378818808308),(255, 4239843602967)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(32, 384, 3668765594630162),(31, 63, 354447138937401),(30, 155, -6184920184500102),(29, 38, -1509207650460360),(28, 31, -1216852643173160),(27, 10, -388318144030534),(26, 166, 168175454045690),(25, 32, -75294331980543),(24, 86, -3805014605210638),(23, 28, -1218598227952084),(22, 21, -898476452528077),(21, 10, -416583768050314),(20, 2, -78454032076872),(19, 48, -31256589596217),(18, 11, -46584953144157),(17, 37, -1584262762410109),(16, 8, -212815282826380),(15, 18, -757875689286858),(14, 5, -133430595753018),(13, 5, -133430595753018),(12, 2, -53529235669004),(11, 11, -452696291071749),(10, 3, -80783181491782),(9, 8, -320117714326292),(8, 2, -74843264958880),(7, 3, -80901668555266),(6, 1, -26983562053049),(5, 3, -80901668555266),(4, 1, -26983562053049),(3, 2, -53989894216802),(2, 1, -27003309896963),(1, 1, -27003309896963),(0, 1, -27013183818920)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,1,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04957

namespace NOTTKernel.R04957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04957

namespace NOTTKernel.R04957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04957

namespace NOTTKernel.R04957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04957

namespace NOTTKernel.R04957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04957

namespace NOTTKernel.R04957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04957

namespace NOTTKernel.R04957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,13,143],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04957
