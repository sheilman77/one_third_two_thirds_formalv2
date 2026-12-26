import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003234513447,[],[[220855759391600000,0,5,6],[316973410615800000,0,6,7],[401520902429200000,0,7,8],[1362510751200000,4,6,7],[2943518086800000,4,7,8],[2817194936270000000,32,8,200,1849,9245,3],[3593903830000000,1,0],[3593903830000000,1,1],[3593903830000000,1,2],[3593903830000000,1,3],[3593903830000000,1,4],[3593903830000000,1,5],[3593903830000000,1,6],[3593903830000000,1,7],[3593903830000000,1,8]]⟩
def wire : List Int := (([9,7,-8347429998260,28,0,0,0,566673500698,0,0,1,1,0,566314110315,0,1,0,359390383,2,1,0,566314110315,0,1,0,359390383,3,2,1,565954719932,0,2,2,718780766,1,718780766,5,2,1,565954719932,0,1,1,718780766,7,3,1,565595329549] ++ ([0,2,5,1078171149,3,1078171149,15,4,1,566227846993,0,1,7,-2530069776,23,4,1,568370728161,0,1,7,-11101594448,31,5,1,571146126773,0,2,23,-13876993060,15,-24591398900,47,5,1,565868456610,0,1,15,1796951915,63,6,1,570786736390,0,2,47,-29509678680] ++ [31,2156342298,79,5,1,551251441272,0,1,15,2283439622521,95,6,1,556169721052,0,2,79,-29509678680,31,2298416028242,111,6,1,550892050889,0,2,79,2156342298,47,89858434326,127,7,1,555810330669,0,3,111,-34427958460,95,2515732681,63,104834840047,151,5,1,549066475428,0,1])) ++ ([23,3266255369823,159,6,1,551841874040,0,2,151,-16652391672,31,3285559622556,191,7,1,551482483657,0,2,159,2515732681,63,3304863875289,223,7,1,536865468319,0,2,159,2313392433963,95,135129769131,255,8,1,536506077936,0,3,223,2875123064,191,119811245768,127,154434021864,287,6,1,34640048837] ++ ([0,1,31,7234245491908,319,7,1,34280658454,0,2,287,2515732681,63,7770751569844,351,7,1,19663643116,0,2,287,2313392433963,95,7770751569844,383,8,1,19304252733,0,3,351,2875123064,319,119811245768,127,8307257647780,415,7,1,15335796104,0,2,287,3304863875289,159,3755542545552,447,8] ++ [1,14976405721,0,3,415,2875123064,319,3324168128022,191,4292048623488,479,8,1,359390383,0,3,415,2328368839684,351,154434021864,223,4292048623488,511,9,1,0,0,4,479,3234513447,447,134787651489,383,173738274597,255,4828554701424])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511],28,511,-8347429998260,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,566673500698,0,5039842423591,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,566314110315,0,5039483033208,[(0, 359390383)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,566314110315,0,5039483033208,[(0, 359390383)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,565954719932,0,5038764252442,[(2, 718780766),(1, 718780766)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,565954719932,0,5038764252442,[(1, 718780766)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,565595329549,0,5037686081293,[(5, 1078171149),(3, 1078171149)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,566227846993,0,5040216151069,[(7, -2530069776)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,568370728161,0,5076102912573,[(7, -11101594448)],[23,31,63,95,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,571146126773,0,5089979905633,[(23, -13876993060),(15, -24591398900)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,565868456610,0,5038419199154,[(15, 1796951915)],[47,63,111,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,570786736390,0,5087823563335,[(47, -29509678680),(31, 2156342298)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,551251441272,0,4400903227386,[(15, 2283439622521)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,556169721052,0,4430412906066,[(79, -29509678680),(31, 2298416028242)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,550892050889,0,4948560764828,[(79, 2156342298),(47, 89858434326)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,555810330669,0,4982988723288,[(111, -34427958460),(95, 2515732681),(63, 104834840047)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨15,549066475428,0,3876552928433,[(23, 3266255369823)],[151,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,551841874040,0,3893205320105,[(151, -16652391672),(31, 3285559622556)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,551482483657,0,4426836274977,[(159, 2515732681),(63, 3304863875289)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,536865468319,0,4295283136935,[(159, 2313392433963),(95, 135129769131)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,536506077936,0,4828554701424,[(223, 2875123064),(191, 119811245768),(127, 154434021864)],[255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,34640048837,0,296065253046,[(31, 7234245491908)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,34280658454,0,293549520365,[(287, 2515732681),(63, 7770751569844)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,19663643116,0,157668535311,[(287, 2313392433963),(95, 7770751569844)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,19304252733,0,173738274597,[(351, 2875123064),(319, 119811245768),(127, 8307257647780)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,15335796104,0,137662774553,[(287, 3304863875289),(159, 3755542545552)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,14976405721,0,134787651489,[(415, 2875123064),(319, 3324168128022),(191, 4292048623488)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,359390383,0,3234513447,[(415, 2328368839684),(351, 154434021864),(223, 4292048623488)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 3234513447),(447, 134787651489),(383, 173738274597),(255, 4828554701424)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 210, 92214316686858),(26, 48, 59228927629518),(25, 48, 24512017653816),(24, 15, 971695823061),(23, 54, 39021795755832),(22, 15, 22275582298935),(21, 15, -12212164036239),(20, 6, -6822469152876),(19, 60, -336268637182914),(18, 18, -78517268638482),(17, 18, -91410038122080),(16, 9, -45834901185765),(15, 3, -15270359641761),(14, 24, -172256101586064),(13, 6, -42955068301248),(12, 9, -54719067280563),(11, 3, -18193092309651),(10, 9, -75341553408045),(9, 3, -25038020321469),(8, 6, -50227942104324),(7, 3, -25069125751230),(6, 3, -25043411177214),(5, 3, -25035820967886),(4, 1, -8346351827111),(3, 2, -16692703654222),(2, 1, -8347070607877),(1, 1, -8347070607877),(0, 1, -8347429998260)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [93]
def batchB000 : List Choice := [⟨3,98,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨5,92,[87]⟩]
def batchB002 : List Choice := [⟨7,61,[54]⟩]
def batchB003 : List Choice := [⟨15,42,[33,39,41]⟩,⟨23,40,[27,28,32,33,35,36,38,39]⟩]
def batchB005 : List Choice := [⟨31,36,[17,18,22,23,27,28,32,33]⟩,⟨47,18,[15,17]⟩,⟨63,10,[6,8,9]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,4,[3]⟩,⟨127,3,[2]⟩]
def batchB012 : List Choice := [⟨151,14,[9,10,11]⟩,⟨159,6,[5]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨287,57,[1,2,3,4,10,11,12,13,14,15,16,18,19,20,21,22,23,24,25,27,28,29,30,31,32,33,34,38,39,40,41,42,43,44,45,46,48,49,50,51,52,53,54,55,56]⟩,⟨319,8,[1,2,3,4,5,6,7]⟩,⟨351,0,[]⟩]
def batchB020 : List Choice := [⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB012 batchB020)))⟩
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 24, 4811605505023287597934206554433549670345021809209176109913078476533606292483913475642619666823275235032146162237344741912293881969954213787682350303607646273272584701396670941433148711109154954003302196345852494949953590999545661084811681034374173227519559952891208855484769608953940677446453786177524534617124495140728473408400366063969384317772227637450376365242305161227101623699358322016111063100077129339461992600693230137128590564010970379598122775046823070166393412777808846577823077485517139824305098209261548009864162707105494203083857476307680295479032643815535027464696254463473778558535761154142686945269936025912245057832096639374109225848475511385100646637786640773781238892789150426923317671941164620360298808007829733125142937964827351847242796235973797638169852825260471963557120184246960696344111803432368906267)] 18 62602358994348166720873898961998924678073452474082550364163)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 8, 2343838065896849467877410538532904492429095151127028530673977006829309067572728687137151585791455280637709332607207687184218670105299641154210541244862692793075807398793207714767353171507829429583060940687672434321273778327614345101332978279487547082330736242751849816810855432219)] 1 319),(Sparse.frame 127 [(4503599627370496, 24, 4811605505023287597934206554433549670345021809209176109913078476533606292483913475642619666823275235032146162237344741912293881969954213787682350303607646273272584701396670941433148711109154954003302196345852494949953590999545661084811681034374173227519559952891208855484769608953940677446453786177524534617124495140728473408400366063969384317772227637450376365242305161227101623699358322016111063100077129339461992600693230137128590564010970379598122775046823070166393412777808846577823077485517139824305098209261548009864162707105494203083857476307680295479032643815535027464696254463473778558535761154142686945269936025912245057832096639374109225848475511385100646637786640773781238892789150426923317671941164620360298808007829733125142937964827351847242796235973797638169852825260471963557120184246960696344111803432368906267)] 1 319)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB012 passB020)))
end NOTTKernel.R10272

namespace NOTTKernel.R10272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10272
