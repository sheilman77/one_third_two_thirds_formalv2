import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,15,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002307983631,[],[[293359847016200000,0,2,3],[271784731853200000,0,3,4],[212255037164800000,0,4,5],[208728239256900000,0,5,6],[1390099450420000000,1,7],[2884979540000000,1,0],[2884979540000000,1,1],[2884979540000000,1,2],[2884979540000000,1,3],[2884979540000000,1,4],[2884979540000000,1,5],[2884979540000000,1,6]]⟩
def wire : List Int := (([8,2,-4602666191936,25,0,0,0,141029430720,0,0,1,1,0,140740932766,0,1,0,288497954,2,1,1,140740932766,0,1,0,288497954,3,2,1,140452434812,0,2,2,576995908,1,576995908,5,2,1,140452434812,0,1,1,576995908,7,3,1,140163936858] ++ ([0,2,5,865493862,3,865493862,9,2,1,140452434812,0,1,1,2934175466070,11,3,1,140163936858,0,2,9,865493862,3,2934463964024,13,3,1,140163936858,0,2,9,865493862,5,865493862,15,4,1,139875438904,0,3,13,1153991816,11,1153991816,7,1153991816,18,2] ++ [1,140452434812,0,1,2,2718424314440,19,3,1,140163936858,0,2,18,865493862,3,2718712812394,23,4,1,139875438904,0,2,19,1153991816,7,2719001310348,27,4,1,139875438904,0,2,19,2934752461978,11,1153991816,31,5,1,139586940950,0,3,27,1442489770,23,1442489770,15,1442489770])) ++ ([39,4,1,139875438904,0,1,7,2123704363464,47,5,1,139586940950,0,2,39,1442489770,15,2123992861418,55,5,1,139586940950,0,2,39,2719289808302,23,1442489770,63,6,1,139298442996,0,3,55,1730987724,47,1730987724,31,1730987724,79,5,1,139586940950,0,1,15,2088724882339] ++ ([95,6,1,139298442996,0,2,79,1730987724,31,2089013380293,111,6,1,139298442996,0,2,79,2124281359372,47,1730987724,127,7,1,139009945042,0,3,111,2019485678,95,2019485678,63,2019485678,223,7,1,288497954,0,1,95,973069615294,255,8,1,0,0,2,223,2307983632] ++ [127,1112079560336])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,223,255],25,255,-4602666191936,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,141029430720,0,1120157503048,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨1,140740932766,0,1119869005094,[(0, 288497954)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,140740932766,0,1119869005094,[(0, 288497954)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,140452434812,0,1119292009186,[(2, 576995908),(1, 576995908)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,140452434812,0,1119292009186,[(1, 576995908)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,140163936858,0,1118426515324,[(5, 865493862),(3, 865493862)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,140452434812,0,1119292009186,[(1, 2934175466070)],[9,11,13,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,140163936858,0,1118426515324,[(9, 865493862),(3, 2934463964024)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,140163936858,0,1118426515324,[(9, 865493862),(5, 865493862)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,139875438904,0,1117272523508,[(13, 1153991816),(11, 1153991816),(7, 1153991816)],[15,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,140452434812,0,1119292009186,[(2, 2718424314440)],[18,19,23,27,31,55,63,95,127,223,255]⟩] [⟨11,140163936858,0,1118426515324,[(18, 865493862),(3, 2718712812394)],[19,23,27,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,139875438904,0,1117272523508,[(19, 1153991816),(7, 2719001310348)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,139875438904,0,1117272523508,[(19, 2934752461978),(11, 1153991816)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,139586940950,0,1115830033738,[(27, 1442489770),(23, 1442489770),(15, 1442489770)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,139875438904,0,1117272523508,[(7, 2123704363464)],[39,47,55,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,139586940950,0,1115830033738,[(39, 1442489770),(15, 2123992861418)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,139586940950,0,1115830033738,[(39, 2719289808302),(23, 1442489770)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,139298442996,0,1114099046014,[(55, 1730987724),(47, 1730987724),(31, 1730987724)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,139586940950,0,977108586650,[(15, 2088724882339)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,139298442996,0,975377598926,[(79, 1730987724),(31, 2089013380293)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,139298442996,0,1114099046014,[(79, 2124281359372),(47, 1730987724)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,139009945042,0,1112079560336,[(111, 2019485678),(95, 2019485678),(63, 2019485678)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,288497954,0,2307983632,[(95, 973069615294)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 2307983632),(127, 1112079560336)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(24, 115, 43779962623468),(23, 28, 22515844091964),(22, 87, -75551426759424),(21, 19, -6840042999978),(20, 28, -4730105136268),(19, 8, -8354056759808),(18, 40, -64156973877164),(17, 9, -10556771521902),(16, 11, -15499277980110),(15, 3, -7431692522244),(14, 20, -38170163884112),(13, 6, -1843554497808),(12, 6, -11291603363184),(11, 3, -5649263657040),(10, 1, -1883953379542),(9, 8, -25063855818520),(8, 2, -6268271938262),(7, 3, -5002010202150),(6, 1, -1668202227912),(5, 3, -13802805612636),(4, 1, -4601800698074),(3, 2, -9203601396148),(2, 1, -4602377693982),(1, 1, -4602377693982),(0, 1, -4602666191936)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,118,[]⟩]
def batchB001 : List Choice := [⟨3,74,[]⟩]
def batchB002 : List Choice := [⟨5,143,[]⟩]
def batchB003 : List Choice := [⟨7,43,[]⟩,⟨9,32,[]⟩,⟨11,16,[]⟩]
def batchB006 : List Choice := [⟨13,22,[]⟩,⟨15,12,[]⟩,⟨18,16,[]⟩,⟨19,11,[]⟩,⟨23,10,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩,⟨39,7,[]⟩,⟨47,2,[]⟩]
def batchB015 : List Choice := [⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB015)))⟩
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 20, 1533256435891455830322360036227793823624971309587002039735501124111319300644904183934476000824905979782516482533711012151748637680268754234398188242558351278925538953661805814030513844822307559204010163878302503115289706752242883769992059105166729002339081810801298519827373316315012981504296047547378380518494551283153782004126452673258890211832891947141354253978091214677274409921187044188114351660177195877093808152824091474777039623728690480549683480394576068778064251543757853851992258494701636065463675042522098352294211962977999023451758368994338433773463926520576830227158026254291341352773898590143608157804724088829005268598236807799824096004722972878254104)] 14 702773047234681209902905384643763387949389826)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 11, 79245389444211698427815430562882618813991534702133240173871121676400553920789782803854054134555972811321963209777452579836510100966095560643725882253230797128588543428788337380328014814410597609418996704352758776443509455584541911823463500669397450561600331026717118112740125361403810386205056765526203268949475183258026207668806006842114059663432462667273012895559516162482200)] 3 230733843),(Sparse.frame 127 [(1125899906842624, 20, 1533256435891455830322360036227793823624971309587002039735501124111319300644904183934476000824905979782516482533711012151748637680268754234398188242558351278925538953661805814030513844822307559204010163878302503115289706752242883769992059105166729002339081810801298519827373316315012981504296047547378380518494551283153782004126452673258890211832891947141354253978091214677274409921187044188114351660177195877093808152824091474777039623728690480549683480394576068778064251543757853851992258494701636065463675042522098352294211962977999023451758368994338433773463926520576830227158026254291341352773898590143608157804724088829005268598236807799824096004722972878254104)] 8 9524350807201242400471059)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 118 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 33749600649587748694235543128293214254561040723707465679577546929747641800843495775038522235015965829134318487551399851873893968863343082846364065255981222700404040869483277649692114864392925330275863553746697111379478639105254777260409719116015260486840304485954666759460227461004260903541504168638088461610248775735143566994667146341885782620506706772807455209217119446781645822211268927372975564514894848520142122691457311536729169479829522401540180859120297981236089251407390353051028428656037071786830813961684222331993073389592)] 11 102587810978750893063212130377938949)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 11, 26971957094769431440402534619597342676811320900584687484437645676938068464108693865935466744623060206918946019448814569756609128114463475558874123597379246620921446484328382050887018879703669193865387329939614615269326928175891451912308439156008791532788360073399617632779404478046605056178463630590468623343787813747628798933959152746207718643395404054128900730904)] 6 2847383676075931661),(Sparse.frame 127 [(1125899906842624, 16, 33749600649587748694235543128293214254561040723707465679577546929747641800843495775038522235015965829134318487551399851873893968863343082846364065255981222700404040869483277649692114864392925330275863553746697111379478639105254777260409719116015260486840304485954666759460227461004260903541504168638088461610248775735143566994667146341885782620506706772807455209217119446781645822211268927372975564514894848520142122691457311536729169479829522401540180859120297981236089251407390353051028428656037071786830813961684222331993073389592)] 8 11942793030612041831856143)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 143 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 47 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB015)))
end NOTTKernel.R02137

namespace NOTTKernel.R02137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,15,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02137
