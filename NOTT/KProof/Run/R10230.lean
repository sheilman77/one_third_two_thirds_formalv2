import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090790275159,[],[[49455911782660000,7,5,6],[2271162896823000000000,5,6,8],[5440882173450000,32,7,20000,171607,9245,3],[13372141407210000000,32,8,200,1849,9245,3],[100878083510000000,1,0],[100878083510000000,1,1],[100878083510000000,1,2],[100878083510000000,1,3],[100878083510000000,1,4],[100878083510000000,1,5],[100878083510000000,1,6],[100878083510000000,1,7],[100878083510000000,1,8]]⟩
def wire : List Int := (([9,7,-23558418745701,26,0,0,0,2874036200069,0,0,1,1,0,2863948391718,0,1,0,10087808351,2,1,0,2863948391718,0,1,0,10087808351,3,2,1,2853860583367,0,2,2,20175616702,1,20175616702,5,2,1,2853860583367,0,1,1,20175616702,7,3,1,6344162359198] ++ ([0,2,5,-10470905327493,3,-10470905327493,15,4,1,6334074550847,0,1,7,40351233404,23,4,1,6334074550847,0,1,7,40351233404,31,5,1,6323986742496,0,2,23,50439041755,15,50439041755,47,5,1,149168876872,0,1,15,30924528369875,63,6,1,139081068521,0,2,47,60526850106] ++ [31,37109434043850,71,4,1,6737339935467,0,1,7,-1572710305076,79,5,1,6727252127116,0,2,71,50439041755,15,-1965887881345,87,5,1,6727252127116,0,2,71,50439041755,23,-1965887881345,95,6,1,6717164318765,0,3,87,60526850106,79,60526850106,31,-2359065457614,111,6,1,542346453141,0,2])) ++ ([79,37109434043850,47,-2359065457614,127,7,1,532258644790,0,3,111,70614658457,95,43294339717825,63,-2752243033883,191,7,1,20175616701,0,1,63,832338162740,255,8,1,413353192970,0,2,191,-3145420610152,127,951243614560,327,5,1,6323986742497,0,1,71,2066765964850,335,6,1,6313898934146,0,2] ++ ([327,60526850106,79,2480119157820,343,6,1,6313898934146,0,2,327,60526850106,87,2480119157820,351,7,1,6303811125795,0,3,343,70614658457,335,70614658457,95,2893472350790,367,7,1,128993260171,0,2,335,43294339717825,111,2893472350790,383,8,1,118905451820,0,3,367,80702466808,351,49479245391800,127,3306825543760] ++ [511,9,1,0,0,2,383,1070149066380,255,3720178736730])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511],26,511,-23558418745701,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2874036200069,0,21991860840263,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (HAppend.hAppend [⟨1,2863948391718,0,21981773031912,[(0, 10087808351)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] [⟨2,2863948391718,0,21981773031912,[(0, 10087808351)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩])) (HAppend.hAppend [⟨3,2853860583367,0,21961597415210,[(2, 20175616702),(1, 20175616702)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2853860583367,0,21961597415210,[(1, 20175616702)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6344162359198,0,32432502742703,[(5, -10470905327493),(3, -10470905327493)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6334074550847,0,32392151509299,[(7, 40351233404)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6334074550847,0,38566969374923,[(7, 40351233404)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6323986742496,0,38516530333168,[(23, 50439041755),(15, 50439041755)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,149168876872,0,1467623139424,[(15, 30924528369875)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,139081068521,0,1407096289318,[(47, 60526850106),(31, 37109434043850)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6737339935467,0,41204196969583,[(7, -1572710305076)],[71,79,87,95,111,127,255,327,335,343,351,367,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,6727252127116,0,41153757927828,[(71, 50439041755),(15, -1965887881345)],[79,95,111,127,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6727252127116,0,47731841178071,[(71, 50439041755),(23, -1965887881345)],[87,95,127,255,343,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6717164318765,0,47671314327965,[(87, 60526850106),(79, 60526850106),(31, -2359065457614)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,542346453141,0,4044323883978,[(79, 37109434043850),(47, -2359065457614)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,532258644790,0,4376974610140,[(111, 70614658457),(95, 43294339717825),(63, -2752243033883)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,20175616701,0,574758126578,[(63, 832338162740)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨18,413353192970,0,3720178736730,[(191, -3145420610152),(127, 951243614560)],[255,511]⟩] (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨19,6323986742497,0,44505718101119,[(71, 2066765964850)],[327,335,343,351,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6313898934146,0,44445191251013,[(327, 60526850106),(79, 2480119157820)],[335,351,367,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,6313898934146,0,50620009116637,[(327, 60526850106),(87, 2480119157820)],[343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6303811125795,0,50549394458180,[(343, 70614658457),(335, 70614658457),(95, 2893472350790)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,128993260171,0,1150851533188,[(335, 43294339717825),(111, 2893472350790)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,118905451820,0,1070149066380,[(367, 80702466808),(351, 49479245391800),(127, 3306825543760)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 1070149066380),(255, 3720178736730)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383]⟩
def initial : Sparse.Cells := [(25, 135, 1329514443542970),(24, 90, 930044648789100),(23, 18, 108038878660080),(22, 36, -1191780716042112),(21, 9, -299790507090495),(20, 9, -299790507090495),(19, 3, -100515014965101),(18, 45, 135748335626820),(17, 9, 17777062905600),(16, 36, 112035288088428),(15, 9, -7860922866960),(14, 18, -645553268027568),(13, 6, -214337787622632),(12, 6, -214337787622632),(11, 3, -106715312859651),(10, 9, 10286019440940),(9, 3, -9102543134586),(8, 6, -203449622237892),(7, 3, -101876128244211),(6, 3, -101876128244211),(5, 3, -101997181944423),(4, 1, -23528155320648),(3, 2, -47056310641296),(2, 1, -23548330937350),(1, 1, -23548330937350),(0, 1, -23558418745701)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10230

namespace NOTTKernel.R10230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10230

namespace NOTTKernel.R10230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10230

namespace NOTTKernel.R10230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10230

namespace NOTTKernel.R10230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10230

namespace NOTTKernel.R10230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10230

namespace NOTTKernel.R10230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10230
