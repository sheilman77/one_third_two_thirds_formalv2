import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019104260807,[],[[245511487191200000,0,5,6],[189581024491900000,4,1,2],[17127961498820000,7,4,5],[196813936664300000,4,5,6],[72329121724000000000,5,3,6],[1895810244919000000,27,8688],[23880326010000000,1,0],[23880326010000000,1,1],[23880326010000000,1,2],[23880326010000000,1,3],[23880326010000000,1,4],[23880326010000000,1,5],[23880326010000000,1,6],[23880326010000000,1,7]]⟩
def wire : List Int := (([8,6,-15328714177698,23,0,0,0,2052929491554,-11374861469514,0,1,1,0,2260885566508,-11374861469514,1,0,-207956074954,2,1,1,16716228204,0,1,0,2036213263350,3,2,1,224672303158,0,2,2,-415912149908,1,4072426526700,5,2,1,4016292792996,-11374861469514,1,1,-3510814452976,7,3,1,2549075558591] ++ [0,2,5,4401651703215,3,-6973209766299,9,2,1,2113839290459,-11374861469514,1,1,294092552098,11,3,1,77626027109,0,2,9,6108639790050,3,441138828147,13,3,1,4012527062839,-11374861469514,2,9,-5696063317140,5,11297190471,15,4,1,2545309828434,0,3,13,5868868937620,11,-9870735205300,7,15062920628,23,4]) ++ ([1,408175893055,0,1,7,8563598662144,31,5,1,404410162898,0,2,23,18828650785,15,10704498327680,39,4,1,2148063763338,0,1,7,1604047181012,47,5,1,2144298033181,0,2,39,18828650785,15,2005058976265,55,5,1,7164097802,0,2,39,10704498327680,23,2005058976265,63,6,1,3398367645] ++ ([0,3,55,22594380942,47,12845397993216,31,2406070771518,77,4,1,5907326972714,-11374861469514,1,13,-5124084767588,79,5,1,4440109738309,0,2,77,7336086172025,15,-7018884677463,95,6,1,2299210072773,0,2,79,12845397993216,31,-8913684587338,111,6,1,4039097943056,0,2,79,2406070771518,47,-11368799459250,127,7] ++ [1,1898198277520,0,3,111,14986297658752,95,2807082566771,63,-13263599369125,223,7,1,401011795253,0,1,95,13287387942640,255,8,1,0,0,2,223,3208094362024,127,15185586220160])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255],23,255,-15328714177698,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2052929491554,-11374861469514,7160330217529,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] [⟨1,2260885566508,-11374861469514,9612455630787,[(0, -207956074954)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,16716228204,0,5124116954179,[(0, 2036213263350)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,224672303158,0,5540029104087,[(2, -415912149908),(1, 4072426526700)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4016292792996,-11374861469514,16914890573601,[(1, -3510814452976)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2549075558591,0,12513238870386,[(5, 4401651703215),(3, -6973209766299)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2113839290459,-11374861469514,11270460534983,[(1, 294092552098)],[9,11,13,15,31,47,63,77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,77626027109,0,5161820744933,[(9, 6108639790050),(3, 441138828147)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4012527062839,-11374861469514,20901424887853,[(9, -5696063317140),(5, 11297190471)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2545309828434,0,15032555950233,[(13, 5868868937620),(11, -9870735205300),(7, 15062920628)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,408175893055,0,3949640208242,[(7, 8563598662144)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,404410162898,0,4328057622553,[(23, 18828650785),(15, 10704498327680)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2148063763338,0,12649079559657,[(7, 1604047181012)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2144298033181,0,14767384844251,[(39, 18828650785),(15, 2005058976265)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,7164097802,0,1944581231977,[(39, 10704498327680),(23, 2005058976265)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3398367645,0,1921986851035,[(55, 22594380942),(47, 12845397993216),(31, 2406070771518)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,5907326972714,-11374861469514,36676966469905,[(13, -5124084767588)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4440109738309,0,29340880297880,[(77, 7336086172025),(15, -7018884677463)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2299210072773,0,16495482304664,[(79, 12845397993216),(31, -8913684587338)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4039097943056,0,30171883878912,[(79, 2406070771518),(47, -11368799459250)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1898198277520,0,15185586220160,[(111, 14986297658752),(95, 2807082566771),(63, -13263599369125)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,401011795253,0,3208094362024,[(95, 13287387942640)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 3208094362024),(127, 15185586220160)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(22, 91, 172581769488985),(21, 21, -14631615404319),(20, 70, -943147632120400),(19, 21, -515540467262487),(18, 21, -293666762199759),(17, 10, -236695237024945),(16, 2, -72972721007055),(15, 28, -136220605058637),(14, 6, -38898209209135),(13, 11, -177849143900972),(12, 3, -48952767782183),(11, 11, -87374974646256),(10, 3, -28074113338787),(9, 8, -144993333881264),(8, 2, -62724551471879),(7, 3, -33424317044418),(6, 1, -26617439170068),(5, 3, -53764909325219),(4, 1, -30422346175142),(3, 2, -25172656790208),(2, 1, -13292500914348),(1, 1, -26911531722166),(0, 1, -26703575647212)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,171,[]⟩]
def batchB001 : List Choice := [⟨3,79,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩,⟨9,38,[]⟩,⟨11,10,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1419553151541691044126480672031473783403314414192308574442409603324521976431658016360987682589612687812923651492845469883799489835418640488227799270799876106388070252361439893563504091075199584981788324631234317504720480207398685847009355921304470719937793346774645987382191996229838206778910807386496044251718207083263680892185627177436494833302444609087823302719661209922420925659969167083658259864415905725696420940755457319749114234185998645642342002258691873768359199180547245399886848164653082017921529705958528218844236258464230760551841325497254998451098233511222173322390439547230165121073810812950)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 8, 572824584316556436619897242613357348098890666439303677509191386133139739385938494909510006110187021620923594789803654399305255261172470047109400278924627349179082377034605652565918358559689365374580749487880233888799260264640023218203069613118647992342)] 1 63),(Sparse.frame 125 [(18014398509481984, 8, 15525870627050831900980286848592189525467217790386985507276237847527808256863507885577164814101409766800547374708795829729836959809891644162694643848280781757861751348605490427382041768110272184797051376189602724303414253312024556958950175389766601404763952611679560001575624193544214)] 3 264353823),(Sparse.frame 126 [(36028797018963968, 16, 232874873341505248705553699427205542023477311578283731311870747517371332249660299029744006869162546395087284367290540998927929409184376489631500260685317105831709192355746409539194530873950054331477133177704607514877060683612971395940160862647046772103559523556522999267637667146906519269273554732184950612403513328605813747268937293126690594416992850348704302557147347840391237516086479968944865160396250637684194958531279040788753748206507164001483977459507009328270745049439945034967211940342402014107933071230120705086953638196193062833965236134309332895757376981470303146006)] 5 1108780364412959),(Sparse.frame 127 [(18014398509481984, 17, 1419553151541691044126480672031473783403314414192308574442409603324521976431658016360987682589612687812923651492845469883799489835418640488227799270799876106388070252361439893563504091075199584981788324631234317504720480207398685847009355921304470719937793346774645987382191996229838206778910807386496044251718207083263680892185627177436494833302444609087823302719661209922420925659969167083658259864415905725696420940755457319749114234185998645642342002258691873768359199180547245399886848164653082017921529705958528218844236258464230760551841325497254998451098233511222173322390439547230165121073810812950)] 9 19505870453148144401771419655)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 171 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 75 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R05748

namespace NOTTKernel.R05748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05748
