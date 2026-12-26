import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,53],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010351287520,[],[[326596413599100000,0,3,4],[159400763355100000,4,3,4],[25429575532780000,7,4,5],[554070348420000000,1,6],[15411884205890000000,1,7],[1003063043629000000000,5,5,7],[12939109400000000,1,0],[12939109400000000,1,1],[12939109400000000,1,2],[12939109400000000,1,3],[12939109400000000,1,4],[12939109400000000,1,5]]⟩
def wire : List Int := (([8,7,-14549213235631,30,0,0,0,1604358921068,0,0,1,1,0,1603065010128,0,1,0,1293910940,2,1,0,1603065010128,0,1,0,1293910940,3,2,1,1717814854911,0,2,2,-229499689566,1,-229499689566,5,2,1,3352929998408,0,1,1,-3499729976560,7,3,1,3467679843191] ++ ([0,2,5,-344249534349,3,-5249594964840,11,3,1,6469554698,0,1,3,5134035900639,15,4,1,1756334542978,0,2,11,-6999459953120,7,6845381200852,21,3,1,1654590312152,0,1,5,8360983194759,23,4,1,1769340156935,0,2,21,-458999379132,7,10059322881015,31,5,1,57994856722,0,2] ++ [23,8556726501065,15,8491698431280,37,3,1,3888467553488,0,1,5,-1606612665240,39,4,1,4003217398271,0,2,37,-458999379132,7,-2142150220320,47,5,1,2291872098058,0,2,39,8556726501065,15,-2677687775400,53,4,1,2190127867232,0,2,37,10059322881015,21,-2142150220320,55,5,1,2304877712015,0,3])) ++ (([53,-573749223915,39,11757662567271,23,-2677687775400,63,6,1,593532411802,0,3,55,10268071801278,47,10190038117536,31,-3213225330480,71,4,1,3412272808349,0,1,7,221628139368,79,5,1,1700927508136,0,2,71,8556726501065,15,277035174210,87,5,1,1713933122093,0,2,71,11757662567271,23,277035174210,95,6] ++ [1,2587821880,0,3,87,10268071801278,79,10190038117536,31,332442209052,103,5,1,3947810363429,0,2,71,-2677687775400,39,277035174210,111,6,1,2236465063216,0,3,103,10268071801278,79,-3213225330480,47,332442209052,119,6,1,2249470677173,0,3,103,13456002253527,87,-3213225330480,55,332442209052,127,7,1,538125376960]) ++ ([0,4,119,11979417101491,111,11888377803792,95,-3748762885560,63,387849243894,181,5,1,1652002490272,0,1,53,2690626884800,183,6,1,1766752335055,0,2,181,-688499068698,55,3228752261760,191,7,1,55407034842,0,2,183,11979417101491,63,3766877638720,247,7,1,1711345300213,0,2,183,387849243894,119,3766877638720] ++ [255,8,1,0,0,3,247,13690762401704,191,443256278736,127,4305003015680])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,181,183,191,247,255],30,255,-14549213235631,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1604358921068,0,7286750939345,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,181,183,191,247,255]⟩] (HAppend.hAppend [⟨1,1603065010128,0,7285457028405,[(0, 1293910940)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,181,183,191,247,255]⟩] [⟨2,1603065010128,0,7285457028405,[(0, 1293910940)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1717814854911,0,7514956717971,[(2, -229499689566),(1, -229499689566)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3352929998408,0,15881512436955,[(1, -3499729976560)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,181,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3467679843191,0,16225761971304,[(5, -344249534349),(3, -5249594964840)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6469554698,0,2380920817332,[(3, 5134035900639)],[11,15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1756334542978,0,9380380770452,[(11, -6999459953120),(7, 6845381200852)],[15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1654590312152,0,8986409461105,[(5, 8360983194759)],[21,23,31,53,55,63,87,95,119,127,181,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1769340156935,0,9445408840237,[(21, -458999379132),(7, 10059322881015)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,57994856722,0,888682339172,[(23, 8556726501065),(15, 8491698431280)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,3888467553488,0,22497899156925,[(5, -1606612665240)],[37,39,47,53,55,63,103,111,119,127,181,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4003217398271,0,22956898536057,[(37, -458999379132),(7, -2142150220320)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2291872098058,0,14400172034992,[(39, 8556726501065),(15, -2677687775400)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2190127867232,0,13904456494819,[(37, 10059322881015),(21, -2142150220320)],[53,55,63,119,127,181,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2304877712015,0,14478205718734,[(53, -573749223915),(39, 11757662567271),(23, -2677687775400)],[55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,593532411802,0,4210133917456,[(55, 10268071801278),(47, 10190038117536),(31, -3213225330480)],[63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3412272808349,0,19303004748721,[(7, 221628139368)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,1700927508136,0,10746278247656,[(71, 8556726501065),(15, 277035174210)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1713933122093,0,10824311931398,[(71, 11757662567271),(23, 277035174210)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2587821880,0,556240130120,[(87, 10268071801278),(79, 10190038117536),(31, 332442209052)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3947810363429,0,26461452620750,[(71, -2677687775400),(39, 277035174210)],[103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2236465063216,0,16193380819472,[(103, 10268071801278),(79, -3213225330480),(47, 332442209052)],[111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2249470677173,0,16284420117171,[(103, 13456002253527),(87, -3213225330480),(55, 332442209052)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,538125376960,0,4305003015680,[(119, 11979417101491),(111, 11888377803792),(95, -3748762885560),(63, 387849243894)],[127,255]⟩] (List.replicate 53 (default : Site))) (HAppend.hAppend [⟨25,1652002490272,0,11734174311529,[(53, 2690626884800)],[181,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1766752335055,0,12422673380227,[(181, -688499068698),(55, 3228752261760)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,55407034842,0,443256278736,[(183, 11979417101491),(63, 3766877638720)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨28,1711345300213,0,13690762401704,[(183, 387849243894),(119, 3766877638720)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 13690762401704),(191, 443256278736),(127, 4305003015680)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,181,183,191,247]⟩
def initial : Sparse.Cells := [(29, 176, 500318233007895),(28, 36, -243855238032232),(27, 40, 41998064978826),(26, 12, -94782594291868),(25, 2, -16042501642688),(24, 100, -238922593117483),(23, 24, -244131897996372),(22, 24, -337792721282843),(21, 7, -149691603805427),(20, 24, -38269601309294),(19, 7, -59813537613410),(18, 8, -101921156326159),(17, 3, -57781042375690),(16, 28, -112444919831358),(15, 10, -109650617129384),(14, 2, -21423755412288),(13, 9, -135342640997831),(12, 4, -84985638800377),(11, 1, -19654261966491),(10, 9, -32923694800427),(9, 4, -38413623636373),(8, 1, -9686666106492),(7, 5, -71195469324714),(6, 2, -19286766227236),(5, 3, -58445926793794),(4, 1, -18047649301251),(3, 2, -29554838028514),(2, 1, -14547919324691),(1, 1, -14547919324691),(0, 1, -14549213235631)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩]
def hB003P00000_1 : List Nat := [1,20,21,22,28,29,30,34,35,36,37,41,42,43,49,51,59,72,73,74,75,81,82,83,87,88,89,93,94,95]
def batchB003 : List Choice := [⟨11,103,(HAppend.hAppend hB003P00000_1 [])⟩]
def batchB004 : List Choice := [⟨15,17,[8]⟩,⟨21,5,[]⟩,⟨23,6,[]⟩,⟨31,6,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 11, 2592703095894140723269862281487752146370004661301028477389126275745913808801736373287159749140392262360381913745656001504537361100115040007854490405277254808904721635234605444246349564997718348838025080956912017023472873291062202538582862357261164397410663826984190244029323450733549818437198788886215632401002362917895128815188950939247262164588947599042157308632602124317)] 7 7012610131685705545739)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 6, 154480767289264989795169348601351196001018362670373715323650860305526660517186251144197571078761438936832033513961837495716392122813129271886286085127939879815135225298992405953096963836815984423878248575005)] 3 801306687),(Sparse.frame 127 [(2251799813685248, 11, 2592703095894140723269862281487752146370004661301028477389126275745913808801736373287159749140392262360381913745656001504537361100115040007854490405277254808904721635234605444246349564997718348838025080956912017023472873291062202538582862357261164397410663826984190244029323450733549818437198788886215632401002362917895128815188950939247262164588947599042157308632602124317)] 4 816375265327)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 103 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R08069

namespace NOTTKernel.R08069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,53],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08069
