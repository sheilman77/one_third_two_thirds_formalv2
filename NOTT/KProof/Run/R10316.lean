import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019166057272,[],[[105887154582600000,3,6,7,6],[45104969212230000,7,7,8],[443063153295200000,6,8],[21295619190000000,1,0],[21295619190000000,1,1],[21295619190000000,1,2],[21295619190000000,1,3],[21295619190000000,1,4],[21295619190000000,1,5],[21295619190000000,1,6],[21295619190000000,1,7],[21295619190000000,1,8]]⟩
def wire : List Int := (([9,7,-43708424213632,30,0,0,0,4449797590220,0,0,1,1,0,4447668028301,0,1,0,2129561919,2,1,0,4447668028301,0,1,0,2129561919,3,2,1,5978671208717,0,2,2,-3062006360832,1,-3062006360832,5,2,1,4445538466382,0,1,1,4259123838,7,3,1,5976541646798] ++ ([0,2,5,-4593009541248,3,6388685757,15,4,1,6072887138641,0,1,7,-385381967372,23,4,1,5974412084879,0,1,7,8518247676,31,5,1,6070757576722,0,2,23,-481727459215,15,10647809595,47,5,1,6070757576722,0,1,15,10647809595,63,6,1,6068628014803,0,2,47,12777371514] ++ [31,12777371514,79,5,1,4913410977135,0,1,15,5797380807530,95,6,1,4911281415216,0,2,79,12777371514,31,6956856969036,111,6,1,4911281415216,0,2,79,12777371514,47,6956856969036,127,7,1,4909151853297,0,3,111,14906933433,95,14906933433,63,8116333130542,191,7,1,1493789067718,0,1])) ++ (([63,32023872629595,255,8,1,334312906212,0,2,191,9275809292048,127,36598711576680,259,3,1,5644358302505,0,1,3,1002938718636,263,4,1,5642228740586,0,2,259,8518247676,7,1337251624848,271,5,1,5738574232429,0,2,263,-481727459215,15,1671564531060,279,5,1,5640099178667,0,2,263,10647809595] ++ [23,1671564531060,287,6,1,5736444670510,0,3,279,-578072951058,271,12777371514,31,2005877437272,303,6,1,5736444670510,0,2,271,12777371514,47,2005877437272,319,7,1,5734315108591,0,3,303,14906933433,287,14906933433,63,2340190343484,335,6,1,4579098070923,0,2,271,6956856969036,79,2005877437272,351,7]) ++ ([1,4576968509004,0,3,335,14906933433,287,8116333130542,95,2340190343484,367,7,1,4576968509004,0,3,335,14906933433,303,8116333130542,111,2340190343484,383,8,1,4574838947085,0,4,367,17036495352,351,17036495352,319,9275809292048,127,2674503249696,447,8,1,1159476161506,0,2,319,36598711576680,191,2674503249696,511,9] ++ [1,0,0,3,447,10435285453554,383,41173550523765,255,3008816155908])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511],30,511,-43708424213632,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4449797590220,0,39261445382035,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,4447668028301,0,39259315820116,[(0, 2129561919)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,4447668028301,0,40792448562451,[(0, 2129561919)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5978671208717,0,43854454923283,[(2, -3062006360832),(1, -3062006360832)],[3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4445538466382,0,39255056696278,[(1, 4259123838)],[5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5976541646798,0,43848066237526,[(5, -4593009541248),(3, 6388685757)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6072887138641,0,44331923258660,[(7, -385381967372)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5974412084879,0,43839547989850,[(7, 8518247676)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6070757576722,0,44321275449065,[(23, -481727459215),(15, 10647809595)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6070757576722,0,44321275449065,[(15, 10647809595)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6068628014803,0,44308498077551,[(47, 12777371514),(31, 12777371514)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,4913410977135,0,39635212037535,[(15, 5797380807530)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4911281415216,0,39622434666021,[(79, 12777371514),(31, 6956856969036)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4911281415216,0,39622434666021,[(79, 12777371514),(47, 6956856969036)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4909151853297,0,39607527732588,[(111, 14906933433),(95, 14906933433),(63, 8116333130542)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1493789067718,0,12284625447956,[(63, 32023872629595)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,334312906212,0,3008816155908,[(191, 9275809292048),(127, 36598711576680)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5644358302505,0,46489997069880,[(3, 1002938718636)],[259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,5642228740586,0,46481478822204,[(259, 8518247676),(7, 1337251624848)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5738574232429,0,47061681335181,[(263, -481727459215),(15, 1671564531060)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5640099178667,0,46470831012609,[(263, 10647809595),(23, 1671564531060)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5736444670510,0,47048903963667,[(279, -578072951058),(271, 12777371514),(31, 2005877437272)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5736444670510,0,47048903963667,[(271, 12777371514),(47, 2005877437272)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,5734315108591,0,47033997030234,[(303, 14906933433),(287, 14906933433),(63, 2340190343484)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4579098070923,0,41205493952550,[(271, 6956856969036),(79, 2005877437272)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,4576968509004,0,41190587019117,[(335, 14906933433),(287, 8116333130542),(95, 2340190343484)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4576968509004,0,41190587019117,[(335, 14906933433),(303, 8116333130542),(111, 2340190343484)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4574838947085,0,41173550523765,[(367, 17036495352),(351, 17036495352),(319, 9275809292048),(127, 2674503249696)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,1159476161506,0,10435285453554,[(319, 36598711576680),(191, 2674503249696)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 10435285453554),(383, 41173550523765),(255, 3008816155908)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(29, 220, 421656757109053),(28, 51, -507951980076643),(27, 136, -5149200140619124),(26, 28, -1084245390198861),(25, 42, -1618204715115756),(24, 11, -433600147406452),(23, 42, -1928373603805072),(22, 11, -506512983180433),(21, 22, -1014404617113534),(20, 8, -366046185279137),(19, 8, -369689762268331),(18, 5, -229320802940621),(17, 2, -91530724587818),(16, 33, -152284484703438),(15, 9, -140794791739395),(14, 24, -973341054432795),(13, 6, -247617042376605),(12, 9, -369984968826813),(11, 3, -125582873202225),(10, 9, -429009645405750),(9, 3, -142943072196030),(8, 6, -286181569553346),(7, 3, -141793314979671),(6, 3, -142975015624815),(5, 3, -141818869722699),(4, 1, -43702035527875),(3, 2, -93536602025090),(2, 1, -43706294651713),(1, 1, -43706294651713),(0, 1, -43708424213632)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,6,[2,3,4,5]⟩,⟨255,4,[1,2,3]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10316

namespace NOTTKernel.R10316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10316

namespace NOTTKernel.R10316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10316

namespace NOTTKernel.R10316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10316

namespace NOTTKernel.R10316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10316

namespace NOTTKernel.R10316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10316

namespace NOTTKernel.R10316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10316
