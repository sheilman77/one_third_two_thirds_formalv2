import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002343133317,[],[[442045605028800000,0,1,2],[296976476190200000,0,2,3],[250574077883000000,0,3,4],[1043731423110000000,1,6],[3347333310000000,1,0],[3347333310000000,1,1],[3347333310000000,1,2],[3347333310000000,1,3],[3347333310000000,1,4],[3347333310000000,1,5]]⟩
def wire : List Int := (([7,3,-4184602686578,17,0,0,0,106381542297,0,0,1,1,1,106046808966,0,1,0,334733331,3,2,1,105712075635,0,1,1,669466662,4,1,1,106046808966,0,1,0,4420790783619,5,2,1,105712075635,0,2,4,669466662,1,4421125516950,7,3,1,105377342304] ++ [0,2,5,1004199993,3,1004199993,11,3,1,105377342304,0,1,3,2970768961895,15,4,1,105042608973,0,2,11,1338933324,7,1338933324,19,3,1,105377342304,0,1,3,2506744978823,23,4,1,105042608973,0,2,19,1338933324,7,2507079712154,27,4,1,105042608973,0,2]) ++ ([19,2971103695226,11,1338933324,31,5,1,104707875642,0,3,27,1673666655,23,1673666655,15,1673666655,47,5,1,104707875642,0,1,15,1673666655,63,6,1,104373142311,0,2,47,2008399986,31,2008399986,91,5,1,669466662,0,1,27,521865711555,95,6,1,334733331,0,2] ++ [91,2008399986,31,626238853866,127,7,1,0,0,2,95,2343133317,63,730611996177]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,91,95,127],17,127,-4184602686578,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,106381542297,0,633602987148,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,91,95,127]⟩] (HAppend.hAppend [⟨1,106046808966,0,633268253817,[(0, 334733331)],[1,3,5,7,11,15,19,23,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,105712075635,0,632598787155,[(1, 669466662)],[3,7,11,15,19,23,27,31,47,63,91,95,127]⟩] [⟨3,106046808966,0,633268253817,[(0, 4420790783619)],[4,5,7,15,23,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨4,105712075635,0,632598787155,[(4, 669466662),(1, 4421125516950)],[5,7,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,105377342304,0,631594587162,[(5, 1004199993),(3, 1004199993)],[7,15,23,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,105377342304,0,527556178182,[(3, 2970768961895)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,105042608973,0,630255653838,[(11, 1338933324),(7, 1338933324)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,105377342304,0,631594587162,[(3, 2506744978823)],[19,23,27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,105042608973,0,630255653838,[(19, 1338933324),(7, 2507079712154)],[23,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,105042608973,0,526217244858,[(19, 2971103695226),(11, 1338933324)],[27,31,63,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,104707875642,0,628581987183,[(27, 1673666655),(23, 1673666655),(15, 1673666655)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,104707875642,0,732620396163,[(15, 1673666655)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,104373142311,0,730611996177,[(47, 2008399986),(31, 2008399986)],[63,127]⟩]) (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨14,669466662,0,4351533303,[(27, 521865711555)],[91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,334733331,0,2343133317,[(91, 2008399986),(31, 626238853866)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 2343133317),(63, 730611996177)],[127]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,91,95]⟩
def initial : Sparse.Cells := [(16, 26, 7418060649708),(15, 12, 4716901872718),(14, 2, 1126491019208),(13, 14, -7555526769292),(12, 4, -4907649883974),(11, 10, -2675994485122),(10, 2, 82759596098),(9, 4, 2138853802824),(8, 1, -1676853507762),(7, 4, -4914344550594),(6, 1, -1212829524690),(5, 3, -3706870759200),(4, 2, 473715127406),(3, 1, 236188097041),(2, 1, -4183598486585),(1, 1, -4184267953247),(0, 1, -4184602686578)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [44,80]
def hB000P00000_2 : List Nat := [98,107]
def batchB000 : List Choice := [⟨1,115,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,83,[1,42,62,72]⟩,⟨4,5,[]⟩,⟨5,4,[]⟩]
def batchB004 : List Choice := [⟨7,9,[]⟩,⟨11,9,[1]⟩,⟨15,5,[]⟩,⟨19,3,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 15, 76795211748370332475092454210295912940297949959968946740231337577299366106009542827642262441561308569524402086631245089533586555286130293203767458977713523701856681473258943750914686784425361692986347406401441607398526934225721788530460924989625817726405306369084486163136154052303762069079269116760544406027012067033178840624525214708346516015279749138619451204437301266305260795335736303257989424919313006265389622453689746958651450532738881599674510592246110269347663888)] 8 7103841683411077808789505)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 8, 94309111919640715515348697248564883307644912672324159820970896110340455706049627325097870606978374725977302330913167281361301210886439484605515060064386112601992690240566031791820540731943929530710604366457227099155069746759144826738854993244593251469602836496)] 1 47),(Sparse.frame 127 [(140737488355328, 15, 76795211748370332475092454210295912940297949959968946740231337577299366106009542827642262441561308569524402086631245089533586555286130293203767458977713523701856681473258943750914686784425361692986347406401441607398526934225721788530460924989625817726405306369084486163136154052303762069079269116760544406027012067033178840624525214708346516015279749138619451204437301266305260795335736303257989424919313006265389622453689746958651450532738881599674510592246110269347663888)] 4 403806648331)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 115 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10827

namespace NOTTKernel.R10827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10827
