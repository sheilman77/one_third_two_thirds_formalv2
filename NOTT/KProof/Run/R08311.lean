import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003406116208,[],[[348207933116000000,0,3,4],[372163206118100000,0,4,5],[266570795105600000,0,5,6],[1310064211290000000,1,7],[4257645260000000,1,0],[4257645260000000,1,1],[4257645260000000,1,2],[4257645260000000,1,3],[4257645260000000,1,4],[4257645260000000,1,5],[4257645260000000,1,6]]⟩
def wire : List Int := (([8,7,-4535620031678,23,0,0,0,133986772811,0,0,1,1,0,133561008285,0,1,0,425764526,2,1,0,133561008285,0,1,0,425764526,3,2,1,133135243759,0,2,2,851529052,1,851529052,5,2,1,133135243759,0,1,1,851529052,7,3,1,132709479233] ++ [0,2,5,1277293578,3,1277293578,11,3,1,132709479233,0,1,3,1277293578,15,4,1,132283714707,0,2,11,1703058104,7,1703058104,21,3,1,132709479233,0,1,5,3483356624738,23,4,1,132283714707,0,2,21,1703058104,7,3483782389264,31,5,1,131857950181,0,2]) ++ ([23,2128822630,15,2128822630,37,3,1,132709479233,0,1,5,3722909354759,39,4,1,132283714707,0,2,37,1703058104,7,3723335119285,47,5,1,131857950181,0,2,39,2128822630,15,3723760883811,53,4,1,132283714707,0,2,37,3483782389264,21,1703058104,55,5,1,131857950181,0,3] ++ ([53,2128822630,39,3484208153790,23,2128822630,63,6,1,131432185655,0,3,55,2554587156,47,2554587156,31,2554587156,79,5,1,131857950181,0,1,15,2667836773686,95,6,1,131432185655,0,2,79,2554587156,31,2668262538212,111,6,1,131432185655,0,2,79,3724186648337,47,2554587156,127,7] ++ [1,131006421129,0,3,111,2980351682,95,2980351682,63,2980351682,239,7,1,425764526,0,1,111,917044947903,255,8,1,0,0,2,239,3406116208,127,1048051369032])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255],23,255,-4535620031678,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,133986772811,0,1059972775760,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩] [⟨1,133561008285,0,1059547011234,[(0, 425764526)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,133561008285,0,1059547011234,[(0, 425764526)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,133135243759,0,1058695482182,[(2, 851529052),(1, 851529052)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,133135243759,0,1058695482182,[(1, 851529052)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,132709479233,0,1057418188604,[(5, 1277293578),(3, 1277293578)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,132709479233,0,1057418188604,[(3, 1277293578)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,132283714707,0,1055715130500,[(11, 1703058104),(7, 1703058104)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,132709479233,0,1057418188604,[(5, 3483356624738)],[21,23,31,53,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,132283714707,0,1055715130500,[(21, 1703058104),(7, 3483782389264)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,131857950181,0,1053586307870,[(23, 2128822630),(15, 2128822630)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,132709479233,0,926837532001,[(5, 3722909354759)],[37,39,47,53,55,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,132283714707,0,925134473897,[(37, 1703058104),(7, 3723335119285)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,131857950181,0,923005651267,[(39, 2128822630),(15, 3723760883811)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,132283714707,0,1055715130500,[(37, 3483782389264),(21, 1703058104)],[53,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,131857950181,0,1053586307870,[(53, 2128822630),(39, 3484208153790),(23, 2128822630)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,131432185655,0,1051031720714,[(55, 2554587156),(47, 2554587156),(31, 2554587156)],[63,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,131857950181,0,1053586307870,[(15, 2667836773686)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,131432185655,0,1051031720714,[(79, 2554587156),(31, 2668262538212)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,131432185655,0,920451064111,[(79, 3724186648337),(47, 2554587156)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,131006421129,0,1048051369032,[(111, 2980351682),(95, 2980351682),(63, 2980351682)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,425764526,0,3406116208,[(111, 917044947903)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 3406116208),(127, 1048051369032)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 70, 37839528249124),(21, 14, 14896512209608),(20, 56, -35795546253188),(19, 14, 2057882938966),(18, 14, -12125277033424),(17, 5, -9317628063660),(16, 28, -25895051852922),(15, 10, 8136617979625),(14, 2, 1623065950665),(13, 9, -7268413523463),(12, 4, -3238921300948),(11, 1, -811433383341),(10, 9, -26834784749452),(9, 4, -4197132221032),(8, 1, -1050986113362),(7, 5, -22656811932090),(6, 2, -9066130889044),(5, 3, -13599196333566),(4, 1, -4534342738100),(3, 2, -9068685476200),(2, 1, -4535194267152),(1, 1, -4535194267152),(0, 1, -4535620031678)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [82]
def hB000P00000_2 : List Nat := [113,121,139]
def batchB000 : List Choice := [⟨3,146,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,56,[]⟩,⟨7,33,[]⟩]
def hB003P00000_1 : List Nat := [1,2,27,28,51,52,68,77,78,88,89]
def batchB003 : List Choice := [⟨11,104,(HAppend.hAppend hB003P00000_1 [])⟩]
def batchB004 : List Choice := [⟨15,24,[15]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,3,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 16, 31008052135734371362401478494362369753732349801425268523988379727542408671044675589611200907786493121104721589390010956694733967223103981266101119535266940605914537903548619502305669301511333741306242921060907640581502712153733884598079524960999365175465011616043261601545564833088043464092380957437667804155769524742692047530144906030746187892926318737013355263766260157381827396260079684313443135495364093809363284439388983005925488875958127848824809745539766049295757353451048965721964545511253077602940550951796448456726)] 7 5830288424748980385795)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 5, 607724586584083274124976741559391367604736138428609181976917821824067036807947543808520194939340508543909335206058988722269265775973164398710671854063044127844339734)] 1 63),(Sparse.frame 125 [(4503599627370496, 11, 149753393436495832736434066223953753191921418970432062574780333490469959562874407802235278692641156438948334896025865047810576864724219715273000025954148231157095278923317155852112143511561300982797417554463951121857131484517799699116180806195014589419158599300829226441164933600082924466012709993489504706450435375337720882238098277857562274782393675840582461504549441390911510)] 3 331479087),(Sparse.frame 126 [(2251799813685248, 11, 2296209932449932094278143703974290069551485738083487891131017343643157419397920745738664656865460663643464309550521751380329204939719865970369553096673299391003504181848798951158293261437631425542948978035822049517895641715445215513431271966031169054219501164687861895920029615702688700936323712329482220113623568875437161501831568447396208461039216381537535350756031250454)] 5 1390324060583951),(Sparse.frame 127 [(562949953421312, 16, 31008052135734371362401478494362369753732349801425268523988379727542408671044675589611200907786493121104721589390010956694733967223103981266101119535266940605914537903548619502305669301511333741306242921060907640581502712153733884598079524960999365175465011616043261601545564833088043464092380957437667804155769524742692047530144906030746187892926318737013355263766260157381827396260079684313443135495364093809363284439388983005925488875958127848824809745539766049295757353451048965721964545511253077602940550951796448456726)] 4 678734903311)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 146 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 269180016193746606547586735794329729961259432401417298258584096176923821932139369657267642799512214177557189046452375659219006855972254470125496389834044135050811710424938070260526340093060535651819556896746920615777370105857879713801418401233476231738325746755326467802673954905164858848591134259925764653673100465250289682632506650607107988515959066783408150)] 7 7012610131685705545739)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 3, 303203446979681186182470637432702293666649607403926941119922710753014906784455878658795782119446)] 2 260159),(Sparse.frame 127 [(562949953421312, 11, 269180016193746606547586735794329729961259432401417298258584096176923821932139369657267642799512214177557189046452375659219006855972254470125496389834044135050811710424938070260526340093060535651819556896746920615777370105857879713801418401233476231738325746755326467802673954905164858848591134259925764653673100465250289682632506650607107988515959066783408150)] 4 816375265327)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  Sparse.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 104 :=
  Sparse.segment view sB003P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R08311

namespace NOTTKernel.R08311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08311
