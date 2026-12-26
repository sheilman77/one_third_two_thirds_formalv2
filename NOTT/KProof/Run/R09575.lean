import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨695520000000000,6955346984497551360,[1,1,1,2,1,3,2,5,1,4,9,5,14,9,23,9,32],[[199628157873571056000000,0,5,6],[157102087142249424000000,15],[2458741800590006400000000,1,7],[183730621939200000000,1,0],[183730621939200000000,1,1],[183730621939200000000,1,2],[183730621939200000000,1,3],[183730621939200000000,1,4],[183730621939200000000,1,5],[183730621939200000000,1,6],[1,33,5,0,4713062614267482720000000000],[1,34,5,1,4713062614267482720000000000],[1,33,7,0,4713062614267482720000000000],[1,34,7,1,1571020871422494240000000000],[1,33,15,0,4713062614267482720000000000],[1,34,15,1,942612522853496544000000000],[1,33,21,0,4713062614267482720000000000],[1,34,21,1,4713062614267482720000000000],[1,33,23,0,9426125228534965440000000000],[1,34,23,1,2356531307133741360000000000],[1,33,31,0,14139187842802448160000000000],[1,34,31,1,1571020871422494240000000000],[1,33,47,0,4713062614267482720000000000],[1,34,47,1,942612522853496544000000000],[1,33,63,0,18852250457069930880000000000],[1,34,63,1,1346589318362137920000000000],[1,33,95,0,14139187842802448160000000000],[1,34,95,1,1571020871422494240000000000],[1,33,127,0,32991438299872379040000000000],[1,34,127,1,1434410360864016480000000000],[1,33,223,0,14139187842802448160000000000],[1,34,223,1,1571020871422494240000000000],[1,33,255,0,47130626142674827200000000000],[1,34,255,1,1472832066958588350000000000]]⟩
def wire : List Int := (([8,7,-2013840330861,17,0,0,0,353696215054,0,0,1,1,0,353669798758,0,1,0,26416296,2,1,0,353669798758,0,1,0,26416296,3,2,1,353643382462,0,2,2,52832592,1,52832592,5,2,1,353643382462,-6776315007861,1,1,52832592,7,3,1,353616966166] ++ [-2258771669287,2,5,79248888,3,79248888,11,3,1,353616966166,0,1,3,79248888,15,4,1,353590549870,-1355263001573,2,11,105665184,7,105665184,21,3,1,353616966166,-6776315007861,1,5,79248888,23,4,1,353590549870,-3388157503931,2,21,105665184,7,105665184,31,5,1,353564133574,-2258771669287,2]) ++ ([23,132081480,15,132081480,47,5,1,353564133574,-1355263001573,1,15,132081480,63,6,1,353537717278,-1936090002246,2,47,158497776,31,158497776,95,6,1,353537717278,-2258771669287,1,31,2870358605229,127,7,1,353511300982,-2062356741523,2,95,184914072,63,184914072,223,7,1,26416296,-2258771669287,1,95,2474579106874] ++ [255,8,1,0,-2117598439957,2,223,211330368,127,2828090407856]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,223,255],17,255,-2013840330861,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,353696215054,0,2828830064144,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,353669798758,0,2828803647848,[(0, 26416296)],[1,3,5,7,11,15,21,23,31,47,63,95,127,223,255]⟩] [⟨2,353669798758,0,2828803647848,[(0, 26416296)],[2,3,7,11,15,23,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,353643382462,0,2828750815256,[(2, 52832592),(1, 52832592)],[3,7,11,15,23,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,353643382462,-6776315007861,2828750815256,[(1, 52832592)],[5,7,15,21,23,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,353616966166,-2258771669287,2828671566368,[(5, 79248888),(3, 79248888)],[7,15,23,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,353616966166,0,2828671566368,[(3, 79248888)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,353590549870,-1355263001573,2828565901184,[(11, 105665184),(7, 105665184)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,353616966166,-6776315007861,2828671566368,[(5, 79248888)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,353590549870,-3388157503931,2828565901184,[(21, 105665184),(7, 105665184)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,353564133574,-2258771669287,2828433819704,[(23, 132081480),(15, 132081480)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,353564133574,-1355263001573,2828433819704,[(15, 132081480)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,353537717278,-1936090002246,2828275321928,[(47, 158497776),(31, 158497776)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,353537717278,-2258771669287,2474790437242,[(31, 2870358605229)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,353511300982,-2062356741523,2828090407856,[(95, 184914072),(63, 184914072)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,26416296,-2258771669287,211330368,[(95, 2474579106874)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,-2117598439957,0,[(223, 211330368),(127, 2828090407856)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(16, 32, 6798759358412),(15, 9, 9654497607555),(14, 23, -67903719603131),(13, 9, -12616714354311),(12, 14, -55291258272474),(11, 5, -16843535439970),(10, 9, -38449941801372),(9, 4, -21606934687328),(8, 1, -8789996840946),(7, 5, -16844195847370),(6, 2, -4027363666170),(5, 3, -12817360507116),(4, 1, -8790076089834),(3, 2, -4027522163946),(2, 1, -2013813914565),(1, 1, -2013813914565),(0, 1, -2013840330861)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩]
def hB001P00000_1 : List Nat := [1,81,85]
def hB001P00000_2 : List Nat := [136,140]
def batchB001 : List Choice := [⟨5,144,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,19,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,22,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 12, 1404893113330745185817163108716771108493995385658650217762221326322642054283794052728783522731498279598178952634313934452140024357607885695230226229632171801837707764494185562807480784821882312089894875587910912615465822441647494241063229650054844275713868645803187026391525929579269822066798491994891682158920096140005703724333314960677610164014289062129230846220528611589451225444278012914587934736)] 10 80525223714185529425139972716549)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 10, 26814636895730874509399803569967325666088771201482278521453898725496860928350113788027712693124201645312285672425569103477400286283277295488844203410003388989084884122107197110692316648295202048521797171395993120017830915022540078631556385135527673350702669679476183526776476689847755679932089597673488)] 1 63),(Sparse.frame 126 [(2251799813685248, 10, 18322654914481515655784162734695251735482650611729643174132874029104514704470642857121789107474450796631513851823654828574734560642414660879402239584300678211484378547472265730688400413789519210144732944143058509044804837115621809363957860739099424250529650258707656205337749165492954322487779335339181552332848801093797773490340063232016)] 5 1108711577794575),(Sparse.frame 127 [(1125899906842624, 12, 1404893113330745185817163108716771108493995385658650217762221326322642054283794052728783522731498279598178952634313934452140024357607885695230226229632171801837707764494185562807480784821882312089894875587910912615465822441647494241063229650054844275713868645803187026391525929579269822066798491994891682158920096140005703724333314960677610164014289062129230846220528611589451225444278012914587934736)] 8 19198709419771559101376527)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 144 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 48 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09575

namespace NOTTKernel.R09575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09575
