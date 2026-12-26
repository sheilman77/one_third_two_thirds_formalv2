import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032896206783,[],[[132492289936100000,3,6,7,6],[42621922381280000,7,7,8],[4412884862511000000,27,9418],[36551340870000000,1,0],[36551340870000000,1,1],[36551340870000000,1,2],[36551340870000000,1,3],[36551340870000000,1,4],[36551340870000000,1,5],[36551340870000000,1,6],[36551340870000000,1,7],[36551340870000000,1,8]]⟩
def wire : List Int := (([9,6,-37989104937408,28,0,0,0,4445781069292,-26477309175066,0,1,1,0,4442125935205,-26477309175066,1,0,3655134087,2,1,1,4442125935205,0,1,0,3655134087,3,2,1,4438470801118,0,2,2,7310268174,1,7310268174,5,2,1,4438470801118,-26477309175066,1,1,7310268174,7,3,1,5494183547818] ++ ([0,2,5,-3167138240100,3,-3167138240100,9,2,1,4438470801118,-26477309175066,1,1,7310268174,11,3,1,4434815667031,0,2,9,10965402261,3,10965402261,13,3,1,4434815667031,-26477309175066,2,9,10965402261,5,10965402261,15,4,1,5490528413731,0,3,13,-4222850986800,11,-4222850986800,7,14620536348,23,4] ++ [1,5613746243372,0,1,7,-478250782216,31,5,1,5610091109285,0,2,23,18275670435,15,-597813477770,63,6,1,5606435975198,0,1,31,21930804522,87,5,1,4161950380284,0,1,23,7258979315440,95,6,1,4158295246197,0,2,87,21930804522,31,8710775178528,127,7,1,4154640112110,0,2])) ++ ([95,25585938609,63,10162571041616,191,7,1,1606143621558,0,1,63,28002046475480,255,8,1,154347758470,0,2,191,11614366904704,127,32002338829120,263,4,1,5339835789348,0,1,7,617391033880,271,5,1,5336180655261,0,2,263,18275670435,15,771738792350,279,5,1,5459398484902,0,2,263,-597813477770] ++ ([23,771738792350,287,6,1,5455743350815,0,3,279,21930804522,271,-717376173324,31,926086550820,319,7,1,5452088216728,0,2,287,25585938609,63,1080434309290,343,6,1,4007602621814,0,2,279,8710775178528,87,926086550820,351,7,1,4003947487727,0,3,343,25585938609,287,10162571041616,95,1080434309290,383,8] ++ [1,4000292353640,0,3,351,29241072696,319,11614366904704,127,1234782067760,447,8,1,1451795863088,0,2,319,32002338829120,191,1234782067760,511,9,1,0,0,3,447,13066162767792,383,36002631182760,255,1389129826230])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511],28,511,-37989104937408,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4445781069292,-26477309175066,36228740350888,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4442125935205,-26477309175066,36225085216801,[(0, 3655134087)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] [⟨2,4442125935205,0,36225085216801,[(0, 3655134087)],[2,3,7,11,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4438470801118,0,36217774948627,[(2, 7310268174),(1, 7310268174)],[3,7,11,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4438470801118,-26477309175066,36217774948627,[(1, 7310268174)],[5,7,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5494183547818,0,40219713931705,[(5, -3167138240100),(3, -3167138240100)],[7,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4438470801118,-26477309175066,36217774948627,[(1, 7310268174)],[9,11,13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4434815667031,0,36206809546366,[(9, 10965402261),(3, 10965402261)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4434815667031,-26477309175066,36206809546366,[(9, 10965402261),(5, 10965402261)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5490528413731,0,40429660533166,[(13, -4222850986800),(11, -4222850986800),(7, 14620536348)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5613746243372,0,40697964713921,[(7, -478250782216)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5610091109285,0,41027474010936,[(23, 18275670435),(15, -597813477770)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5606435975198,0,41005543206414,[(31, 21930804522)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4161950380284,0,33438985398481,[(23, 7258979315440)],[87,95,127,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4158295246197,0,33417054593959,[(87, 21930804522),(31, 8710775178528)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,4154640112110,0,33391468655350,[(95, 25585938609),(63, 10162571041616)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨16,1606143621558,0,13003496730934,[(63, 28002046475480)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,154347758470,0,1389129826230,[(191, 11614366904704),(127, 32002338829120)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5339835789348,0,44170419894823,[(7, 617391033880)],[263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5336180655261,0,44376711362197,[(263, 18275670435),(15, 771738792350)],[271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,5459398484902,0,44768233372593,[(263, -597813477770),(23, 771738792350)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5455743350815,0,45094087535521,[(279, 21930804522),(271, -717376173324),(31, 926086550820)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5452088216728,0,45068501596912,[(287, 25585938609),(63, 1080434309290)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,4007602621814,0,36057458194065,[(279, 8710775178528),(87, 926086550820)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4003947487727,0,36031872255456,[(343, 25585938609),(287, 10162571041616),(95, 1080434309290)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4000292353640,0,36002631182760,[(351, 29241072696),(319, 11614366904704),(127, 1234782067760)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,1451795863088,0,13066162767792,[(319, 32002338829120),(191, 1234782067760)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 13066162767792),(383, 36002631182760),(255, 1389129826230)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(27, 201, 722825181593322),(26, 50, -502243192863352),(25, 115, -3567988584158608),(24, 51, -1622367011120124),(23, 9, -293983206955191),(22, 39, -1608240396226043),(21, 28, -1157142454960656),(20, 6, -245932469952750),(19, 11, -449697020189123),(18, 3, -121583660224101),(17, 36, -50562439535998),(16, 11, -155676613718349),(15, 25, -822702332497393),(14, 14, -471149692147066),(13, 3, -103093647726069),(12, 11, -463699124948629),(11, 11, -463940363798371),(10, 3, -124870585672389),(9, 8, -334342097315127),(8, 2, -128888966615904),(7, 3, -113901522398658),(6, 1, -64455448710213),(5, 3, -123435833325741),(4, 1, -64455448710213),(3, 2, -75956279070294),(2, 1, -37985449803321),(1, 1, -64462758978387),(0, 1, -64466414112474)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06510

namespace NOTTKernel.R06510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06510

namespace NOTTKernel.R06510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06510

namespace NOTTKernel.R06510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06510

namespace NOTTKernel.R06510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06510

namespace NOTTKernel.R06510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06510

namespace NOTTKernel.R06510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06510
