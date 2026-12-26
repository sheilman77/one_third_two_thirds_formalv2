import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,117],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022094229768,[],[[500000000000000000,4,3,4],[50027617787210000000,1,7],[27617787210000000,1,0],[27617787210000000,1,1],[27617787210000000,1,2],[27617787210000000,1,3],[27617787210000000,1,4],[27617787210000000,1,5],[27617787210000000,1,6]]⟩
def wire : List Int := (([8,7,-44984972196463,26,0,0,0,5022094229768,0,0,1,1,0,5019332451047,0,1,0,2761778721,2,1,0,5019332451047,0,1,0,2761778721,3,2,1,5380570672326,0,2,2,-722476442558,1,-722476442558,5,2,1,5380570672326,0,1,1,-722476442558,7,3,1,5741808893605] ++ ([0,2,5,-1083714663837,3,-1083714663837,11,3,1,13808893605,0,1,3,16100285336163,15,4,1,375047114884,0,2,11,-1444952885116,7,21467047114884,21,3,1,10013808893605,0,1,5,-13899714663837,23,4,1,10375047114884,0,2,21,-1444952885116,7,-18532952885116,31,5,1,5008285336163,0,2] ++ [23,26833808893605,15,-23166191106395,37,3,1,5377808893605,0,1,5,8285336163,39,4,1,5739047114884,0,2,37,-1444952885116,7,11047114884,47,5,1,372285336163,0,2,39,26833808893605,15,13808893605,53,4,1,10011047114884,0,2,37,-18532952885116,21,11047114884,55,5,1,10372285336163,0,3])) ++ ([53,-1806191106395,39,-23166191106395,23,13808893605,63,6,1,5005523557442,0,3,55,32200570672326,47,-27799429327674,31,16570672326,85,4,1,10011047114884,0,1,21,11047114884,87,5,1,10372285336163,0,2,85,-1806191106395,23,13808893605,95,6,1,5005523557442,0,2,87,32200570672326,31,16570672326,117,5] ++ ([1,10008285336163,0,2,85,13808893605,53,13808893605,119,6,1,10369523557442,0,3,117,-2167429327674,87,16570672326,55,16570672326,127,7,1,5002761778721,0,3,119,37567332451047,95,19332451047,63,19332451047,245,6,1,5005523557442,0,1,117,30016570672326,247,7,1,5366761778721,0,2,245,-2528667548953] ++ [119,35019332451047,255,8,1,0,0,2,247,42934094229768,127,40022094229768])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,245,247,255],26,255,-44984972196463,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5022094229768,0,26191424033956,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,245,247,255]⟩] (HAppend.hAppend [⟨1,5019332451047,0,26188662255235,[(0, 2761778721)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,245,247,255]⟩] [⟨2,5019332451047,0,26188662255235,[(0, 2761778721)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,5380570672326,0,26911138697793,[(2, -722476442558),(1, -722476442558)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5380570672326,0,32639138697793,[(1, -722476442558)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,245,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5741808893605,0,33722853361630,[(5, -1083714663837),(3, -1083714663837)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,13808893605,0,10810853361630,[(3, 16100285336163)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,375047114884,0,12255806246746,[(11, -1444952885116),(7, 21467047114884)],[15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,10013808893605,0,65446853361630,[(5, -13899714663837)],[21,23,31,53,55,63,85,87,95,117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,10375047114884,0,66891806246746,[(21, -1444952885116),(7, -18532952885116)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5008285336163,0,40057997353141,[(23, 26833808893605),(15, -23166191106395)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,5377808893605,0,37630853361630,[(5, 8285336163)],[37,39,47,53,55,63,117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,5739047114884,0,39075806246746,[(37, -1444952885116),(7, 11047114884)],[39,47,55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,372285336163,0,12241997353141,[(39, 26833808893605),(15, 13808893605)],[47,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,10011047114884,0,70435806246746,[(37, -18532952885116),(21, 11047114884)],[53,55,63,117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,10372285336163,0,72241997353141,[(53, -1806191106395),(39, -23166191106395),(23, 13808893605)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5005523557442,0,40041426680815,[(55, 32200570672326),(47, -27799429327674),(31, 16570672326)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,10011047114884,0,70435806246746,[(21, 11047114884)],[85,87,95,117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,10372285336163,0,72241997353141,[(85, -1806191106395),(23, 13808893605)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5005523557442,0,40041426680815,[(87, 32200570672326),(31, 16570672326)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨20,10008285336163,0,70421997353141,[(85, 13808893605),(53, 13808893605)],[117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,10369523557442,0,77589426680815,[(117, -2167429327674),(87, 16570672326),(55, 16570672326)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5002761778721,0,40022094229768,[(119, 37567332451047),(95, 19332451047),(63, 19332451047)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 117 (default : Site)) (HAppend.hAppend [⟨23,5005523557442,0,40405426680815,[(117, 30016570672326)],[245,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,5366761778721,0,42934094229768,[(245, -2528667548953),(119, 35019332451047)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 42934094229768),(127, 40022094229768)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,245,247]⟩
def initial : Sparse.Cells := [(25, 81, 389314598836933),(24, 21, -643080490237775),(23, 3, -93324924529966),(22, 60, -2270546543536500),(21, 18, -1172517547179796),(20, 3, -183374636546944),(19, 14, -560777647806508),(18, 5, -318357727578240),(17, 1, -59593354409253),(16, 28, -1214275295613016),(15, 10, -664531455156480),(14, 2, -123822708818506),(13, 9, -218131909640832),(12, 4, -187473417637012),(11, 1, -45696401524137),(10, 9, -403571909640832),(9, 4, -257013417637012),(8, 1, -59604401524137),(7, 5, -138062772046265),(6, 2, -59208803048274),(5, 3, -140365204572411),(4, 1, -45704686860300),(3, 2, -91409373720600),(2, 1, -44982210417742),(1, 1, -44982210417742),(0, 1, -44984972196463)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,38,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨11,20,[]⟩]
def batchB004 : List Choice := [⟨15,6,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨245,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08330

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08330

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08330

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08330

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08330

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08330

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08330

namespace NOTTKernel.R08330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,117],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08330
