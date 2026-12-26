import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,7],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003310621006,[],[[521393688061900000,0,2,3],[36377360143800000,0,4,5],[402023652109000000,0,5,6],[664208379300000,4,4,5],[165703093380000,7,5,6],[18942030186100000000,25,6,20,157],[4729458580000000,1,0],[4729458580000000,1,1],[4729458580000000,1,2],[4729458580000000,1,3],[4729458580000000,1,4],[4729458580000000,1,5],[4729458580000000,1,6]]⟩
def wire : List Int := (([7,4,-6186375087821,22,0,0,0,382151224726,0,0,1,1,1,381678278868,0,1,0,472945858,2,1,1,381678278868,0,1,0,472945858,3,2,1,381688876711,0,2,2,-21195686,1,-21195686,5,2,1,381205333010,0,1,1,945891716,7,3,1,385334481239] ++ [0,2,5,-12387444687,3,-10936813584,9,2,1,381205333010,0,1,1,5214882772335,11,3,1,381215930853,0,2,9,-31793529,3,5215355718193,13,3,1,380732387152,0,2,9,1418837574,5,1418837574,15,4,1,385345079082,0,3,13,-18450767720,11,-16516592916,7,-42391372,19,3]) ++ ([1,374090303360,0,1,3,22795720053,23,4,1,377735907888,0,2,19,-14582418112,7,30394293404,27,4,1,373617357502,0,2,19,5215828664051,11,30394293404,31,5,1,377746505731,0,3,27,-20645741145,23,-52989215,15,37992866755,47,5,1,370341813593,0,1,15,438789928883,63,6] ++ ([1,362743240242,0,2,47,45591440106,31,90019592934,71,4,1,22591240997,0,1,7,5471209482058,79,5,1,22601838840,0,2,71,-52989215,15,5833952722300,87,5,1,14992667646,0,2,71,37992866755,23,5833952722300,95,6,1,15003265489,0,3,87,-63587058,79,45591440106,31,6196695962542] ++ [111,6,1,7598573351,0,2,79,453793194372,47,2176459441452,127,7,1,0,0,3,111,53190013457,95,105022858423,63,2539202681694])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,71,79,87,95,111,127],22,127,-6186375087821,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,382151224726,0,2637834337526,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩] [⟨1,381678278868,0,2637361391668,[(0, 472945858)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,381678278868,0,2637361391668,[(0, 472945858)],[2,3,7,11,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend [⟨3,381688876711,0,2637382587354,[(2, -21195686),(1, -21195686)],[3,7,11,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,381205333010,0,2647176134130,[(1, 945891716)],[5,7,13,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,385334481239,0,2659563578817,[(5, -12387444687),(3, -10936813584)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,381205333010,0,2638939033358,[(1, 5214882772335)],[9,11,13,15,27,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,381215930853,0,2638970826887,[(9, -31793529),(3, 5215355718193)],[11,15,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,380732387152,0,2648764373663,[(9, 1418837574),(5, 1418837574)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,385345079082,0,2667215141383,[(13, -18450767720),(11, -16516592916),(7, -42391372)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,374090303360,0,2614586867301,[(3, 22795720053)],[19,23,27,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,377735907888,0,2629169285413,[(19, -14582418112),(7, 30394293404)],[23,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,373617357502,0,2608576533483,[(19, 5215828664051),(11, 30394293404)],[27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,377746505731,0,2629222274628,[(27, -20645741145),(23, -52989215),(15, 37992866755)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,370341813593,0,2229649454909,[(15, 438789928883)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,362743240242,0,2539202681694,[(47, 45591440106),(31, 90019592934)],[63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,22591240997,0,142952138120,[(7, 5471209482058)],[71,79,87,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,22601838840,0,150614298529,[(71, -52989215),(15, 5833952722300)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,14992667646,0,104959271365,[(71, 37992866755),(23, 5833952722300)],[87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,15003265489,0,105022858423,[(87, -63587058),(79, 45591440106),(31, 6196695962542)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,7598573351,0,53190013457,[(79, 453793194372),(47, 2176459441452)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 53190013457),(95, 105022858423),(63, 2539202681694)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,71,79,87,95,111]⟩
def initial : Sparse.Cells := [(21, 82, 56406726262703),(20, 19, 12921813695301),(19, 37, 59930170201611),(18, 8, -3748994528065),(17, 11, 15751060427029),(16, 3, -2177435551226),(15, 26, -87360983375587),(14, 8, -25232647401436),(13, 18, -64113420167811),(12, 5, -4715601428947),(11, 5, -30855301188604),(10, 2, -12326255235192),(9, 8, -28742966832500),(8, 2, -7153137944727),(7, 3, -2912186402069),(6, 1, -971019369628),(5, 3, -18591063997400),(4, 1, -6184956250247),(3, 2, -12371846675298),(2, 1, -6185902141963),(1, 1, -6185902141963),(0, 1, -6186375087821)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,93,[28,51,53,76,79,81,82]⟩]
def batchB001 : List Choice := [⟨2,66,[49,52,54,55,60,62]⟩]
def batchB002 : List Choice := [⟨3,41,[24,27,29,30,35,37]⟩]
def hB003P00000_1 : List Nat := [1,2,3,24,25,28,30,39,42,60,61,64,66,67,69,87,88,91,93,94,96]
def hB003P00000_2 : List Nat := [100,101,104,106,109,110,113,115,121,122,127,128,131,133,134,139,140,155,156,158,160,161,168,171,172,177,178,181,183,184,189]
def hB003P00000_3 : List Nat := [193,194,197,199,202,203,206,208,214,215,220,221,224,226,227,229,230,231,236,237,239,240,244,245,249,250]
def batchB003 : List Choice := [⟨5,253,(HAppend.hAppend hB003P00000_1 (HAppend.hAppend hB003P00000_2 hB003P00000_3))⟩]
def batchB004 : List Choice := [⟨7,90,[1,2,13,16,28,29,32,34,35,46,52,53,58,59,62,64,65,67,68,69,74,75,79,80,81,83,84,85,87,88,89]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩]
def batchB007 : List Choice := [⟨13,8,[4,7]⟩,⟨15,7,[3,6]⟩,⟨19,13,[10,12]⟩,⟨23,15,[1,7,10,11,13,14]⟩,⟨27,3,[]⟩,⟨31,3,[2]⟩,⟨47,4,[1,3]⟩,⟨63,2,[1]⟩]
def batchB015 : List Choice := [⟨71,86,(steps [(8,69,0,29384010526850221613024447945324021845626902772208498113811017)])⟩,⟨79,0,[]⟩]
def batchB017 : List Choice := [⟨87,11,[1,2,3,4,5,6,7,8]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB007) (HAppend.hAppend batchB015 batchB017)))⟩
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 6514067276646139687637593452607213063188960953377445441330917858224535071734992846364022968706216323386567640503900170264243201239689887479941081474493078142240181998881018260975823673256995470108234237457454119493375675681532571838037613673522328030050523167549190104195212914903941940658130452079316490956006670979898506078416795235867592128972358132026741610362397054307676923798207948023196338207217807270356342226219239054537828664568786822291821185887813238805)] 10 55164784069385229113504965867525)]
theorem rootB003 : Sparse.beginGate view 5 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 9, 2444314474815662626699089099999039812238199822142729887302612044883047800992194760284209628839255407666792908729565741890089135019852636702990960697998808074993879385560427168282441063447473034192411990005547886974165450447104054564513946798423636173966268314513827543361111553585148922537391358732337854021653)] 5 1108711577778189),(Sparse.frame 126 [(2251799813685248, 14, 816876812950431484038925875913046514449094666636067876654741486469387358878783330779416569060153105369121245083199691959274003985942422732841210632477626501829474479915380259816007097944263021893813358470051600120023434242258338389208995154266322436703194790915352028064946083010069089744720369737608266354563610487957030362134917057940185982863146357534211673471275090791280354538196607638979247635154498628204416996755748068743134666493784301434661133296621023728905912341)] 6 2559153299924236303),(Sparse.frame 127 [(1125899906842624, 14, 6514067276646139687637593452607213063188960953377445441330917858224535071734992846364022968706216323386567640503900170264243201239689887479941081474493078142240181998881018260975823673256995470108234237457454119493375675681532571838037613673522328030050523167549190104195212914903941940658130452079316490956006670979898506078416795235867592128972358132026741610362397054307676923798207948023196338207217807270356342226219239054537828664568786822291821185887813238805)] 9 26935929721379506403078596615)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB003P00000_2 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 9, 13786027547830388378831151719238412163381068937536010328041227783703102618359893449283495609281922145408956886071016976109443941592305027074058685889592551728223652049600012043518785007889912403532224614156245520897081397907833581171719333809218398314097830173525361998898791093793804813646377659347623957)] 2 129071),(Sparse.frame 127 [(1125899906842624, 14, 6514067276646139687637593452607213063188960953377445441330917858224535071734992846364022968706216323386567640503900170264243201239689887479941081474493078142240181998881018260975823673256995470108234237457454119493375675681532571838037613673522328030050523167549190104195212914903941940658130452079316490956006670979898506078416795235867592128972358132026741610362397054307676923798207948023196338207217807270356342226219239054537828664568786822291821185887813238805)] 7 6422026090950848198671)]
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 sB003P00000_2 192 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 sB003P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_3 : Sparse.Segment view sB003P00000_2 192 hB003P00000_3 [] 253 :=
  FilterStep.segment view sB003P00000_2 192 hB003P00000_3 [] 61 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join passB003P00000_1 (Sparse.join passB003P00000_2 passB003P00000_3))
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB007) (Sparse.both passB015 passB017)))
end NOTTKernel.R00714

namespace NOTTKernel.R00714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,7],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00714
