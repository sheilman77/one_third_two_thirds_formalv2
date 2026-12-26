import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071564063887,[],[[34146753147830000,7,4,5],[341828429027600000,4,5,6],[18069455736340000000,1,7],[1369040329292000000000,5,6,7],[89455079860000000,1,0],[89455079860000000,1,1],[89455079860000000,1,2],[89455079860000000,1,3],[89455079860000000,1,4],[89455079860000000,1,5],[89455079860000000,1,6]]⟩
def wire : List Int := (([8,2,-14781676197313,32,0,0,0,1869564129534,0,0,1,1,0,1860618621548,0,1,0,8945507986,2,1,1,1860618621548,0,1,0,8945507986,3,2,1,2949241759384,0,2,2,-2177246275672,1,-2177246275672,5,2,1,3469564539187,0,1,1,-3217891835278,7,3,1,4558187677023] ++ ([0,2,5,-3265869413508,3,-4826837752917,9,2,1,1851673113562,0,1,1,17891015972,11,3,1,2940296251398,0,2,9,-3265869413508,3,26836523958,13,3,1,3460619031201,0,2,9,-4826837752917,5,26836523958,15,4,1,4549242169037,0,3,13,-4354492551344,11,-6435783670556,7,35782031944,23,4] ++ [1,285849304765,0,1,7,17089353489032,31,5,1,276903796779,0,2,23,44727539930,15,21361691861290,35,3,1,2687836179573,0,1,3,784216739433,39,4,1,4296782097212,0,2,35,-6435783670556,7,1045622319244,43,4,1,2678890671587,0,2,35,35782031944,11,1045622319244,47,5,1,4287836589226])) ++ (([0,3,43,-8044729588195,39,44727539930,15,1307027899055,55,5,1,24443724954,0,2,39,21361691861290,23,1307027899055,63,6,1,15498216968,0,3,55,53673047916,47,25634030233548,31,1568433478866,69,3,1,3891971566561,0,1,5,-1267221082122,71,4,1,4980594704397,0,2,69,-4354492551344,7,-1689628109496] ++ [77,4,1,3883026058575,0,2,69,35782031944,13,-1689628109496,79,5,1,4971649196411,0,3,77,-5443115689180,71,44727539930,15,-2112035136870,87,5,1,708256332139,0,2,71,21361691861290,23,-2112035136870,95,6,1,699310824153,0,3,87,53673047916,79,25634030233548,31,-2534442164244,103,5,1,4719189124586]) ++ ([0,2,71,1307027899055,39,-2112035136870,111,6,1,4710243616600,0,3,103,53673047916,79,1568433478866,47,-2534442164244,119,6,1,446850752328,0,3,103,25634030233548,87,1568433478866,55,-2534442164244,127,7,1,437905244342,0,4,119,62618555902,111,29906368605806,95,1829839058677,63,-2956849191618,207,6,1,4533743952069] ++ [0,1,79,2627431466052,223,7,1,261405579811,0,2,207,29906368605806,95,3065336710394,239,7,1,4272338372258,0,2,207,1829839058677,111,3065336710394,255,8,1,0,0,3,239,34178706978064,223,2091244638488,127,3503241954736])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255],32,255,-14781676197313,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1869564129534,0,12001308678518,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1860618621548,0,11992363170532,[(0, 8945507986)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,1860618621548,0,11992363170532,[(0, 8945507986)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2949241759384,0,14169609446204,[(2, -2177246275672),(1, -2177246275672)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3469564539187,0,15730577785613,[(1, -3217891835278)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4558187677023,0,18996447199121,[(5, -3265869413508),(3, -4826837752917)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1851673113562,0,13774865019210,[(1, 17891015972)],[9,11,13,15,31,43,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2940296251398,0,17040734432718,[(9, -3265869413508),(3, 26836523958)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3460619031201,0,19122025551930,[(9, -4826837752917),(5, 26836523958)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4549242169037,0,23476518103274,[(13, -4354492551344),(11, -6435783670556),(7, 35782031944)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,285849304765,0,1907093710089,[(7, 17089353489032)],[23,31,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,276903796779,0,2114826241984,[(23, 44727539930),(15, 21361691861290)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2687836179573,0,15525974001768,[(3, 784216739433)],[35,39,43,47,55,63,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4296782097212,0,21961757672324,[(35, -6435783670556),(7, 1045622319244)],[39,47,55,63,103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2678890671587,0,18135693408471,[(35, 35782031944),(11, 1045622319244)],[43,47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4287836589226,0,26180422996666,[(43, -8044729588195),(39, 44727539930),(15, 1307027899055)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,24443724954,0,600065811034,[(39, 21361691861290),(23, 1307027899055)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,15498216968,0,546392763118,[(55, 53673047916),(47, 25634030233548),(31, 1568433478866)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3891971566561,0,22141493299450,[(5, -1267221082122)],[69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4980594704397,0,26495985850794,[(69, -4354492551344),(7, -1689628109496)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3883026058575,0,25347495893250,[(69, 35782031944),(13, -1689628109496)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4971649196411,0,30790611582430,[(77, -5443115689180),(71, 44727539930),(15, -2112035136870)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,708256332139,0,5134293989504,[(71, 21361691861290),(23, -2112035136870)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,699310824153,0,5156581348882,[(87, 53673047916),(79, 25634030233548),(31, -2534442164244)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4719189124586,0,29199890744186,[(71, 1307027899055),(39, -2112035136870)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4710243616600,0,33409610560542,[(103, 53673047916),(79, 1568433478866),(47, -2534442164244)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,446850752328,0,3565860510638,[(103, 25634030233548),(87, 1568433478866),(55, -2534442164244)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,437905244342,0,3503241954736,[(119, 62618555902),(111, 29906368605806),(95, 1829839058677),(63, -2956849191618)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨28,4533743952069,0,31997613244294,[(79, 2627431466052)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,261405579811,0,2091244638488,[(207, 29906368605806),(95, 3065336710394)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,4272338372258,0,34178706978064,[(207, 1829839058677),(111, 3065336710394)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 34178706978064),(223, 2091244638488),(127, 3503241954736)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(31, 241, 1683916456461296),(30, 57, -1168881532980520),(29, 48, 155968952890323),(28, 15, -329404933881531),(27, 136, 171822090310325),(26, 24, -21901579861543),(25, 42, -995668326815692),(24, 9, -205699748157091),(23, 33, -64377753758238),(22, 7, -27922740732803),(21, 15, -368816405872311),(20, 3, -60146781220694),(19, 4, -93491341860504),(18, 1, -19257843606727),(17, 37, 45218155113823),(16, 8, -9688860111691),(15, 18, -399541773444132),(14, 5, -80990079398457),(13, 5, -106876342208457),(12, 2, -32331520451132),(11, 11, -24645908185072),(10, 3, -13542060906849),(9, 8, -182131564788333),(8, 2, -37545463426919),(7, 3, -51866989968945),(6, 1, -14754839673355),(5, 3, -64810121373945),(4, 1, -17990622524605),(3, 2, -33899953929998),(2, 1, -14772730689327),(1, 1, -14772730689327),(0, 1, -14781676197313)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,17,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04226

namespace NOTTKernel.R04226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04226

namespace NOTTKernel.R04226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04226

namespace NOTTKernel.R04226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04226

namespace NOTTKernel.R04226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04226

namespace NOTTKernel.R04226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04226

namespace NOTTKernel.R04226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04226
