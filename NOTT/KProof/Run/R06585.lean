import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002472635294,[],[[249377040986700000,0,1,2],[606844038388500000,0,2,3],[34388269005700000,4,1,2],[3438826900570000,7,2,3],[9342445795800000,4,6,7],[3127166781180000,7,7,8],[343882690057000000,27,9418],[2747372550000000,1,0],[2747372550000000,1,1],[2747372550000000,1,2],[2747372550000000,1,3],[2747372550000000,1,4],[2747372550000000,1,5],[2747372550000000,1,6],[2747372550000000,1,7],[2747372550000000,1,8]]⟩
def wire : List Int := (([9,6,-5657669173889,23,0,0,0,371389985183,-2063296140342,0,1,1,0,481621950379,-2063296140342,1,0,-110231965196,2,1,1,2197898035,0,1,0,369192087148,3,2,1,112429863231,0,2,2,-220463930392,1,738384174296,5,2,1,370840510675,-2063296140342,1,1,2715333289275,7,3,1,1648423527] ++ [0,2,5,1107576261444,3,332344319112,9,2,1,825229903181,-2063296140342,1,1,5381224478281,11,3,1,456037816033,0,2,9,1107576261444,3,5037616525479,13,3,1,714448463477,-2063296140342,2,9,2826114728979,5,-1030823858406,15,4,1,345256376329,0,3,13,1476768348592,11,443125758816,7,-1374431811208,23,4]) ++ ([1,1373686272,0,1,7,1098949020,31,5,1,429508669961,0,2,23,-2140674918445,15,-421261468160,63,6,1,436035233246,0,1,31,-39159379710,95,6,1,329008174209,0,1,31,603002974512,127,7,1,335534737494,0,2,95,-45685942995,63,703503470264,191,7,1,131941244946,0,1] ++ ([63,2128657918100,255,8,1,31440749194,0,2,191,804003966016,127,2432751906400,287,6,1,398067920767,0,1,31,188644495164,319,7,1,404594484052,0,2,287,-45685942995,63,220085244358,351,7,1,297567425015,0,2,287,703503470264,95,220085244358,383,8,1,304093988300,0,3,351,-52212506280] ++ [319,804003966016,127,251525993552,447,8,1,100500495752,0,2,319,2432751906400,191,251525993552,511,9,1,0,0,3,447,904504461768,383,2736845894700,255,282966742746])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,287,319,351,383,447,511],23,511,-5657669173889,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,371389985183,-2063296140342,1517965753595,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,481621950379,-2063296140342,2107621771135,[(0, -110231965196)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,2197898035,0,1148773666447,[(0, 369192087148)],[2,3,7,11,15,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,112429863231,0,1369237596839,[(2, -220463930392),(1, 738384174296)],[3,7,11,15,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,370840510675,-2063296140342,2144469539171,[(1, 2715333289275)],[5,7,13,15,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1648423527,0,1036893277727,[(5, 1107576261444),(3, 332344319112)],[7,15,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,825229903181,-2063296140342,4305909799252,[(1, 5381224478281)],[9,11,13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,456037816033,0,3198333537808,[(9, 1107576261444),(3, 5037616525479)],[11,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,714448463477,-2063296140342,4231976127584,[(9, 2826114728979),(5, -1030823858406)],[13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,345256376329,0,2755207778992,[(13, 1476768348592),(11, 443125758816),(7, -1374431811208)],[15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1373686272,0,1035794328707,[(7, 1098949020)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,429508669961,0,3176469247152,[(23, -2140674918445),(15, -421261468160)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,436035233246,0,3215628626862,[(31, -39159379710)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,329008174209,0,2670032706151,[(31, 603002974512)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,335534737494,0,2715718649146,[(95, -45685942995),(63, 703503470264)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,131941244946,0,1086970708762,[(63, 2128657918100)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,31440749194,0,282966742746,[(191, 804003966016),(127, 2432751906400)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,398067920767,0,3291570425173,[(31, 188644495164)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,404594484052,0,3337256368168,[(287, -45685942995),(63, 220085244358)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,297567425015,0,2684633388420,[(287, 703503470264),(95, 220085244358)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,304093988300,0,2736845894700,[(351, -52212506280),(319, 804003966016),(127, 251525993552)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,100500495752,0,904504461768,[(319, 2432751906400),(191, 251525993552)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 904504461768),(383, 2736845894700),(255, 282966742746)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 132, 43545820559260),(21, 33, -21124465466971),(20, 66, -149976428760858),(19, 22, -50438405868802),(18, 22, -65743275311093),(17, 11, -32577912501236),(16, 33, -5171664012073),(15, 11, -11668518025750),(14, 22, -55867731553299),(13, 11, -28019969228408),(12, 11, -35083755124850),(11, 11, -34653001948040),(10, 3, -11815464085004),(9, 8, -13045421362421),(8, 2, -5770545920725),(7, 3, 257674669676),(6, 1, -2449972801146),(5, 3, -11818760932064),(4, 1, -5115863990152),(3, 2, -10538457981922),(2, 1, -5288477086741),(1, 1, -7831197279427),(0, 1, -7720965314231)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,102,[]⟩]
def batchB001 : List Choice := [⟨3,36,[]⟩,⟨5,38,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 9261076965854290541355673805263342817978742493265200255020725886854322493270140834043060387526037131730724155760655070216974985035225116400146327210591871990069341820738088583580787545537530043186047163226468880738592015113096050159472184254512157060331368114576529860104943140006745944261113295857745612073376739279782858342726900894715288031087204254232426575886406983712417730802637745727782919349789016798273582258288980863405531084890239908664644023869167746904776292356673294157632501744572055832247333706397442002341826599959427509616404376571793688489905285946519806399877202771715952690487351708680214)] 10 121090042920307990281117491009538)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 13, 6017883920701406803874089648307433938672271111502244835900014712341095640434794572526388831891455384810829879311610891004635210398060168230271316316443568201521762481349723393635382156850217801520750490172927588254051128100643038671774140698710882288915181536941251648004211073961807341655099536321621996617589493397510932313377729146086520199731521273352818548037337132870526211850740442632074835201150367115247530778115815469208349515090771990)] 2 194623),(Sparse.frame 127 [(2251799813685248, 18, 9261076965854290541355673805263342817978742493265200255020725886854322493270140834043060387526037131730724155760655070216974985035225116400146327210591871990069341820738088583580787545537530043186047163226468880738592015113096050159472184254512157060331368114576529860104943140006745944261113295857745612073376739279782858342726900894715288031087204254232426575886406983712417730802637745727782919349789016798273582258288980863405531084890239908664644023869167746904776292356673294157632501744572055832247333706397442002341826599959427509616404376571793688489905285946519806399877202771715952690487351708680214)] 4 1641076095007)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 102 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R06585

namespace NOTTKernel.R06585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06585
