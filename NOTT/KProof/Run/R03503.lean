import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,29],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003243190473,[],[[432137358477000000,0,1,2],[186359559167500000,0,3,4],[90490781235400000,0,5,6],[250348379154900000,0,6,7],[4070446184620000000,1,7],[4053988090000000,1,0],[4053988090000000,1,1],[4053988090000000,1,2],[4053988090000000,1,3],[4053988090000000,1,4],[4053988090000000,1,5],[4053988090000000,1,6]]⟩
def wire : List Int := (([8,6,-7026452694524,30,0,0,0,409882410125,0,0,1,1,0,409477011316,0,1,0,405398809,2,1,1,409477011316,0,1,0,405398809,3,2,1,409071612507,0,2,2,810797618,1,810797618,5,2,1,409071612507,0,1,1,4322184382388,7,3,1,408666213698] ++ ([0,2,5,1216196427,3,1216196427,9,2,1,409071612507,0,1,1,810797618,11,3,1,408666213698,0,2,9,1216196427,3,1216196427,13,3,1,408666213698,0,2,9,4322589781197,5,1216196427,15,4,1,408260814889,0,3,13,1621595236,11,1621595236,7,1621595236,21,3] ++ [1,408666213698,0,1,5,1864811788102,23,4,1,408260814889,0,2,21,1621595236,7,1865217186911,29,4,1,408260814889,0,2,21,1621595236,13,1621595236,31,5,1,407855416080,0,3,29,2026994045,23,2026994045,15,2026994045,39,4,1,408260814889,0,1,7,1621595236,47,5])) ++ (([1,407855416080,0,2,39,2026994045,15,2026994045,55,5,1,407855416080,0,2,39,1865622585720,23,2026994045,63,6,1,407450017271,0,3,55,2432392854,47,2432392854,31,2432392854,85,4,1,408260814889,0,1,21,906529407590,87,5,1,407855416080,0,2,85,2026994045,23,906934806399] ++ [93,5,1,407855416080,0,2,85,2026994045,29,906934806399,95,6,1,407450017271,0,3,93,2432392854,87,2432392854,31,907340205208,119,6,1,407450017271,0,2,87,2432392854,55,2432392854,127,7,1,407044618462,0,3,119,2837791663,95,2837791663,63,2837791663,157,5,1,1216196427]) ++ ([0,1,29,4538706883859,159,6,1,810797618,0,2,157,2432392854,31,4945751502321,191,7,1,405398809,0,2,159,2837791663,63,5352796120783,221,6,1,810797618,0,2,157,907340205208,93,2442267710772,223,7,1,405398809,0,3,221,2837791663,159,907745604017,95,2849312329234,255,8] ++ [1,0,0,3,223,3243190472,191,3243190472,127,3256356947696])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,157,159,191,221,223,255],30,255,-7026452694524,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,409882410125,0,3267708114348,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,157,159,191,221,223,255]⟩] (HAppend.hAppend [⟨1,409477011316,0,3267302715539,[(0, 405398809)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,157,159,191,221,223,255]⟩] [⟨2,409477011316,0,3267302715539,[(0, 405398809)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,409071612507,0,3266491917921,[(2, 810797618),(1, 810797618)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,409071612507,0,3266491917921,[(1, 4322184382388)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,408666213698,0,3265275721494,[(5, 1216196427),(3, 1216196427)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,409071612507,0,3266491917921,[(1, 810797618)],[9,11,13,15,29,31,47,63,93,95,127,157,159,191,221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,408666213698,0,3265275721494,[(9, 1216196427),(3, 1216196427)],[11,15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,408666213698,0,3265275721494,[(9, 4322589781197),(5, 1216196427)],[13,15,29,31,47,63,93,95,127,157,159,191,221,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,408260814889,0,3263654126258,[(13, 1621595236),(11, 1621595236),(7, 1621595236)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,408666213698,0,3265275721494,[(5, 1864811788102)],[21,23,29,31,55,63,85,87,93,95,119,127,157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,408260814889,0,3263654126258,[(21, 1621595236),(7, 1865217186911)],[23,31,55,63,87,95,119,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,408260814889,0,3263654126258,[(21, 1621595236),(13, 1621595236)],[29,31,63,93,95,127,157,159,191,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,407855416080,0,3261627132213,[(29, 2026994045),(23, 2026994045),(15, 2026994045)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,408260814889,0,3263654126258,[(7, 1621595236)],[39,47,55,63,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,407855416080,0,3261627132213,[(39, 2026994045),(15, 2026994045)],[47,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,407855416080,0,3261627132213,[(39, 1865622585720),(23, 2026994045)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,407450017271,0,3259194739359,[(55, 2432392854),(47, 2432392854),(31, 2432392854)],[63,127,191,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨18,408260814889,0,2450375686952,[(21, 906529407590)],[85,87,93,95,119,127,221,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,407855416080,0,2854987912560,[(85, 2026994045),(23, 906934806399)],[87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,407855416080,0,2448348692907,[(85, 2026994045),(29, 906934806399)],[93,95,127,221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,407450017271,0,2852555519706,[(93, 2432392854),(87, 2432392854),(31, 907340205208)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,407450017271,0,3259194739359,[(87, 2432392854),(55, 2432392854)],[119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,407044618462,0,3256356947696,[(119, 2837791663),(95, 2837791663),(63, 2837791663)],[127,255]⟩] (List.replicate 29 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1216196427,0,8513374989,[(29, 4538706883859)],[157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,810797618,0,6080982135,[(157, 2432392854),(31, 4945751502321)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,405398809,0,3243190472,[(159, 2837791663),(63, 5352796120783)],[191,255]⟩] (HAppend.hAppend (List.replicate 29 (default : Site)) [⟨27,810797618,0,6080982135,[(157, 907340205208),(93, 2442267710772)],[221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,405398809,0,3243190472,[(221, 2837791663),(159, 907745604017),(95, 2849312329234)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 3243190472),(191, 3243190472),(127, 3256356947696)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,157,159,191,221,223]⟩
def initial : Sparse.Cells := [(29, 169, 104096806846915),(28, 49, 61785939816468),(27, 7, 16418562259262),(26, 51, 52438707105105),(25, 18, 20153601542337),(24, 3, 7376640878260),(23, 69, -235140788512882),(22, 12, -31399344163930),(21, 24, -59529005300694),(20, 4, -3449170077710),(19, 5, -8295220787490),(18, 1, 67478282365),(17, 33, -144408246673005),(16, 7, -23133312090688),(15, 11, -59938594497199),(14, 3, -16745822534532),(13, 15, -61416609049300),(12, 3, -6239479773317),(11, 4, -11992465289496),(10, 1, -839051125225),(9, 8, -43215068897162),(8, 2, -5405293433800),(7, 3, -21072060905010),(6, 1, -7025236498097),(5, 3, -16750687320240),(4, 1, -2703862913327),(3, 2, -14050472996194),(2, 1, -7026047295715),(1, 1, -7026047295715),(0, 1, -7026452694524)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [116]
def batchB000 : List Choice := [⟨2,165,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,92,[]⟩]
def batchB002 : List Choice := [⟨5,22,[]⟩,⟨7,20,[]⟩,⟨9,34,[]⟩]
def batchB005 : List Choice := [⟨11,27,[]⟩,⟨13,10,[]⟩,⟨15,10,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,2,[]⟩,⟨63,2,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨157,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨221,0,[]⟩]
def batchB026 : List Choice := [⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB026)))⟩
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 19, 16544120212272374104012175751226750813724113056894190625336168618169693278808953818883459289608872274083939109670372627447513184573786177724696038811363233883750586508604167690399244207811390298959040857223986103050913882950803242514745663703724907095614845342488891514448078924986554248726909553477610663421743542931526529843698661620694306754780270698220627188560906235755570167726385779568464223326935871715337415753082484300617907283348480560625136793088521737288868186527485013571789446400219128192743498213087990655828339743357589861213394755463596701909971410182679866894734042629621303936932483527273468273658456903846950536468508340910526518054941)] 15 2901494723378388255030863412447919346888352995330)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 18, 2538234198718022935296361739688721702623819406040880708778509171593157124067071328346686744180614062568942287001924603655733698634881500369666386049498703754083251026868278746924620909290028052552484417253407607126157268612889180829444208197711418516885626140812813967540344756468188800832576760694590323590042334487168798754837763635856326588863644498919784570963057571428947231910474928680685115606965760024520090259288943147713028069001742865817098721512856068276672441835080780269903730304103931912984802419072334072201569090282424372344589362669247148032800021876398913701080450106108511408737514111786461828372662412145221661)] 6 4577751507956529207),(Sparse.frame 127 [(4503599627370496, 19, 16544120212272374104012175751226750813724113056894190625336168618169693278808953818883459289608872274083939109670372627447513184573786177724696038811363233883750586508604167690399244207811390298959040857223986103050913882950803242514745663703724907095614845342488891514448078924986554248726909553477610663421743542931526529843698661620694306754780270698220627188560906235755570167726385779568464223326935871715337415753082484300617907283348480560625136793088521737288868186527485013571789446400219128192743498213087990655828339743357589861213394755463596701909971410182679866894734042629621303936932483527273468273658456903846950536468508340910526518054941)] 13 691770249218556464917865613090495907518471)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 165 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 69 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB026)))
end NOTTKernel.R03503

namespace NOTTKernel.R03503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,29],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03503
