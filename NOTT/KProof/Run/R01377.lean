import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01377
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,111],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031706547240,[],[[16672292753150000,7,4,5],[39391141096880000,7,5,6],[21163190488840000000,1,7],[1826758379209000000000,5,6,7],[454542505309000,13,3,5,6],[39633184050000000,1,0],[39633184050000000,1,1],[39633184050000000,1,2],[39633184050000000,1,3],[39633184050000000,1,4],[39633184050000000,1,5],[39633184050000000,1,6]]⟩
def wire : List Int := (([8,5,-17469428012684,26,0,0,0,2144062277717,0,0,1,1,0,2140098959312,0,1,0,3963318405,2,1,0,2140098959312,0,1,0,3963318405,3,2,0,2136135640907,0,2,2,7926636810,1,7926636810,5,2,1,2136135640907,0,1,1,7926636810,7,3,1,5352387350054] ++ ([0,2,5,-9648755127441,3,-9648755127441,9,2,1,1681593135598,0,1,1,917011647428,11,3,1,1677629817193,0,2,9,11889955215,3,1375517471142,13,3,1,1677629817193,0,2,9,11889955215,5,1375517471142,15,4,1,4893881526340,0,3,13,-12865006836588,11,-12865006836588,7,1834023294856,23,4] ++ [1,3266804919955,0,1,7,8342329720396,31,5,1,2808299096241,0,2,23,2292529118570,15,10427912150495,39,4,1,2552014890623,0,1,7,11201489837724,47,5,1,2093509066909,0,2,39,2292529118570,15,14001862297155,55,5,1,466432460524,0,2,39,10427912150495,23,14001862297155,63,6,1,7926636810])) ++ ([0,3,55,2751034942284,47,12513494580594,31,16802234756586,71,4,1,5634021382919,0,1,7,-1126536131460,79,5,1,5175515559205,0,2,71,2292529118570,15,-1408170164325,87,5,1,3548438952820,0,2,71,10427912150495,23,-1408170164325,95,6,1,3089933129106,0,3,87,2751034942284,79,12513494580594,31,-1689804197190] ++ ([103,5,1,2833648923488,0,2,71,14001862297155,39,-1408170164325,111,6,1,2375143099774,0,3,103,2751034942284,79,16802234756586,47,-1689804197190,119,6,1,748066493389,0,3,103,12513494580594,87,16802234756586,55,-1689804197190,127,7,1,289560669675,0,4,119,3209540765998,111,14599077010693,95,19602607216017,63,-1971438230055] ++ [239,7,1,2085582430099,0,1,111,2026924687725,255,8,1,0,0,2,239,16684659440792,127,2316485357400])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255],26,255,-17469428012684,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2144062277717,0,14928262089554,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,2140098959312,0,14924298771149,[(0, 3963318405)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨2,2140098959312,0,15084655567217,[(0, 3963318405)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,2136135640907,0,15076728930407,[(2, 7926636810),(1, 7926636810)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2136135640907,0,15076728930407,[(1, 7926636810)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5352387350054,0,24725484057848,[(5, -9648755127441),(3, -9648755127441)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1681593135598,0,14007287123721,[(1, 917011647428)],[9,11,13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1677629817193,0,13995397168506,[(9, 11889955215),(3, 1375517471142)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1677629817193,0,13995397168506,[(9, 11889955215),(5, 1375517471142)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4893881526340,0,26860404005094,[(13, -12865006836588),(11, -12865006836588),(7, 1834023294856)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3266804919955,0,17097944366784,[(7, 8342329720396)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,2808299096241,0,17147281883931,[(23, 2292529118570),(15, 10427912150495)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2552014890623,0,13523994220124,[(7, 11201489837724)],[39,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2093509066909,0,12858541707939,[(39, 2292529118570),(15, 14001862297155)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,466432460524,0,3096082069629,[(39, 10427912150495),(23, 14001862297155)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,7926636810,0,345047127345,[(55, 2751034942284),(47, 12513494580594),(31, 16802234756586)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5634021382919,0,32041383001147,[(7, -1126536131460)],[71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5175515559205,0,33717797124679,[(71, 2292529118570),(15, -1408170164325)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3548438952820,0,22328260879984,[(71, 10427912150495),(23, -1408170164325)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3089933129106,0,21919092573417,[(87, 2751034942284),(79, 12513494580594),(31, -1689804197190)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,2833648923488,0,18039520703992,[(71, 14001862297155),(39, -1408170164325)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2375143099774,0,16915562368093,[(103, 2751034942284),(79, 16802234756586),(47, -1689804197190)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,748066493389,0,5526026123398,[(103, 12513494580594),(87, 16802234756586),(55, -1689804197190)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,289560669675,0,2316485357400,[(119, 3209540765998),(111, 14599077010693),(95, 19602607216017),(63, -1971438230055)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨24,2085582430099,0,16684659440792,[(111, 2026924687725)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 16684659440792),(127, 2316485357400)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(25, 130, 395625414025946),(24, 28, -315965234336136),(23, 102, 8138677565106),(22, 18, -73524400228530),(21, 28, -372719125592436),(20, 6, -94631821592178),(19, 28, -476363679845576),(18, 6, -113931152384142),(17, 11, -310547293703355),(16, 3, -84698487949110),(15, 28, -29472738462656),(14, 6, -30716977092150),(13, 11, -150282956103963),(12, 3, -47714410041558),(11, 11, -187452037629227),(10, 3, -56291890393542),(9, 8, -221461031795355),(8, 2, -32618583677963),(7, 3, -48700604264290),(6, 1, -16548453046851),(5, 3, -81318879554730),(4, 1, -17457538057469),(3, 2, -34915076114938),(2, 1, -17465464694279),(1, 1, -17465464694279),(0, 1, -17469428012684)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,3,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01377

namespace NOTTKernel.R01377
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01377

namespace NOTTKernel.R01377
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01377

namespace NOTTKernel.R01377
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01377

namespace NOTTKernel.R01377
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01377

namespace NOTTKernel.R01377
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01377

namespace NOTTKernel.R01377
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,111],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01377
