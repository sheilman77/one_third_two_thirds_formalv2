import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,7,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003728199244,[],[[390760204121700000,0,1,2],[562539530229100000,0,3,4],[11141462749600000,2,1,2],[280719949730000000,1,5],[2171666063110000000,1,6],[5325998920000000,1,0],[5325998920000000,1,1],[5325998920000000,1,2],[5325998920000000,1,3],[5325998920000000,1,4]]⟩
def wire : List Int := (([7,7,-5066791148609,17,0,0,0,247901600744,0,0,1,1,0,247369000852,0,1,0,532599892,2,1,0,24539745860,0,1,0,223361854884,3,2,1,24007145968,0,2,2,1065199784,1,446723709768,5,2,1,469665655952,0,1,1,3463008731017,7,3,1,246303801068] ++ [0,2,5,670085564652,3,-666889965300,13,3,1,469133056060,0,1,5,1597799676,15,4,1,245771201176,0,2,13,893447419536,7,2130399568,19,3,1,23474546076,0,1,3,5626993101967,23,4,1,245771201176,0,2,19,-889186620400,7,5627525701859,31,5,1,245238601284,0,2]) ++ ([23,2662999460,15,2662999460,39,4,1,218231806095,0,1,7,112287979892,47,5,1,217699206203,0,2,39,2662999460,15,140359974865,55,5,1,217699206203,0,2,39,5628058301751,23,140359974865,63,6,1,217166606311,0,3,55,3195599352,47,3195599352,31,168431969838,95,6,1,28071994973] ++ [0,1,31,1302999637866,127,7,1,0,0,2,95,196503964811,63,1520166244177]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,95,127],17,127,-5066791148609,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,247901600744,0,1061834091073,[],[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,247369000852,0,1284130746173,[(0, 532599892)],[1,3,5,7,13,15,19,23,31,39,47,55,63,95,127]⟩] [⟨2,24539745860,0,838472236189,[(0, 223361854884)],[2,3,7,15,19,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,24007145968,0,837407036405,[(2, 1065199784),(1, 446723709768)],[3,7,15,19,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,469665655952,0,2174382566357,[(1, 3463008731017)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,246303801068,0,1504297001705,[(5, 670085564652),(3, -666889965300)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,469133056060,0,2395614021673,[(5, 1597799676)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,245771201176,0,1502166602137,[(13, 893447419536),(7, 2130399568)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,23474546076,0,612979981737,[(3, 5626993101967)],[19,23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,245771201176,0,1502166602137,[(19, -889186620400),(7, 5627525701859)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,245238601284,0,1499503602677,[(23, 2662999460),(15, 2662999460)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,218231806095,0,1526024842989,[(7, 112287979892)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,217699206203,0,1523361843529,[(39, 2662999460),(15, 140359974865)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,217699206203,0,1523361843529,[(39, 5628058301751),(23, 140359974865)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,217166606311,0,1520166244177,[(55, 3195599352),(47, 3195599352),(31, 168431969838)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,28071994973,0,196503964811,[(31, 1302999637866)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 196503964811),(63, 1520166244177)],[127]⟩])))))).toArray,[3,5,7,13,15,19,23,31,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(16, 33, 25173097826020),(15, 9, 4487755238895),(14, 24, -17567182956422),(13, 8, 11361443621999),(12, 7, -23253206795344),(11, 3, -11391979176862),(10, 9, -7239241501899),(9, 5, 5167448019283),(8, 2, 1792087271044),(7, 4, -12430656516322),(6, 1, -1601652018024),(5, 3, -11728843116538),(4, 1, -1603249817700),(3, 2, -9461898932890),(2, 1, -4843429293725),(1, 1, -5066258548717),(0, 1, -5066791148609)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,93,[1,39,40,46,51,52,54,64,75,79,80,86,91,92]⟩]
def batchB001 : List Choice := [⟨5,20,[]⟩,⟨7,24,[10,21]⟩,⟨13,5,[]⟩,⟨15,7,[6]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,7,[4]⟩,⟨47,2,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09809

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09809

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09809

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09809

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09809

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09809

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09809

namespace NOTTKernel.R09809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,7,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09809
