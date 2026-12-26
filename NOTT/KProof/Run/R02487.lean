import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,31,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002721097136,[],[[219305036860300000,0,1,2],[335856991853100000,0,2,3],[399616444861700000,0,3,4],[12916667119500000,0,5,6],[1696140759110000000,1,7],[1537746542850000,7,6,7],[3401371420000000,1,0],[3401371420000000,1,1],[3401371420000000,1,2],[3401371420000000,1,3],[3401371420000000,1,4],[3401371420000000,1,5],[3401371420000000,1,6]]⟩
def wire : List Int := (([8,2,-4778318364521,30,0,0,0,171995035904,0,0,1,1,0,171654898762,0,1,0,340137142,2,1,1,171654898762,0,1,0,340137142,3,2,1,171314761620,0,2,2,680274284,1,680274284,5,2,1,171314761620,0,1,1,2193730642887,7,3,1,170974624478] ++ ([0,2,5,1020411426,3,1020411426,9,2,1,171314761620,0,1,1,3359250192815,11,3,1,170974624478,0,2,9,1020411426,3,3359590329957,13,3,1,170974624478,0,2,9,2194070780029,5,1020411426,15,4,1,170634487336,0,3,13,1360548568,11,1360548568,7,1360548568,19,3] ++ [1,209195314801,0,1,3,3882522789074,23,4,1,208855177659,0,2,19,1360548568,7,3844642235893,27,4,1,208855177659,0,2,19,3359930467099,11,-151522212724,31,5,1,208515040517,0,3,27,1700685710,23,1700685710,15,-189402765905,37,3,1,170974624478,0,1,5,1020411426,39,4])) ++ (([1,170634487336,0,2,37,1360548568,7,1360548568,45,4,1,170634487336,0,2,37,1360548568,13,1360548568,47,5,1,170294350194,0,3,45,1700685710,39,1700685710,15,1700685710,55,5,1,208515040517,0,2,39,3806761682712,23,1700685710,63,6,1,208174903375,0,3,55,2040822852] ++ [47,-227283319086,31,2040822852,95,6,1,16179558768,0,1,31,1283179561689,127,7,1,15839421626,0,2,95,2380959994,63,1346348372243,147,4,1,193355893175,0,1,19,63357686504,151,5,1,193015756033,0,2,147,1700685710,23,79197108130,155,5,1,193015756033,0,2,147,3360270604241]) ++ ([27,79197108130,159,6,1,192675618891,0,3,155,2040822852,151,2040822852,31,95036529756,183,6,1,192675618891,0,2,151,2040822852,55,95036529756,191,7,1,192335481749,0,3,183,2380959994,159,2380959994,63,110875951382,223,7,1,340137142,0,2,159,1475515043438,95,110875951382,255,8] ++ [1,0,0,3,223,2721097136,191,1538683853992,127,126715373008])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,147,151,155,159,183,191,223,255],30,255,-4778318364521,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,171995035904,0,1210775215722,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,171654898762,0,1210435078580,[(0, 340137142)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩] [⟨2,171654898762,0,1210435078580,[(0, 340137142)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,171314761620,0,1209754804296,[(2, 680274284),(1, 680274284)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,171314761620,0,1209754804296,[(1, 2193730642887)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,170974624478,0,1208734392870,[(5, 1020411426),(3, 1020411426)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,171314761620,0,1209754804296,[(1, 3359250192815)],[9,11,13,15,27,31,45,47,63,95,127,155,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,170974624478,0,1208734392870,[(9, 1020411426),(3, 3359590329957)],[11,15,27,31,47,63,95,127,155,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,170974624478,0,1208734392870,[(9, 2194070780029),(5, 1020411426)],[13,15,31,45,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,170634487336,0,1207373844302,[(13, 1360548568),(11, 1360548568),(7, 1360548568)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,209195314801,0,1399837844485,[(3, 3882522789074)],[19,23,27,31,55,63,95,127,147,151,155,159,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,208855177659,0,1398477295917,[(19, 1360548568),(7, 3844642235893)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,208855177659,0,1398477295917,[(19, 3359930467099),(11, -151522212724)],[27,31,63,95,127,155,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,208515040517,0,1396776610207,[(27, 1700685710),(23, 1700685710),(15, -189402765905)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,170974624478,0,1248841660443,[(5, 1020411426)],[37,39,45,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,170634487336,0,1247481111875,[(37, 1360548568),(7, 1360548568)],[39,47,55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,170634487336,0,1247481111875,[(37, 1360548568),(13, 1360548568)],[45,47,63,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,170294350194,0,1245780426165,[(45, 1700685710),(39, 1700685710),(15, 1700685710)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,208515040517,0,1475104568103,[(39, 3806761682712),(23, 1700685710)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,208174903375,0,1473063745251,[(55, 2040822852),(47, -227283319086),(31, 2040822852)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,16179558768,0,113597048518,[(31, 1283179561689)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,15839421626,0,126715373008,[(95, 2380959994),(63, 1346348372243)],[127,255]⟩]) (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨22,193355893175,0,1481977649136,[(19, 63357686504)],[147,151,155,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,193015756033,0,1480276963426,[(147, 1700685710),(23, 79197108130)],[151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,193015756033,0,1480276963426,[(147, 3360270604241),(27, 79197108130)],[155,159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,192675618891,0,1478236140574,[(155, 2040822852),(151, 2040822852),(31, 95036529756)],[159,191,223,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,192675618891,0,1541064813986,[(151, 2040822852),(55, 95036529756)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,192335481749,0,1538683853992,[(183, 2380959994),(159, 2380959994),(63, 110875951382)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,340137142,0,2721097136,[(159, 1475515043438),(95, 110875951382)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 2721097136),(191, 1538683853992),(127, 126715373008)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,147,151,155,159,183,191,223]⟩
def initial : Sparse.Cells := [(29, 200, 89800612200408),(28, 50, 32372521518751),(27, 90, -82296944713148),(26, 16, -4649220150258),(25, 32, -18086774990467),(24, 7, 5676312892668),(23, 7, -3652132822595),(22, 2, -1662834955034),(21, 60, -6495488701755),(20, 18, 1247047994326),(19, 42, -64332025610179),(18, 9, -1866701855431),(17, 15, -37260992069386),(16, 3, -4387029954963),(15, 4, -14713567235198),(14, 1, -2583227173066),(13, 18, -21850184116076),(12, 5, 222621098570),(11, 5, -2388684779631),(10, 2, -1789550328042),(9, 8, -18185905164875),(8, 2, -1807884427601),(7, 3, -4253122869414),(6, 1, -1418728034564),(5, 3, -12135782256404),(4, 1, -2584247584492),(3, 2, -9554595906190),(2, 1, -4777978227379),(1, 1, -4777978227379),(0, 1, -4778318364521)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [106,120,138,148]
def batchB000 : List Choice := [⟨2,153,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,62,[50,58]⟩]
def batchB002 : List Choice := [⟨5,72,[37,44,66,70]⟩]
def batchB003 : List Choice := [⟨7,58,[14,15,30,31,34,37,38,42,49,50,53]⟩,⟨9,6,[]⟩,⟨11,11,[]⟩,⟨13,17,[9,12,16]⟩]
def batchB007 : List Choice := [⟨15,26,[1,7,8,11,17,18,19,20,24,25]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,15,[9,13]⟩,⟨39,9,[4]⟩,⟨45,28,[1,5,6,7,8,9,11,17,18,19,20,21,24,25,26,27]⟩]
def batchB015 : List Choice := [⟨47,22,[1,2,5,6,7,8,11,12,13,14,15,18,19,20,21]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨147,0,[]⟩,⟨151,0,[]⟩,⟨155,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB007 batchB015)))⟩
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 23, 974570735783120164366055668794504927493660505312151219406928179275454605529106815318880139310054913157896040529393474866417804410930281361450067243149011826137732669258926499564749056890519627669904433776808788337555590349719162832195474021301235870324548937077152458000457012223726856781159819915037414260803881754464947695330351605348167994824616688449130737105613757536201096812391352185814926814482938420065644694455737343990069673920743698385185050079365594312844892444296420915068287324818727039134075668976669190116421170863809608588169308228498670105259114270624534228787823628455198797843092134994718905772541695440602901277292042438889869510532912838180581852351922116613840637020079630018361584750712745252236376816939453869998930992863007691061739395639091647902732317)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 22, 810149382957878943040983882998453492990444542306066291075863950559637586955721027709314423682170983023316513461155083377435674232562952646867427531447529636424935002122969338598108115459361242303773505859689108179510552376589318023827351007158885977353577499024603163738267520110334666913899421440066026861095356012011165973408153560064482652779006480966449107101989341848802652724030414076062428484386567395203363743916923802430676771563106502060007331582403697274133847372413428553164863611414341217231519871426622925841298125693978257227591522832352567763205346234488218954112195458126764185446588343329218505660794734131671132467600390001939358783989930079570282222341006326424206580600551328605851993935517735498435192181507267438147077062756406811959127609884528669)] 3 197212175),(Sparse.frame 127 [(2251799813685248, 23, 974570735783120164366055668794504927493660505312151219406928179275454605529106815318880139310054913157896040529393474866417804410930281361450067243149011826137732669258926499564749056890519627669904433776808788337555590349719162832195474021301235870324548937077152458000457012223726856781159819915037414260803881754464947695330351605348167994824616688449130737105613757536201096812391352185814926814482938420065644694455737343990069673920743698385185050079365594312844892444296420915068287324818727039134075668976669190116421170863809608588169308228498670105259114270624534228787823628455198797843092134994718905772541695440602901277292042438889869510532912838180581852351922116613840637020079630018361584750712745252236376816939453869998930992863007691061739395639091647902732317)] 5 827167814473735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 153 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 57 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB007 passB015)))
end NOTTKernel.R02487

namespace NOTTKernel.R02487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,31,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02487
