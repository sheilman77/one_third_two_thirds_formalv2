import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028173199437,[],[[9096955821620000,7,4,5],[129582746200600000,4,5,6],[38972384779160000,7,6,7],[20952421819040000000,1,8],[1805126651505000000000,5,7,8],[31303554930000000,1,0],[31303554930000000,1,1],[31303554930000000,1,2],[31303554930000000,1,3],[31303554930000000,1,4],[31303554930000000,1,5],[31303554930000000,1,6],[31303554930000000,1,7]]⟩
def wire : List Int := (([9,7,-19748082697977,32,0,0,0,2120285025845,0,0,1,1,0,2117154670352,0,1,0,3130355493,2,1,0,2117154670352,0,1,0,3130355493,3,2,1,2114024314859,0,2,2,6260710986,1,6260710986,5,2,1,2434465391040,0,1,1,-634621441376,7,3,1,2431335035547] ++ ([0,2,5,9391066479,3,-951932162064,11,3,1,4884679234558,0,1,3,-8311964759097,15,4,1,5296326194481,0,2,11,-1646587839692,7,-11459964635736,21,3,1,1295534616439,0,1,5,3416792323803,23,4,1,1292404260946,0,2,21,12521421972,7,4555723098404,31,5,1,4157395419880,0,2] ++ [23,-14324955794670,15,5694653873005,37,3,1,1950866916469,0,1,5,1450795423713,39,4,1,1947736560976,0,2,37,12521421972,7,1934393898284,47,5,1,4812727719910,0,2,39,-14324955794670,15,2417992372855,53,4,1,811936141868,0,2,37,4555723098404,21,1934393898284,55,5,1,808805786375,0,3])) ++ (([53,15651777465,39,5694653873005,23,2417992372855,63,6,1,3673796945309,0,3,55,-17189946953604,47,6833584647606,31,2901590847426,79,5,1,1628789960158,0,1,15,18337681171615,95,6,1,489859185557,0,2,79,6833584647606,31,22005217405938,111,6,1,1145191485587,0,2,79,2901590847426,47,22005217405938,127,7] ++ [1,6260710986,0,3,111,7972515422207,95,3385189321997,63,25672753640261,139,4,1,5168534053971,0,1,11,-1135419277652,143,5,1,5580181013894,0,2,139,-2058234799615,15,-1419274097065,159,6,1,4441250239293,0,2,143,6833584647606,31,-1703128916478,175,6,1,5096582539323,0,2,143,2901590847426,47,-1703128916478]) ++ ([191,7,1,3957651764722,0,3,175,7972515422207,159,3385189321997,63,-1986983735891,207,6,1,1912644779571,0,2,143,22005217405938,79,-1703128916478,223,7,1,773714004970,0,3,207,7972515422207,159,25672753640261,95,-1986983735891,239,7,1,1429046305000,0,3,207,3385189321997,175,25672753640261,111,-1986983735891,255,8] ++ [1,290115530399,0,4,239,9111446196808,223,3868787796568,191,29340289874584,127,-2270838555304,495,8,1,1138930774601,0,1,239,2320924243192,511,9,1,0,0,2,495,10250376971409,255,2611039773591])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,495,511],32,511,-19748082697977,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2120285025845,0,13558354818613,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,495,511]⟩] (HAppend.hAppend [⟨1,2117154670352,0,13555224463120,[(0, 3130355493)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,495,511]⟩] [⟨2,2117154670352,0,14851051925125,[(0, 3130355493)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2114024314859,0,14844791214139,[(2, 6260710986),(1, 6260710986)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2434465391040,0,14189845904496,[(1, -634621441376)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2431335035547,0,15796723376203,[(5, 9391066479),(3, -951932162064)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,4884679234558,0,27250068519813,[(3, -8311964759097)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5296326194481,0,28896656359505,[(11, -1646587839692),(7, -11459964635736)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1295534616439,0,10773053580693,[(5, 3416792323803)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1292404260946,0,11241000277799,[(21, 12521421972),(7, 4555723098404)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4157395419880,0,25730607946222,[(23, -14324955794670),(15, 5694653873005)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1950866916469,0,13394382780813,[(5, 1450795423713)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1947736560976,0,14517661777949,[(37, 12521421972),(7, 1934393898284)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4812727719910,0,30317934046432,[(39, -14324955794670),(15, 2417992372855)],[47,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,811936141868,0,8838659682409,[(37, 4555723098404),(21, 1934393898284)],[53,55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,808805786375,0,8823007904944,[(53, 15651777465),(39, 5694653873005),(23, 2417992372855)],[55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3673796945309,0,26012954858548,[(55, -17189946953604),(47, 6833584647606),(31, 2901590847426)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1628789960158,0,10558975187890,[(15, 18337681171615)],[79,95,111,127,207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,489859185557,0,3725390540284,[(79, 6833584647606),(31, 22005217405938)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1145191485587,0,8312716640494,[(79, 2901590847426),(47, 22005217405938)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6260710986,0,340201218287,[(111, 7972515422207),(95, 3385189321997),(63, 25672753640261)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨21,5168534053971,0,34399325598689,[(11, -1135419277652)],[139,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5580181013894,0,36457560398304,[(139, -2058234799615),(15, -1419274097065)],[143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,4441250239293,0,32152581210420,[(143, 6833584647606),(31, -1703128916478)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5096582539323,0,37395239610660,[(143, 2901590847426),(47, -1703128916478)],[175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3957651764722,0,31951329648175,[(175, 7972515422207),(159, 3385189321997),(63, -1986983735891)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1912644779571,0,14452342992366,[(143, 22005217405938),(79, -1703128916478)],[207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,773714004970,0,6479827570159,[(207, 7972515422207),(159, 25672753640261),(95, -1986983735891)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1429046305000,0,11722485970399,[(207, 3385189321997),(175, 25672753640261),(111, -1986983735891)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,290115530399,0,2611039773591,[(239, 9111446196808),(223, 3868787796568),(191, 29340289874584),(127, -2270838555304)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 239 (default : Site)) [⟨30,1138930774601,0,10250376971409,[(239, 2320924243192)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(495, 10250376971409),(255, 2611039773591)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,495]⟩
def initial : Sparse.Cells := [(31, 242, 722017678293684),(30, 42, -244990641030978),(29, 200, 14284531807284),(28, 42, -342469459245042),(27, 42, -187811036437962),(26, 12, -143427333648372),(25, 60, -1557719574012520),(24, 16, -495728007944176),(23, 16, -441990759341716),(22, 7, -225110804093336),(21, 2, -58372151336494),(20, 56, -76135659597000),(19, 14, -126882675458160),(18, 14, -81009414456060),(17, 5, -63837406814212),(16, 28, -746088538028944),(15, 10, -136818580880352),(14, 2, -29401442823516),(13, 9, -275600179534520),(12, 4, -74864505547828),(11, 1, -18928778360147),(10, 9, -249386887533320),(9, 4, -65034521047378),(8, 1, -16962781460057),(7, 5, -155525812672287),(6, 2, -56101312781190),(5, 3, -61751430304505),(4, 1, -20379573783860),(3, 2, -39477383262996),(2, 1, -19744952342484),(1, 1, -19744952342484),(0, 1, -19748082697977)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,20,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,14,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨37,8,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,4,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩]
def batchB016 : List Choice := [⟨111,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R08203

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08203

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08203

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08203

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08203

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08203

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R08203

namespace NOTTKernel.R08203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08203
