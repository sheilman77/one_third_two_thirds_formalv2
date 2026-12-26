import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004540867753,[],[[146275095624800000,0,0,1],[410670201134800000,0,3,4],[383423241791500000,0,4,5],[2981573072450000,7,0,1],[2989141185370000000,1,5],[7568112920000000,1,0],[7568112920000000,1,1],[7568112920000000,1,2],[7568112920000000,1,3],[7568112920000000,1,4]]⟩
def wire : List Int := (([6,1,-5255185114839,16,0,0,0,376805173712,0,0,1,1,1,3784056460,0,1,0,373021117252,2,1,1,674205669665,0,1,0,1165350460295,3,2,1,301184552413,0,2,2,746042234504,1,-594800991906,5,2,1,3027245168,0,1,1,1513622584,7,3,1,300427741121] ++ [0,2,5,-892201487859,3,2270433876,15,4,1,299670929829,0,1,7,3027245168,19,3,1,300427741121,0,1,3,4108972445224,23,4,1,299670929829,0,2,19,3027245168,7,4109729256516,31,5,1,298914118537,0,2,23,3784056460,15,3784056460,35,3,1,2270433876,0,1]) ++ ([3,4730974773526,39,4,1,1513622584,0,2,35,3027245168,7,5029888892063,47,5,1,756811292,0,2,39,3784056460,15,5328803010600,51,4,1,1513622584,0,2,35,4109729256516,19,1195656474148,55,5,1,756811292,0,3,51,3784056460,39,4110486067808,23,1494570592685,63,6,1,0] ++ [0,3,55,4540867752,47,4540867752,31,1793484711222]))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,35,39,47,51,55,63],16,63,-5255185114839,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,376805173712,0,1282629264827,[],[0,1,2,3,5,7,15,19,23,31,35,39,47,51,55,63]⟩] (HAppend.hAppend [⟨1,3784056460,0,909608147575,[(0, 373021117252)],[1,3,5,7,15,19,23,31,35,39,47,51,55,63]⟩] [⟨2,674205669665,0,2548608681230,[(0, 1165350460295)],[2,3,7,15,19,23,31,35,39,47,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,301184552413,0,1802566446726,[(2, 746042234504),(1, -594800991906)],[3,7,15,19,23,31,35,39,47,51,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3027245168,0,908094524991,[(1, 1513622584)],[5,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,300427741121,0,1800296012850,[(5, -892201487859),(3, 2270433876)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,299670929829,0,1797268767682,[(7, 3027245168)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,300427741121,0,1203981398360,[(3, 4108972445224)],[19,23,31,51,55,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,299670929829,0,1499111460437,[(19, 3027245168),(7, 4109729256516)],[23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,298914118537,0,1793484711222,[(23, 3784056460),(15, 3784056460)],[31,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2270433876,0,11352169380,[(3, 4730974773526)],[35,39,47,51,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,1513622584,0,8324924212,[(35, 3027245168),(7, 5029888892063)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,756811292,0,4540867752,[(39, 3784056460),(15, 5328803010600)],[47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1513622584,0,8324924212,[(35, 4109729256516),(19, 1195656474148)],[51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,756811292,0,4540867752,[(51, 3784056460),(39, 4110486067808),(23, 1494570592685)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,0,0,[(55, 4540867752),(47, 4540867752),(31, 1793484711222)],[63]⟩])))))).toArray,[1,2,3,5,7,15,19,23,31,35,39,47,51,55]⟩
def initial : Sparse.Cells := [(15, 30, 36595388287003),(14, 14, 36980776843624),(13, 4, 10649151079762),(12, 8, 2573187544362),(11, 5, 1147844899401),(10, 2, 641192137519),(9, 8, -17406352881303),(8, 5, -2856638663844),(7, 2, -602812519085),(6, 3, -14579986669139),(5, 3, -14589068404643),(4, 1, -4880650375003),(3, 2, -8820757409533),(2, 1, -4089834654544),(1, 1, -4882163997587),(0, 1, -5255185114839)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,35,36,46,54,55,64,65,69,71,76,84,85,89]
def hB000P00000_2 : List Nat := [104,105,109,111,115,119,120,122,124,128,129,130,132,133,135,136,138]
def batchB000 : List Choice := [⟨1,142,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,17,[13,14]⟩,⟨3,15,[8,9,13]⟩,⟨5,52,[1,18,19,23,25,28,37,38,39,41,42,44,45,47,48,51]⟩]
def batchB004 : List Choice := [⟨7,14,[4,5,9,11]⟩,⟨15,16,[1,2,6,7,8,10,11,12,14,15]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 40795213718731662317994378187070655652384770757710392238117710906567440652252209838663801947770541059568990154930742725175537973503575595756988714904057911241545463840829749926567194988396440469625182270552005976170785602070951720209482673704104970187201552136371440286340765912164305970265528312346499379657349372987328707029358128328490540607641073568456470418556896689927594274202723193010414370555864345651568757013253963577956713758717577479737425166351)] 8 4686285336272555632236545)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 8, 2202603830376649762263461063913279339088040107296222595504971010936588936005571541057935999276676510859086858468235536562346232490806671733329935687890484119994285328197694124014022180381014621920722225774125989652340629367715150814010573717645209497500530454519823)] 1 15),(Sparse.frame 125 [(2251799813685248, 9, 7552372416423256097588280465476772519506963868833176755247373353453621812064843770269406890028947461849586424565122692030344334123269056193738966017207075099843871717703724577718757583168313763930542678079900161483338564195857198124081437577797770224698743002884257545079431671435592222483206971088911)] 1 15),(Sparse.frame 126 [(1125899906842624, 9, 92774960728343156335505726408846147150564431798691205535318108532069693518325575567311919993175547300705094815969157706863918750638082375862685642588325943518226336595528840934899883112972509086280716232857970623309067130149135906632754938816340205032193439948257825832097080591209817069730112782351)] 4 266384472071),(Sparse.frame 127 [(562949953421312, 14, 40795213718731662317994378187070655652384770757710392238117710906567440652252209838663801947770541059568990154930742725175537973503575595756988714904057911241545463840829749926567194988396440469625182270552005976170785602070951720209482673704104970187201552136371440286340765912164305970265528312346499379657349372987328707029358128328490540607641073568456470418556896689927594274202723193010414370555864345651568757013253963577956713758717577479737425166351)] 5 545555415595015)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 142 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 46 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R07560

namespace NOTTKernel.R07560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07560
