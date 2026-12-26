import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005170581678,[],[[464804536348400000,0,4,5],[15061160111000000,7,0,1],[93917566584500000,4,5,6],[14005469484690000,7,6,7],[75305800555000000000,25,7,20,173],[6463227100000000,1,0],[6463227100000000,1,1],[6463227100000000,1,2],[6463227100000000,1,3],[6463227100000000,1,4],[6463227100000000,1,5],[6463227100000000,1,6],[6463227100000000,1,7]]⟩
def wire : List Int := ((([8,1,-12983921741666,34,0,0,0,1885631727336,0,0,1,1,1,4524258968,0,1,0,1881107468368,2,1,1,3739207359768,0,1,0,-1853575632432,3,2,1,1858099891400,0,2,2,3762214936736,1,-3707151264864,5,2,1,3877936258,0,1,1,1292645420,7,3,1,1925825557164] ++ [0,2,5,-5765842862718,3,-203176997292,11,3,1,1857453568690,0,1,3,1938968130,15,4,1,1993551222928,0,2,11,-544390616952,7,-270902663056,21,3,1,3231613548,0,1,5,1938968130,23,4,1,1925179234454,0,2,21,-7687790483624,7,2585290840,31,5,1,1992904900218,0,2]) ++ ([23,-338628328820,15,3231613550,39,4,1,917631580136,0,1,7,8680821271596,47,5,1,985357245900,0,2,39,-338628328820,15,9689015248624,55,5,1,916985257426,0,2,39,3231613550,23,5040969885140,63,6,1,984710923190,0,3,55,-406353994584,47,3877936260,31,6049163862168,79,5,1,1115055685079] ++ [0,1,15,4392477689245,95,6,1,1114409362369,0,2,79,3877936260,31,5270973227094,111,6,1,106861708051,0,2,79,10697209225652,47,5270973227094,127,7,1,106215385341,0,3,111,4524258970,95,7057357839196,63,6149468764943,130,2,1,3632991974427,0,1,2,212430770682,131,3,1,1751884506059])) ++ (([0,2,130,5643322405104,3,318646156023,135,4,1,1819610171823,0,2,131,-270902663056,7,424861541364,139,4,1,1751238183349,0,2,131,2585290840,11,424861541364,143,5,1,1887335837587,0,3,139,-680488271190,135,-338628328820,15,531076926705,151,5,1,1818963849113,0,2,135,3231613550,23,531076926705] ++ [159,6,1,1886689514877,0,3,151,-406353994584,143,3877936260,31,637292312046,167,5,1,811416194795,0,2,135,9689015248624,39,531076926705,175,6,1,879141860559,0,3,167,-406353994584,143,10697209225652,47,637292312046,183,6,1,810769872085,0,3,167,3877936260,151,6049163862168,55,637292312046,191,7]) ++ ([1,878495537849,0,4,183,-474079660348,175,4524258970,159,7057357839196,63,743507697387,207,6,1,1008840299738,0,2,143,5270973227094,79,637292312046,223,7,1,1008193977028,0,3,207,4524258970,159,6149468764943,95,743507697387,239,7,1,646322710,0,3,207,11705403202680,175,6149468764943,111,743507697387,255,8] ++ [1,0,0,4,239,5170581680,223,8065551816224,191,7027964302792,127,849723082728])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239,255],34,255,-12983921741666,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1885631727336,0,5830356336521,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,4524258968,0,3949248868153,[(0, 1881107468368)],[1,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩] [⟨2,3739207359768,0,15195430968511,[(0, -1853575632432)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1858099891400,0,11433216031775,[(2, 3762214936736),(1, -3707151264864)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3877936258,0,3947956222733,[(1, 1292645420)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1925825557164,0,11636393029067,[(5, -5765842862718),(3, -203176997292)],[7,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,1857453568690,0,11759045930477,[(3, 1938968130)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1993551222928,0,12303436547429,[(11, -544390616952),(7, -270902663056)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,3231613548,0,3946017254603,[(5, 1938968130)],[21,23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1925179234454,0,11633807738227,[(21, -7687790483624),(7, 2585290840)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1992904900218,0,13048355709839,[(23, -338628328820),(15, 3231613550)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,917631580136,0,5681023177341,[(7, 8680821271596)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,985357245900,0,6019651506161,[(39, -338628328820),(15, 9689015248624)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,916985257426,0,6592837853087,[(39, 3231613550),(23, 5040969885140)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,984710923190,0,6999191847671,[(55, -406353994584),(47, 3877936260),(31, 6049163862168)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,1115055685079,0,7910958858184,[(15, 4392477689245)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,1114409362369,0,7907080921924,[(79, 3877936260),(31, 5270973227094)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,106861708051,0,748678279067,[(79, 10697209225652),(47, 5270973227094)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,106215385341,0,849723082728,[(111, 4524258970),(95, 7057357839196),(63, 6149468764943)],[127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3632991974427,0,17978699860210,[(2, 212430770682)],[130,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩] [⟨20,1751884506059,0,12335377455106,[(130, 5643322405104),(3, 318646156023)],[131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1819610171823,0,12606280118162,[(131, -270902663056),(7, 424861541364)],[135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1751238183349,0,12660561031098,[(131, 2585290840),(11, 424861541364)],[139,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1887335837587,0,13341049302288,[(139, -680488271190),(135, -338628328820),(15, 531076926705)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1818963849113,0,12603048504612,[(135, 3231613550),(23, 531076926705)],[151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1886689514877,0,14085322141988,[(151, -406353994584),(143, 3877936260),(31, 637292312046)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,811416194795,0,5748285352039,[(135, 9689015248624),(39, 531076926705)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,879141860559,0,6154639346623,[(167, -406353994584),(143, 10697209225652),(47, 637292312046)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,810769872085,0,6553884642444,[(167, 3877936260),(151, 6049163862168),(55, 637292312046)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,878495537849,0,7027964302792,[(183, -474079660348),(175, 4524258970),(159, 7057357839196),(63, 743507697387)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1008840299738,0,8070076075194,[(143, 5270973227094),(79, 637292312046)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,1008193977028,0,8065551816224,[(207, 4524258970),(159, 6149468764943),(95, 743507697387)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,646322710,0,5170581680,[(207, 11705403202680),(175, 6149468764943),(111, 743507697387)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 5170581680),(223, 8065551816224),(191, 7027964302792),(127, 849723082728)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239]⟩
def initial : Sparse.Cells := [(33, 306, 306889018964160),(32, 67, 180848716916349),(31, 70, -560470302356003),(30, 21, -171358437134842),(29, 118, -685714002905922),(28, 26, -164931571856553),(27, 33, -112249640070140),(26, 9, -34315970061627),(25, 35, -479107335942159),(24, 10, -136721676031006),(23, 16, -209901033051761),(22, 5, -59253590945806),(21, 6, -76926789687570),(20, 3, -34229699861790),(19, 1, -14625066603416),(18, 51, -65346113747088),(17, 13, 6045257555901),(16, 14, -135740053253795),(15, 5, -48979437276815),(14, 24, -182100393523180),(13, 7, -58881511996262),(12, 8, -40629137112296),(11, 3, -17116502645916),(10, 9, -134218764702126),(9, 4, -61938583731556),(8, 1, -11099582659748),(7, 5, -70941825723040),(6, 2, -25881370039264),(5, 3, -43158966460704),(4, 1, -11101521627878),(3, 2, -25885247975524),(2, 1, -14837497374098),(1, 1, -11102814273298),(0, 1, -12983921741666)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,34,[]⟩,⟨2,4,[]⟩,⟨3,6,[]⟩,⟨5,17,[]⟩,⟨7,8,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB007 : List Choice := [⟨21,13,[10,11,12]⟩,⟨23,8,[6,7]⟩,⟨31,5,[4]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,4,[3]⟩,⟨63,2,[]⟩,⟨79,2,[]⟩,⟨95,5,[2,3,4]⟩,⟨111,0,[]⟩,⟨127,4,[1,2,3]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R06931

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06931

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06931

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06931

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06931

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06931

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R06931

namespace NOTTKernel.R06931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06931
