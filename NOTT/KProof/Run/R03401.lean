import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056400465432,[],[[78681643568000000,4,4,5],[39220475251600000,7,5,6],[21629550078580000000,1,7],[1766142575481000000000,5,6,7],[1369088514000000,13,3,5,6],[70500581790000000,1,0],[70500581790000000,1,1],[70500581790000000,1,2],[70500581790000000,1,3],[70500581790000000,1,4],[70500581790000000,1,5],[70500581790000000,1,6]]⟩
def wire : List Int := (([8,2,-17028895835436,31,0,0,0,2212305415109,0,0,1,1,0,2205255356930,0,1,0,7050058179,2,1,1,4946222844790,0,1,0,-2733917429681,3,2,1,4939172786611,0,2,2,14100116358,1,-5467834859362,5,2,1,2255485535269,0,1,1,-100460356678,7,3,1,5046683201468] ++ ([0,2,5,-8373592998597,3,-322531244571,9,2,1,829116784751,0,1,1,2752277144358,11,3,1,3563034214432,0,2,9,-8201752289043,3,4128415716537,13,3,1,879346963090,0,2,9,-150690535017,5,4128415716537,15,4,1,3670544629289,0,3,13,-11164790664796,11,-430041659428,7,5504554288716,21,3] ++ [1,1404338804893,0,1,5,2553440191128,23,4,1,4195536471092,0,2,21,-11164790664796,7,3404586921504,29,4,1,28200232714,0,2,21,5504554288716,13,3404586921504,31,5,1,2819397898913,0,3,29,-13955988330995,23,6880692860895,15,4255733651880,39,4,1,2241385418913,0,1,7,11221191130220,47,5])) ++ (([1,865246846734,0,2,39,6880692860895,15,14026488912775,55,5,1,1390238688537,0,2,39,4255733651880,23,14026488912775,63,6,1,14100116358,0,3,55,8256831433074,47,5106880382256,31,16831786695330,66,2,1,5328935160809,0,1,2,-765424632038,67,3,1,5321885102630,0,2,66,21150174537,3,-1148136948057] ++ [71,4,1,5429395517487,0,2,67,-430041659428,7,-1530849264076,75,4,1,3945746530451,0,2,67,5504554288716,11,-1530849264076,79,5,1,4053256945308,0,3,75,-537552074285,71,6880692860895,15,-1913561580095,87,5,1,4578248787111,0,2,71,4255733651880,23,-1913561580095,95,6,1,3202110214932,0,3]) ++ ([87,8256831433074,79,5106880382256,31,-2296273896114,103,5,1,2624097734932,0,2,71,14026488912775,39,-1913561580095,111,6,1,1247959162753,0,3,103,8256831433074,79,16831786695330,47,-2296273896114,119,6,1,1772951004556,0,3,103,5106880382256,87,16831786695330,55,-2296273896114,127,7,1,396812432377,0,4,119,9632970005253] ++ [111,5958027112632,95,19637084477885,63,-2678986212133,247,7,1,1376138572179,0,1,119,2777687026639,255,8,1,0,0,2,247,11009108577432,127,3174499459016])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247,255],31,255,-17028895835436,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2212305415109,0,9384535200242,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,2205255356930,0,9377485142063,[(0, 7050058179)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩] [⟨2,4946222844790,0,23341356715381,[(0, -2733917429681)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4939172786611,0,23327256599023,[(2, 14100116358),(1, -5467834859362)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2255485535269,0,10904314249259,[(1, -100460356678)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5046683201468,0,23704277620254,[(5, -8373592998597),(3, -322531244571)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,829116784751,0,6625207997705,[(1, 2752277144358)],[9,11,13,15,29,31,47,63,75,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3563034214432,0,19198840882486,[(9, -8201752289043),(3, 4128415716537)],[11,15,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,879346963090,0,6775898532722,[(9, -150690535017),(5, 4128415716537)],[13,15,29,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3670544629289,0,19628882541914,[(13, -11164790664796),(11, -430041659428),(7, 5504554288716)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1404338804893,0,8875865899934,[(5, 2553440191128)],[21,23,29,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,4195536471092,0,22778833592732,[(21, -11164790664796),(7, 3404586921504)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,28200232714,0,3371311611218,[(21, 5504554288716),(13, 3404586921504)],[29,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2819397898913,0,17327299942213,[(29, -13955988330995),(23, 6880692860895),(15, 4255733651880)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2241385418913,0,12483086490034,[(7, 11221191130220)],[39,47,55,63,103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,865246846734,0,5602393629139,[(39, 6880692860895),(15, 14026488912775)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1390238688537,0,8752344679957,[(39, 4255733651880),(23, 14026488912775)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,14100116358,0,495513246883,[(55, 8256831433074),(47, 5106880382256),(31, 16831786695330)],[63,127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,5328935160809,0,30952465655946,[(2, -765424632038)],[66,67,71,75,79,87,95,103,111,119,127,247,255]⟩] [⟨19,5321885102630,0,30931315481409,[(66, 21150174537),(3, -1148136948057)],[67,71,75,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,5429395517487,0,31415846917497,[(67, -430041659428),(7, -1530849264076)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3945746530451,0,25426761192693,[(67, 5504554288716),(11, -1530849264076)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,4053256945308,0,25964313266978,[(75, -537552074285),(71, 6880692860895),(15, -1913561580095)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4578248787111,0,29639256159599,[(71, 4255733651880),(23, -1913561580095)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3202110214932,0,22811583936901,[(87, 8256831433074),(79, 5106880382256),(31, -2296273896114)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2624097734932,0,17389358004722,[(71, 14026488912775),(39, -1913561580095)],[103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1247959162753,0,9132526571648,[(103, 8256831433074),(79, 16831786695330),(47, -2296273896114)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1772951004556,0,12807469464269,[(103, 5106880382256),(87, 16831786695330),(55, -2296273896114)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,396812432377,0,3174499459016,[(119, 9632970005253),(111, 5958027112632),(95, 19637084477885),(63, -2678986212133)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨29,1376138572179,0,11009108577432,[(119, 2777687026639)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 11009108577432),(127, 3174499459016)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(30, 170, 946611208362979),(29, 26, -80240336948993),(28, 144, 283486800200436),(27, 26, -152460199641607),(26, 40, -156606723570086),(25, 9, -95601316861701),(24, 45, -693760747211562),(23, 10, -205322879240917),(22, 20, -385479386815550),(21, 6, -109573523604436),(20, 6, -139303783581674),(19, 3, -65041755404110),(18, 1, -20528237897155),(17, 33, 2273909477397),(16, 7, -49741876659795),(15, 11, -61214223839847),(14, 3, -34715782016392),(13, 15, -253220294689245),(12, 3, -29669287396397),(11, 4, -83899251250143),(10, 1, -14568865942807),(9, 8, -159352431708340),(8, 2, -27414149585314),(7, 3, -56452883274246),(6, 1, -14269568632899),(5, 3, -68379355407052),(4, 1, -17122306133935),(3, 2, -42238393785378),(2, 1, -19762813265117),(1, 1, -17021845777257),(0, 1, -17028895835436)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,12,[]⟩,⟨7,0,[]⟩,⟨9,13,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03401

namespace NOTTKernel.R03401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03401

namespace NOTTKernel.R03401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03401

namespace NOTTKernel.R03401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03401

namespace NOTTKernel.R03401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03401

namespace NOTTKernel.R03401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03401

namespace NOTTKernel.R03401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03401
