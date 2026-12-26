import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054883839439,[],[[7837726779470000,7,4,5],[46081136610260000,7,5,6],[2042098942807000000000,5,6,7],[2566014718219000000,27,8688],[68604799300000000,1,0],[68604799300000000,1,1],[68604799300000000,1,2],[68604799300000000,1,3],[68604799300000000,1,4],[68604799300000000,1,5],[68604799300000000,1,6],[68604799300000000,1,7]]⟩
def wire : List Int := (([8,6,-20818848247232,26,0,0,0,2620898557657,-15396088309314,0,1,1,0,2614038077727,-15396088309314,1,0,6860479930,2,1,1,2614038077727,0,1,0,6860479930,3,2,1,2607177597797,0,2,2,13720959860,1,13720959860,5,2,1,2607177597797,-15396088309314,1,1,13720959860,7,3,1,5982569410227] ++ ([0,2,5,-10126175437290,3,-10126175437290,9,2,1,2607177597797,-15396088309314,1,1,13720959860,11,3,1,2600317117867,0,2,9,20581439790,3,20581439790,13,3,1,2600317117867,-15396088309314,2,9,20581439790,5,20581439790,15,4,1,5975708930297,0,3,13,-13501567249720,11,-13501567249720,7,27441919720,23,4] ++ [1,4997129553247,0,1,7,3941759427920,31,5,1,4990269073317,0,2,23,34302399650,15,4927199284900,39,4,1,1006021296770,0,1,7,19906192453828,47,5,1,999160816840,0,2,39,34302399650,15,24882740567285,55,5,1,20581439790,0,2,39,4927199284900,23,24882740567285,63,6,1,13720959860])) ++ ([0,3,55,41162879580,47,5912639141880,31,29859288680742,71,4,1,6499624705709,0,1,7,-2068221181928,79,5,1,6492764225779,0,2,71,34302399650,15,-2585276477410,87,5,1,5514184848729,0,2,71,4927199284900,23,-2585276477410,95,6,1,5507324368799,0,3,87,41162879580,79,5912639141880,31,-3102331772892] ++ ([103,5,1,1523076592252,0,2,71,24882740567285,39,-2585276477410,111,6,1,1516216112322,0,3,103,41162879580,79,29859288680742,47,-3102331772892,119,6,1,537636735272,0,3,103,5912639141880,87,29859288680742,55,-3102331772892,127,7,1,530776255342,0,4,119,48023359510,111,6898078998860,95,34835836794199,63,-3619387068374] ++ [223,7,1,4976548113457,0,1,95,3715433787394,255,8,1,0,0,2,223,39812384907656,127,4246210042736])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255],26,255,-20818848247232,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2620898557657,-15396088309314,15395783595170,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,2614038077727,-15396088309314,15388923115240,[(0, 6860479930)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] [⟨2,2614038077727,0,15388923115240,[(0, 6860479930)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,2607177597797,0,15375202155380,[(2, 13720959860),(1, 13720959860)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2607177597797,-15396088309314,15375202155380,[(1, 13720959860)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5982569410227,0,25501377592670,[(5, -10126175437290),(3, -10126175437290)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2607177597797,-15396088309314,17941216873597,[(1, 13720959860)],[9,11,13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2600317117867,0,17920635433807,[(9, 20581439790),(3, 20581439790)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2600317117867,-15396088309314,17920635433807,[(9, 20581439790),(5, 20581439790)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5975708930297,0,31422202683527,[(13, -13501567249720),(11, -13501567249720),(7, 27441919720)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4997129553247,0,25550726421227,[(7, 3941759427920)],[23,31,55,63,87,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4990269073317,0,30486111655104,[(23, 34302399650),(15, 4927199284900)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1006021296770,0,5595185138842,[(7, 19906192453828)],[39,47,55,63,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,999160816840,0,6539462116242,[(39, 34302399650),(15, 24882740567285)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,20581439790,0,667985853942,[(39, 4927199284900),(23, 24882740567285)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,13720959860,0,626822974362,[(55, 41162879580),(47, 5912639141880),(31, 29859288680742)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6499624705709,0,35089613111411,[(7, -2068221181928)],[71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6492764225779,0,41003577722338,[(71, 34302399650),(15, -2585276477410)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,5514184848729,0,34153522082988,[(71, 4927199284900),(23, -2585276477410)],[87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5507324368799,0,39082046836935,[(87, 41162879580),(79, 5912639141880),(31, -3102331772892)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1523076592252,0,10206872544126,[(71, 24882740567285),(39, -2585276477410)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,1516216112322,0,11144289041596,[(103, 41162879580),(79, 29859288680742),(47, -3102331772892)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,537636735272,0,4294233402246,[(103, 5912639141880),(87, 29859288680742),(55, -3102331772892)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,530776255342,0,4246210042736,[(119, 48023359510),(111, 6898078998860),(95, 34835836794199),(63, -3619387068374)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,4976548113457,0,39812384907656,[(95, 3715433787394)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 39812384907656),(127, 4246210042736)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(25, 130, 705053616536982),(24, 28, -726867135920954),(23, 102, -115939449315504),(22, 18, -66596019659226),(21, 28, -252188584778821),(20, 6, -65140347383067),(19, 28, -830899281967986),(18, 6, -172900270307946),(17, 11, -383644558962206),(16, 3, -98977990279980),(15, 28, -34326787671831),(14, 6, -24572978266593),(13, 11, -97977181697378),(12, 3, -33054749372712),(11, 11, -305514811034182),(10, 3, -80948048450436),(9, 8, -264087264061896),(8, 2, -72347547353932),(7, 3, -62333056102956),(6, 1, -36194355116756),(5, 3, -92773326734196),(4, 1, -36194355116756),(3, 2, -41596533614884),(2, 1, -20811987767302),(1, 1, -36208076076616),(0, 1, -36214936556546)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,22,[]⟩,⟨7,10,[]⟩,⟨9,10,[]⟩,⟨11,1,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨39,20,[]⟩,⟨47,4,[]⟩,⟨55,5,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R05663

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05663

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05663

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05663

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05663

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05663

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R05663

namespace NOTTKernel.R05663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05663
