import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003322148994,[],[[801583754319000000,0,1,2],[47773925189400000,0,6,7],[29675903590350000,2,1,2],[392172601100000,3,6,7,6],[4748524456410000,7,7,8],[43413096145700000,6,8],[3691276660000000,1,0],[3691276660000000,1,1],[3691276660000000,1,2],[3691276660000000,1,3],[3691276660000000,1,4],[3691276660000000,1,5],[3691276660000000,1,6],[3691276660000000,1,7],[3691276660000000,1,8]]⟩
def wire : List Int := (([9,7,-6843216701945,31,0,0,0,437453110449,0,0,1,1,0,437083982783,0,1,0,369127666,2,1,0,-156434089024,0,1,0,593887199473,3,2,1,1595538090,0,2,2,-316059254228,1,870976889386,5,2,1,1030232926924,0,1,1,6829539654908,7,3,1,594744482231] ++ ([0,2,5,1306465334079,3,-1779446832423,15,4,1,594740075085,0,1,7,17628584,21,3,1,1029863799258,0,1,5,1107382998,23,4,1,594375354565,0,2,21,1741953778772,7,1476510664,31,5,1,594370947419,0,2,23,22035730,15,1845638330,47,5,1,594370947419,0,1] ++ [15,1845638330,63,6,1,594001819753,0,2,47,2214765996,31,2214765996,79,5,1,590084500889,0,1,15,23277870980,95,6,1,589715373223,0,2,79,2214765996,31,27933445176,111,6,1,589715373223,0,2,79,2214765996,47,27933445176,127,7,1,589346245557,0,3,111,2583893662])) ++ (([95,2583893662,63,32589019372,191,7,1,4677397093,0,1,63,4603010210514,255,8,1,21822897,0,2,191,37244593568,127,4714595381280,259,3,1,1573715193,0,1,3,65468691,263,4,1,594722659334,0,2,259,-2372595776564,7,87291588,271,5,1,594718252188,0,2,263,22035730] ++ [15,109114485,279,5,1,594353531668,0,2,263,1845638330,23,109114485,287,6,1,594349124522,0,3,279,26442876,271,2214765996,31,130937382,303,6,1,594349124522,0,2,271,2214765996,47,130937382,319,7,1,593979996856,0,3,303,2583893662,287,2583893662,63,152760279,335,6]) ++ ([1,590062677992,0,2,271,27933445176,79,130937382,351,7,1,589693550326,0,3,335,2583893662,287,32589019372,95,152760279,367,7,1,589693550326,0,3,335,2583893662,303,32589019372,111,152760279,383,8,1,589324422660,0,4,367,2953021328,351,2953021328,319,37244593568,127,174583176,447,8] ++ [1,4655574196,0,2,319,5192334633174,191,174583176,511,9,1,0,0,3,447,41900167764,383,5303919803940,255,196406073])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511],31,511,-6843216701945,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,437453110449,0,3142545635367,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,437083982783,0,3735694579508,[(0, 369127666)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,-156434089024,0,2548658435894,[(0, 593887199473)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1595538090,0,2864717690122,[(2, -316059254228),(1, 870976889386)],[3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1030232926924,0,5950629856624,[(1, 6829539654908)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,594744482231,0,4644164522545,[(5, 1306465334079),(3, -1779446832423)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,594740075085,0,4644511614481,[(7, 17628584)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,1029863799258,0,6384641790653,[(5, 1107382998)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,594375354565,0,4642688011881,[(21, 1741953778772),(7, 1476510664)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,594370947419,0,4642665976151,[(23, 22035730),(15, 1845638330)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,594370947419,0,4642665976151,[(15, 1845638330)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,594001819753,0,4640451210155,[(47, 2214765996),(31, 2214765996)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,590084500889,0,4719590447011,[(15, 23277870980)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,589715373223,0,4717375681015,[(79, 2214765996),(31, 27933445176)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,589715373223,0,4717375681015,[(79, 2214765996),(47, 27933445176)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,589346245557,0,4714791787353,[(111, 2583893662),(95, 2583893662),(63, 32589019372)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4677397093,0,37440999641,[(63, 4603010210514)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,21822897,0,196406073,[(191, 37244593568),(127, 4714595381280)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1573715193,0,2866094999242,[(3, 65468691)],[259,263,271,279,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,594722659334,0,5238690775806,[(259, -2372595776564),(7, 87291588)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,594718252188,0,5239033460596,[(263, 22035730),(15, 109114485)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,594353531668,0,5236845137476,[(263, 1845638330),(23, 109114485)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,594349124522,0,5236818694600,[(279, 26442876),(271, 2214765996),(31, 130937382)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,594349124522,0,5236818694600,[(271, 2214765996),(47, 130937382)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,593979996856,0,5234234800938,[(303, 2583893662),(287, 2583893662),(63, 152760279)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,590062677992,0,5309456718930,[(271, 27933445176),(79, 130937382)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,589693550326,0,5306872825268,[(335, 2583893662),(287, 32589019372),(95, 152760279)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,589693550326,0,5306872825268,[(335, 2583893662),(303, 32589019372),(111, 152760279)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,589324422660,0,5303919803940,[(367, 2953021328),(351, 2953021328),(319, 37244593568),(127, 174583176)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,4655574196,0,41900167764,[(319, 5192334633174),(191, 174583176)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 41900167764),(383, 5303919803940),(255, 196406073)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(30, 235, 79968415460810),(29, 55, 12950219118640),(28, 144, -711287186029634),(27, 28, -152115913932184),(26, 45, -222860801814012),(25, 11, -61396807977665),(24, 45, -224095298414652),(23, 11, -61666854109055),(22, 24, -119879019290119),(21, 9, -45144202142056),(20, 8, -46887559158180),(19, 5, -32085053874306),(18, 2, -12537128504211),(17, 36, 12229350758796),(16, 10, 3388713208702),(15, 26, -114111288298866),(14, 6, -29440070450512),(13, 10, -42397061444228),(12, 3, -14733109193039),(11, 10, -42641388896438),(10, 3, -14797405890989),(9, 7, -27866130665409),(8, 4, -13068812917340),(7, 1, -12200536373),(6, 3, -14802942805979),(5, 3, -14802995691731),(4, 1, -13307919371),(3, 2, -12537259441593),(2, 1, -6249329502472),(1, 1, -6842847574279),(0, 1, -6843216701945)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,10,[]⟩,⟨263,3,[]⟩,⟨271,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10102

namespace NOTTKernel.R10102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10102

namespace NOTTKernel.R10102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10102

namespace NOTTKernel.R10102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10102

namespace NOTTKernel.R10102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10102

namespace NOTTKernel.R10102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10102

namespace NOTTKernel.R10102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10102
