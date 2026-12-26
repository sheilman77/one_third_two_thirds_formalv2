import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,63,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002722557915,[],[[844210137312200000,0,5,6],[77894931343900000,4,1,2],[778949313439000000,27,9418],[3025064350000000,1,0],[3025064350000000,1,1],[3025064350000000,1,2],[3025064350000000,1,3],[3025064350000000,1,4],[3025064350000000,1,5],[3025064350000000,1,6],[3025064350000000,1,7],[3025064350000000,1,8]]⟩
def wire : List Int := (([9,6,-9867655952526,20,0,0,0,838379381371,-4673695880634,0,1,1,0,894784384955,-4673695880634,1,0,-56405003584,2,1,1,2420051479,0,1,0,835959329892,3,2,1,58825055063,0,2,2,-112810007168,1,1671918659784,5,2,1,1616723681941,-4673695880634,1,1,-1443878593972,7,3,1,780764352049] ++ [0,2,5,2507877989676,3,-2165817890958,9,2,1,894481878520,-4673695880634,1,1,605012870,11,3,1,58522548628,0,2,9,2507877989676,3,907519305,13,3,1,1616421175506,-4673695880634,2,9,-2165817890958,5,907519305,15,4,1,780461845614,0,3,13,3343837319568,11,-2887757187944,7,1210025740,23,4]) ++ ([1,780461845614,0,1,7,1210025740,31,5,1,780159339179,0,2,23,1512532175,15,1512532175,55,5,1,780159339179,0,1,23,1512532175,63,6,1,779856832744,0,2,55,1815038610,31,1815038610,79,5,1,780159339179,0,1,15,8443613905297,95,6,1,779856832744,0,2] ++ [79,1815038610,31,8443916411732,127,7,1,779554326309,0,2,95,2117545045,63,2117545045,191,7,1,779554326309,0,1,63,2117545045,255,8,1,779251819874,0,2,191,2420051480,127,2420051480,511,9,1,0,0,1,255,7013266378866]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,511],20,511,-9867655952526,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,838379381371,-4673695880634,4857431200261,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,511]⟩] [⟨1,894784384955,-4673695880634,5806200537321,[(0, -56405003584)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,2420051479,0,4021471870369,[(0, 835959329892)],[2,3,7,11,15,23,31,55,63,79,95,127,191,255,511]⟩] [⟨3,58825055063,0,4134281877537,[(2, -112810007168),(1, 1671918659784)],[3,7,11,15,23,31,55,63,79,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1616723681941,-4673695880634,9530219561592,[(1, -1443878593972)],[5,7,13,15,23,31,55,63,79,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,780764352049,0,7022341571916,[(5, 2507877989676),(3, -2165817890958)],[7,15,23,31,55,63,79,95,127,191,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,894481878520,-4673695880634,6641252347908,[(1, 605012870)],[9,11,13,15,31,63,79,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,58522548628,0,4133374358232,[(9, 2507877989676),(3, 907519305)],[11,15,31,63,79,95,127,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1616421175506,-4673695880634,10364968865744,[(9, -2165817890958),(5, 907519305)],[13,15,31,63,79,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,780461845614,0,7021131546176,[(13, 3343837319568),(11, -2887757187944),(7, 1210025740)],[15,31,63,79,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,780461845614,0,7021131546176,[(7, 1210025740)],[23,31,55,63,95,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,780159339179,0,7019619014001,[(23, 1512532175),(15, 1512532175)],[31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,780159339179,0,7019619014001,[(23, 1512532175)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,779856832744,0,7017803975391,[(55, 1815038610),(31, 1815038610)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,780159339179,0,7019619014001,[(15, 8443613905297)],[79,95,127,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,779856832744,0,7017803975391,[(79, 1815038610),(31, 8443916411732)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,779554326309,0,7015686430346,[(95, 2117545045),(63, 2117545045)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,779554326309,0,7015686430346,[(63, 2117545045)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,779251819874,0,7013266378866,[(191, 2420051480),(127, 2420051480)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 7013266378866)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255]⟩
def initial : Sparse.Cells := [(19, 47, 14161404515508),(18, 47, -315462115291194),(17, 14, -141920231582823),(16, 33, -173655626127931),(15, 19, -31775627900963),(14, 8, -13278119579607),(13, 14, -141949877213453),(12, 3, -30580178594705),(11, 11, -111395109159288),(10, 3, -30584716191230),(9, 8, -80827030821983),(8, 2, -32803697626243),(7, 3, -24810411841082),(6, 1, -14597151823874),(5, 3, -30588346268450),(4, 1, -16041635430716),(3, 2, -17396648926128),(2, 1, -9031696622634),(1, 1, -14597756836744),(0, 1, -14541351833160)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,150,[]⟩]
def batchB001 : List Choice := [⟨3,80,[]⟩]
def batchB002 : List Choice := [⟨5,54,[]⟩,⟨7,31,[]⟩]
def batchB004 : List Choice := [⟨9,69,[]⟩,⟨11,19,[]⟩]
def batchB006 : List Choice := [⟨13,19,[]⟩,⟨15,13,[]⟩,⟨23,18,[]⟩,⟨31,8,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 15, 7583430263389926968529929582228245243023974800681621571965573751076935004772776875519855875936031171213744062593292357205630152074065784714528894134533431378484692807896649313705355165058122331387975321776596260421032682638353362132968515261690610324467214782829105845263503084809588165003200143425286485712878488617386876183427913858194616539114117564250574766463329241049842697407973668549335863896061300275520043030513241162101783409815478598551639797526217054073397692591209561824213374409613005468808012233080851)] 10 121080138191067887624289123309570)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 7, 277822846490028922443967372507412862697260994667565874073494195288218892105816307168920439215396395180969526016146730700229693387871492211622506466084505796204207858150560024570079488774453106917194255858651363949038657776306334254716601701989883923)] 3 801241119),(Sparse.frame 126 [(18014398509481984, 14, 64278628700137774768173907953020806330258004658617831254706762363355669569454319824750955830209933784279627181541222568977038101693587899168182536861307412723456074211489642431014455921398849088622421936128849553982822102191703929063799331722597719330715963027577194278682154283393054634157944898643878289673246699551931192936246594468151422712465004736155473355709525783195097948614427204602854645707960856452700378742840467192771728874917488972494069637427147527369149747582667099047643858059283)] 3 801241143),(Sparse.frame 127 [(4503599627370496, 15, 7583430263389926968529929582228245243023974800681621571965573751076935004772776875519855875936031171213744062593292357205630152074065784714528894134533431378484692807896649313705355165058122331387975321776596260421032682638353362132968515261690610324467214782829105845263503084809588165003200143425286485712878488617386876183427913858194616539114117564250574766463329241049842697407973668549335863896061300275520043030513241162101783409815478598551639797526217054073397692591209561824213374409613005468808012233080851)] 8 28867754504935237794945031)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 150 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 54 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R06434

namespace NOTTKernel.R06434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,63,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06434
