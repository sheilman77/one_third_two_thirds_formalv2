import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018153962658,[],[[42501798536690000,7,3,4],[14996402926620000,7,7,8],[500311540909000000,26,6,5000,37427],[87431107456200000000,26,8,20,177],[20171069620000000,1,0],[20171069620000000,1,1],[20171069620000000,1,2],[20171069620000000,1,3],[20171069620000000,1,4],[20171069620000000,1,5],[20171069620000000,1,6],[20171069620000000,1,7],[20171069620000000,1,8]]⟩
def wire : List Int := (([9,1,-32400372692122,21,0,0,0,4268333816325,0,0,1,1,1,4266316709363,0,1,0,2017106962,2,1,1,4266316709363,0,1,0,2017106962,3,2,1,4264299602401,0,2,2,4034213924,1,4034213924,5,2,1,4264299602401,0,1,1,4034213924,7,3,1,5318664698069] ++ [0,2,5,-3163095287004,3,-3163095287004,15,4,1,10085534809,0,1,7,21234316653040,23,4,1,9566827444776,0,1,7,-16992650986828,31,5,1,4630983876258,0,2,23,24679217842590,15,-23104491707245,47,5,1,8068427847,0,1,15,10085534810,63,6,1,4628966769296,0,2,47,-27725390048694]) ++ ([31,12102641772,95,6,1,2127409064751,0,1,31,15021448869042,127,7,1,2125391957789,0,2,95,14119748734,63,17525023680549,191,7,1,2754573774931,0,1,63,13120750960555,255,8,1,250998963424,0,2,191,20028598492056,127,14995143954920,287,6,1,4379984912834,0,1,31,1505993780544,319,7] ++ ([1,4377967805872,0,2,287,14119748734,63,1756992743968,351,7,1,1876410101327,0,2,287,17525023680549,95,1756992743968,383,8,1,1874392994365,0,3,351,16136855696,319,20028598492056,127,2007991707392,447,8,1,2503574811507,0,2,319,14995143954920,191,2007991707392,511,9,1,0,0,3,447,22532173303563] ++ [383,16869536949285,255,2258990670816])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511],21,511,-32400372692122,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4268333816325,0,25141126479323,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,4266316709363,0,25139109372361,[(0, 2017106962)],[1,3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4266316709363,0,25139109372361,[(0, 2017106962)],[2,3,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨3,4264299602401,0,25135075158437,[(2, 4034213924),(1, 4034213924)],[3,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4264299602401,0,25135075158437,[(1, 4034213924)],[5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5318664698069,0,28298170445441,[(5, -3163095287004),(3, -3163095287004)],[7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,10085534809,0,7063853792401,[(7, 21234316653040)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,9566827444776,0,56968921086102,[(7, -16992650986828)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4630983876258,0,32289703243512,[(23, 24679217842590),(15, -23104491707245)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,8068427847,0,7053768257591,[(15, 10085534810)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4628966769296,0,34779158306285,[(47, -27725390048694),(31, 12102641772)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2127409064751,0,17268254374470,[(31, 15021448869042)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,2125391957789,0,17254134625736,[(95, 14119748734),(63, 17525023680549)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2754573774931,0,22287589162872,[(63, 13120750960555)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,250998963424,0,2258990670816,[(191, 20028598492056),(127, 14995143954920)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4379984912834,0,34410697485530,[(31, 1505993780544)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4377967805872,0,36898135441341,[(287, 14119748734),(63, 1756992743968)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,1876410101327,0,16885673804981,[(287, 17525023680549),(95, 1756992743968)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1874392994365,0,16869536949285,[(351, 16136855696),(319, 20028598492056),(127, 2007991707392)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,2503574811507,0,22532173303563,[(319, 14995143954920),(191, 2007991707392)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 22532173303563),(383, 16869536949285),(255, 2258990670816)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(20, 90, 172209885321384),(19, 24, -453751709840844),(18, 42, -608985652274187),(17, 12, -176933894644920),(16, 15, -492899630924778),(15, 6, -186859361861505),(14, 24, -68561239818651),(13, 9, -203851163606394),(12, 15, -269894621964561),(11, 6, -105766631330517),(10, 9, -321937922251389),(9, 3, -42939043411170),(8, 6, -195895324544769),(7, 3, -157650202935204),(6, 3, -42969300015600),(5, 3, -106672249974720),(4, 1, -32394321371236),(3, 2, -64788642742472),(2, 1, -32398355585160),(1, 1, -32398355585160),(0, 1, -32400372692122)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def batchB013 : List Choice := [⟨255,2,[1]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R07809

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07809

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07809

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07809

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07809

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07809

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R07809

namespace NOTTKernel.R07809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07809
