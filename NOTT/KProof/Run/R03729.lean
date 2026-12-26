import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050898702776,[],[[48807671047580000,7,4,5],[2448281283310000000,1,6],[25707890043980000000,1,7],[2316340438207000000000,5,5,7],[63623378470000000,1,0],[63623378470000000,1,1],[63623378470000000,1,2],[63623378470000000,1,3],[63623378470000000,1,4],[63623378470000000,1,5]]⟩
def wire : List Int := (([8,2,-24668846454732,26,0,0,0,2853791159810,0,0,1,1,0,2847428821963,0,1,0,6362337847,2,1,1,6376883924058,0,1,0,-3523092764248,3,2,1,6370521586211,0,2,2,12724675694,1,-7046185528496,5,2,1,2841066484116,0,1,1,12724675694,7,3,1,6364159248364] ++ ([0,2,5,-10569278292744,3,19087013541,9,2,1,2841066484116,0,1,1,12724675694,11,3,1,6364159248364,0,2,9,-10569278292744,3,19087013541,13,3,1,2834704146269,0,2,9,19087013541,5,19087013541,15,4,1,6357796910517,0,3,13,-14092371056992,11,25449351388,7,25449351388,23,4] ++ [1,263915141872,0,1,7,24400976425968,31,5,1,257552804025,0,2,23,31811689235,15,30501220532460,34,2,1,6618607814555,0,1,2,-483447780994,35,3,1,6612245476708,0,2,34,19087013541,3,-725171671491,39,4,1,6605883138861,0,2,35,25449351388,7,-966895561988,43,4,1,6605883138861])) ++ ([0,2,35,25449351388,11,-966895561988,47,5,1,6599520801014,0,3,43,31811689235,39,31811689235,15,-1208619452485,55,5,1,505639032369,0,2,39,30501220532460,23,-1208619452485,63,6,1,499276694522,0,3,55,38174027082,47,36601464638952,31,-1450343342982,77,4,1,2589876017938,0,1,13,979312513324] ++ ([79,5,1,6112968782186,0,2,77,-17615463821240,15,1224140641655,95,6,1,12724675694,0,2,79,36601464638952,31,1468968769986,111,6,1,6354692672683,0,2,79,-1450343342982,47,1468968769986,127,7,1,254448566191,0,3,111,42701708745444,95,-1692067233479,63,1713796898317,191,7,1,244828128331,0,1] ++ [63,1781139963337,255,8,1,0,0,2,191,1958625026648,127,2035588529528])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,191,255],26,255,-24668846454732,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2853791159810,0,15695086902035,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,191,255]⟩] [⟨1,2847428821963,0,15688724564188,[(0, 6362337847)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,6376883924058,0,26277089870473,[(0, -3523092764248)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,6370521586211,0,26264365194779,[(2, 12724675694),(1, -7046185528496)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2841066484116,0,15675999888494,[(1, 12724675694)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6364159248364,0,26245278181238,[(5, -10569278292744),(3, 19087013541)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2841066484116,0,18240426555044,[(1, 12724675694)],[9,11,13,15,31,43,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6364159248364,0,32339159949883,[(9, -10569278292744),(3, 19087013541)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2834704146269,0,18221339541503,[(9, 19087013541),(5, 19087013541)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6357796910517,0,32313710598495,[(13, -14092371056992),(11, 25449351388),(7, 25449351388)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,263915141872,0,1844301755270,[(7, 24400976425968)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,257552804025,0,1812490066035,[(23, 31811689235),(15, 30501220532460)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,6618607814555,0,34323695914456,[(2, -483447780994)],[34,35,39,43,47,55,63,111,127,191,255]⟩] [⟨13,6612245476708,0,34304608900915,[(34, 19087013541),(3, -725171671491)],[35,39,43,47,55,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6605883138861,0,34279159549527,[(35, 25449351388),(7, -966895561988)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,6605883138861,0,40373041318172,[(35, 25449351388),(11, -966895561988)],[43,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6599520801014,0,40341229628937,[(43, 31811689235),(39, 31811689235),(15, -1208619452485)],[47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,505639032369,0,3777939017067,[(39, 30501220532460),(23, -1208619452485)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,499276694522,0,3739764989985,[(55, 38174027082),(47, 36601464638952),(31, -1450343342982)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,2589876017938,0,19329522113761,[(13, 979312513324)],[77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,6112968782186,0,36944985935001,[(77, -17615463821240),(15, 1224140641655)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,12724675694,0,343521296049,[(79, 36601464638952),(31, 1468968769986)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6354692672683,0,44737297274972,[(79, -1450343342982),(47, 1468968769986)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,254448566191,0,2035588529528,[(111, 42701708745444),(95, -1692067233479),(63, 1713796898317)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,244828128331,0,1958625026648,[(63, 1781139963337)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 1958625026648),(127, 2035588529528)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(25, 131, 644645029775144),(24, 40, 59607876923656),(23, 91, 321453595598520),(22, 30, -977788797111848),(21, 21, -3189612072749),(20, 10, -340171408989888),(19, 2, -47302719828652),(18, 40, -11637721609824),(17, 9, -30371967825713),(16, 20, -652493330091860),(15, 6, -187887614045402),(14, 6, -187887614045402),(13, 3, -89994527518082),(12, 1, -28675386999974),(11, 11, -45191505942227),(10, 3, -21865818617616),(9, 8, -267430886651996),(8, 2, -49261344855300),(7, 3, -95068747895520),(6, 1, -24649759441191),(5, 3, -95068747895520),(4, 1, -24649759441191),(3, 2, -59887884188667),(2, 1, -28191939218980),(1, 1, -24662484116885),(0, 1, -24668846454732)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,12,[]⟩,⟨7,9,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,30,[1,2]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03729

namespace NOTTKernel.R03729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03729

namespace NOTTKernel.R03729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03729

namespace NOTTKernel.R03729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03729

namespace NOTTKernel.R03729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03729

namespace NOTTKernel.R03729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03729

namespace NOTTKernel.R03729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03729
