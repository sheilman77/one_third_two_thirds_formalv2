import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076863474170,[],[[25000000000000000,7,4,5],[2500000000000000000000,5,5,6],[1843310172414000,12,2,5],[656689827586000,12,3,5],[125000000000000000000,25,6,20,157],[109804963100000000,1,0],[109804963100000000,1,1],[109804963100000000,1,2],[109804963100000000,1,3],[109804963100000000,1,4],[109804963100000000,1,5],[109804963100000000,1,6]]⟩
def wire : List Int := (([7,4,-14150776861059,29,0,0,0,2576863474170,0,0,1,1,1,2565882977860,0,1,0,10980496310,2,1,1,5687257977860,0,1,0,-3110394503690,3,2,1,5676277481550,0,2,2,21960992620,1,-6220789007380,5,2,1,711592309136,0,1,1,3708581337448,7,3,1,3821986812826] ++ ([0,2,5,-9331183511070,3,5562872006172,9,2,1,1898212653964,0,1,1,1335340647792,11,3,1,5008607157654,0,2,9,-9331183511070,3,2003010971688,13,3,1,43921985240,0,2,9,5562872006172,5,2003010971688,15,4,1,3154316488930,0,3,13,-12441578014760,11,7417162674896,7,2670681295584,18,2] ++ [1,2554902481550,0,1,2,6264710992620,19,3,1,2543921985240,0,2,18,32941488930,3,9397066488930,23,4,1,689631316516,0,2,19,7417162674896,7,12529421985240,27,4,1,1876251661344,0,2,19,2670681295584,11,12529421985240,31,5,1,21960992620,0,3,27,9271453343620,23,3338351619480,15,15661777481550])) ++ (([34,2,1,5676277481550,0,1,2,21960992620,35,3,1,5665296985240,0,2,34,32941488930,3,32941488930,39,4,1,3811006316516,0,2,35,7417162674896,7,43921985240,43,4,1,4997626661344,0,2,35,2670681295584,11,43921985240,47,5,1,3143335992620,0,3,43,9271453343620,39,3338351619480] ++ [15,54902481550,50,3,1,2543921985240,0,2,34,9397066488930,18,32941488930,51,4,1,2532941488930,0,3,50,43921985240,35,12529421985240,19,43921985240,55,5,1,678650820206,0,3,51,9271453343620,39,15661777481550,23,54902481550,59,5,1,1865271165034,0,3,51,3338351619480,43,15661777481550,27,54902481550]) ++ ([63,6,1,10980496310,0,4,59,11125744012344,55,4006021943376,47,18794132977860,31,65882977860,103,5,1,3800025820206,0,1,39,54902481550,111,6,1,3132355496310,0,2,103,4006021943376,47,65882977860,119,6,1,667670323896,0,2,103,18794132977860,55,65882977860,127,7,1,0,0,3] ++ [119,4673692267272,111,21926488474170,63,76863474170])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119,127],29,127,-14150776861059,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2576863474170,0,9085518724266,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2565882977860,0,9074538227956,[(0, 10980496310)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨2,5687257977860,0,17195913227956,[(0, -3110394503690)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,5676277481550,0,20295327235336,[(2, 21960992620),(1, -6220789007380)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,711592309136,0,5365956890508,[(1, 3708581337448)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3821986812826,0,16010520056750,[(5, -9331183511070),(3, 5562872006172)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1898212653964,0,8925817924992,[(1, 1335340647792)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5008607157654,0,21943621780890,[(9, -9331183511070),(3, 2003010971688)],[11,15,27,31,43,47,59,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,43921985240,0,3362945918820,[(9, 5562872006172),(5, 2003010971688)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3154316488930,0,15804523933580,[(13, -12441578014760),(11, 7417162674896),(7, 2670681295584)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2554902481550,0,10931202235336,[(2, 6264710992620)],[18,19,23,27,31,50,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2543921985240,0,10898260746406,[(18, 32941488930),(3, 9397066488930)],[19,23,27,31,51,55,59,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,689631316516,0,3481098071510,[(19, 7417162674896),(7, 12529421985240)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1876251661344,0,9414199795650,[(19, 2670681295584),(11, 12529421985240)],[27,31,59,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,21960992620,0,142746452030,[(27, 9271453343620),(23, 3338351619480),(15, 15661777481550)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,5676277481550,0,22795327235336,[(2, 21960992620)],[34,35,39,43,47,50,51,55,59,63,103,111,119,127]⟩] [⟨16,5665296985240,0,25883760746406,[(34, 32941488930),(3, 32941488930)],[35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3811006316516,0,19744662899096,[(35, 7417162674896),(7, 43921985240)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4997626661344,0,26864384968064,[(35, 2670681295584),(11, 43921985240)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3143335992620,0,18870996452030,[(43, 9271453343620),(39, 3338351619480),(15, 54902481550)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,2543921985240,0,13398260746406,[(34, 9397066488930),(18, 32941488930)],[50,51,55,59,63,119,127]⟩]) (HAppend.hAppend [⟨21,2532941488930,0,13354338761166,[(50, 43921985240),(35, 12529421985240),(19, 43921985240)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,678650820206,0,4082885417546,[(51, 9271453343620),(39, 15661777481550),(23, 54902481550)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1865271165034,0,11202607486514,[(51, 3338351619480),(43, 15661777481550),(27, 54902481550)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,10980496310,0,76863474170,[(59, 11125744012344),(55, 4006021943376),(47, 18794132977860),(31, 65882977860)],[63,127]⟩] (List.replicate 39 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3800025820206,0,23467825245132,[(39, 54902481550)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3132355496310,0,21926488474170,[(103, 4006021943376),(47, 65882977860)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,667670323896,0,4673692267272,[(103, 18794132977860),(55, 65882977860)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(119, 4673692267272),(111, 21926488474170),(63, 76863474170)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119]⟩
def initial : Sparse.Cells := [(28, 132, 888664846805400),(27, 26, 44023794839126),(26, 26, -269986560160898),(25, 6, -78263963050174),(24, 80, 416873834916080),(23, 20, -86724327121300),(22, 20, 8205300464940),(21, 8, -65507150183672),(20, 2, -18805662766398),(19, 20, -217076388328180),(18, 6, -102325784836034),(17, 6, -78593377939474),(16, 3, -54740181649597),(15, 1, -17239210372129),(14, 20, 32633611671820),(13, 6, -39898284836034),(12, 6, -16165877939474),(11, 3, -29769181649597),(10, 1, -10996460372129),(9, 8, -112255275183672),(8, 2, -15669787766398),(7, 3, -55729413028909),(6, 1, -12804455716957),(5, 3, -46236450270285),(4, 1, -10431215027301),(3, 2, -37599795744258),(2, 1, -17261171364749),(1, 1, -14139796364749),(0, 1, -14150776861059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00442

namespace NOTTKernel.R00442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00442

namespace NOTTKernel.R00442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00442

namespace NOTTKernel.R00442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00442

namespace NOTTKernel.R00442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00442

namespace NOTTKernel.R00442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00442

namespace NOTTKernel.R00442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00442
