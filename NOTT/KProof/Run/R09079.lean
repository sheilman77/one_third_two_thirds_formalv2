import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028506347568,[],[[232011464107900000,4,4,5],[38251324168270000,7,5,6],[327878972190000000,1,7],[19523236409900000000,1,8],[1875976147789000000000,5,6,8],[31673719520000000,1,0],[31673719520000000,1,1],[31673719520000000,1,2],[31673719520000000,1,3],[31673719520000000,1,4],[31673719520000000,1,5],[31673719520000000,1,6]]⟩
def wire : List Int := (([9,7,-18475171995713,27,0,0,0,2007283141870,0,0,1,1,0,2004115769918,0,1,0,3167371952,2,1,0,2004115769918,0,1,0,3167371952,3,2,1,2000948397966,0,2,2,6334743904,1,6334743904,5,2,1,4996565553829,0,1,1,-5984899567822,7,3,1,4993398181877] ++ ([0,2,5,9502115856,3,-8977349351733,11,3,1,1997781026014,0,1,3,9502115856,15,4,1,5159135155796,0,2,11,-12645416519128,7,-662947895676,21,3,1,2504379194928,0,1,5,7476559076703,23,4,1,2501211822976,0,2,21,12669487808,7,9968745435604,31,5,1,2666948796895,0,2] ++ [23,-828684869595,15,12460931794505,47,5,1,2531309000024,0,1,15,13139130778860,63,6,1,39122641123,0,2,47,14953118153406,31,15766956934632,69,3,1,5066578303126,0,1,5,-210038247891,71,4,1,5063410931174,0,2,69,12669487808,7,-280050997188,79,5,1,5229147905093,0,2,71,-828684869595])) ++ ([15,-350063746485,85,4,1,2574391944225,0,2,69,9968745435604,21,-280050997188,87,5,1,2571224572273,0,3,85,15836859760,71,12460931794505,23,-350063746485,95,6,1,2736961546192,0,3,87,-994421843514,79,14953118153406,31,-420076495782,111,6,1,2601321749321,0,2,79,15766956934632,47,-420076495782,127,7] ++ ([1,109135390420,0,3,111,17445304512307,95,18394783090404,63,-490089245079,175,6,1,2498521102805,0,1,47,196727383314,191,7,1,6334743904,0,2,175,17445304512307,63,229515280533,239,7,1,2568533852102,0,2,175,-490089245079,111,229515280533,255,8,1,76347493201,0,3,239,19937490871208,191,-560101994376] ++ [127,262303177752,383,8,1,32787897219,0,1,127,610779945608,511,9,1,0,0,2,383,295091074971,255,687127438809])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,383,511],27,511,-18475171995713,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2007283141870,0,15822377369816,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend [⟨1,2004115769918,0,15819209997864,[(0, 3167371952)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,383,511]⟩] [⟨2,2004115769918,0,15819209997864,[(0, 3167371952)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,383,511]⟩])) (HAppend.hAppend [⟨3,2000948397966,0,15812875253960,[(2, 6334743904),(1, 6334743904)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4996565553829,0,22784041354514,[(1, -5984899567822)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4993398181877,0,25263558225607,[(5, 9502115856),(3, -8977349351733)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,1997781026014,0,15803373138104,[(3, 9502115856)],[11,15,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5159135155796,0,28448789657232,[(11, -12645416519128),(7, -662947895676)],[15,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2504379194928,0,15307482277811,[(5, 7476559076703)],[21,23,31,63,85,87,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2501211822976,0,15294812790003,[(21, 12669487808),(7, 9968745435604)],[23,31,63,87,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2666948796895,0,16123497659598,[(23, -828684869595),(15, 12460931794505)],[31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2531309000024,0,15309658878372,[(15, 13139130778860)],[47,63,111,127,175,191,239,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,39122641123,0,356540724966,[(47, 14953118153406),(31, 15766956934632)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,5066578303126,0,28290814562833,[(5, -210038247891)],[69,71,79,85,87,95,111,127,239,255,383,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5063410931174,0,30767164061974,[(69, 12669487808),(7, -280050997188)],[71,79,87,95,111,127,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5229147905093,0,34118132467518,[(71, -828684869595),(15, -350063746485)],[79,95,111,127,239,255,383,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,2574391944225,0,18322069127229,[(69, 9968745435604),(21, -280050997188)],[85,87,95,127,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2571224572273,0,18306232267469,[(85, 15836859760),(71, 12460931794505),(23, -350063746485)],[87,95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,2736961546192,0,19300654110983,[(87, -994421843514),(79, 14953118153406),(31, -420076495782)],[95,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,2601321749321,0,18351175532886,[(79, 15766956934632),(47, -420076495782)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,109135390420,0,905871020579,[(111, 17445304512307),(95, 18394783090404),(63, -490089245079)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,2498521102805,0,17572329956740,[(47, 196727383314)],[175,191,239,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6334743904,0,127025444433,[(175, 17445304512307),(63, 229515280533)],[191,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2568533852102,0,20624618310017,[(175, -490089245079),(111, 229515280533)],[239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,76347493201,0,687127438809,[(239, 19937490871208),(191, -560101994376),(127, 262303177752)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,32787897219,0,295091074971,[(127, 610779945608)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(383, 295091074971),(255, 687127438809)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,383]⟩
def initial : Sparse.Cells := [(26, 150, 453524662398864),(25, 56, 144890834195396),(24, 94, 227518748757046),(23, 19, -267529340729506),(22, 19, 1501565631284),(21, 5, -76846161981323),(20, 56, 110687157241348),(19, 14, -191445946450250),(18, 28, -438201827704516),(17, 10, -154706193545642),(16, 2, -31958593115938),(15, 9, -253418377485135),(14, 4, -104827866482137),(13, 1, -24666942439474),(12, 14, -12092008876390),(11, 5, -77829798897893),(10, 9, -150930413157215),(9, 4, -66394879859167),(8, 1, -16980345114880),(7, 5, -143525452792193),(6, 2, -36912335528002),(5, 3, -79333440538907),(4, 1, -24456904191583),(3, 2, -36931339759714),(2, 1, -18472004623761),(1, 1, -18472004623761),(0, 1, -18475171995713)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09079

namespace NOTTKernel.R09079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09079

namespace NOTTKernel.R09079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09079

namespace NOTTKernel.R09079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09079

namespace NOTTKernel.R09079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09079

namespace NOTTKernel.R09079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09079

namespace NOTTKernel.R09079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09079
