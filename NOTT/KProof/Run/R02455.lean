import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,23,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002637096927,[],[[206564111101500000,0,1,2],[365217164058000000,0,2,3],[409788711206300000,0,3,4],[1846297734570000000,1,7],[3296371160000000,1,0],[3296371160000000,1,1],[3296371160000000,1,2],[3296371160000000,1,3],[3296371160000000,1,4],[3296371160000000,1,5],[3296371160000000,1,6]]⟩
def wire : List Int := (([8,2,-5016001718656,26,0,0,0,186937233269,0,0,1,1,0,186607596153,0,1,0,329637116,2,1,1,186607596153,0,1,0,329637116,3,2,1,186277959037,0,2,2,659274232,1,659274232,5,2,1,186277959037,0,1,1,2066300385247,7,3,1,185948321921] ++ ([0,2,5,988911348,3,988911348,9,2,1,186277959037,0,1,1,3652830914812,11,3,1,185948321921,0,2,9,988911348,3,3653160551928,13,3,1,185948321921,0,2,9,2066630022363,5,988911348,15,4,1,185618684805,0,3,13,1318548464,11,1318548464,7,1318548464,19,3] ++ [1,185948321921,0,1,3,4098876023411,23,4,1,185618684805,0,2,19,1318548464,7,4099205660527,27,4,1,185618684805,0,2,19,3653490189044,11,1318548464,31,5,1,185289047689,0,3,27,1648185580,23,1648185580,15,1648185580,37,3,1,185948321921,0,1,5,988911348,39,4])) ++ ([1,185618684805,0,2,37,1318548464,7,1318548464,45,4,1,185618684805,0,2,37,1318548464,13,1318548464,47,5,1,185289047689,0,3,45,1648185580,39,1648185580,15,1648185580,55,5,1,185289047689,0,2,39,4099535297643,23,1648185580,63,6,1,184959410573,0,3,55,1977822696] ++ ([47,1977822696,31,1977822696,87,5,1,185289047689,0,1,23,1648185580,95,6,1,184959410573,0,2,87,1977822696,31,1977822696,119,6,1,184959410573,0,2,87,1977822696,55,1977822696,127,7,1,184629773457,0,3,119,2307459812,95,2307459812,63,2307459812,223,7,1,329637116] ++ [0,1,95,1292408414199,255,8,1,0,0,2,223,2637096928,127,1477038187656])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,223,255],26,255,-5016001718656,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,186937233269,0,1301967890563,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨1,186607596153,0,1301638253447,[(0, 329637116)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,223,255]⟩] [⟨2,186607596153,0,1301638253447,[(0, 329637116)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,186277959037,0,1300978979215,[(2, 659274232),(1, 659274232)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,186277959037,0,1300978979215,[(1, 2066300385247)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,185948321921,0,1299990067867,[(5, 988911348),(3, 988911348)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,186277959037,0,1300978979215,[(1, 3652830914812)],[9,11,13,15,27,31,45,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,185948321921,0,1299990067867,[(9, 988911348),(3, 3653160551928)],[11,15,27,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,185948321921,0,1299990067867,[(9, 2066630022363),(5, 988911348)],[13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,185618684805,0,1298671519403,[(13, 1318548464),(11, 1318548464),(7, 1318548464)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,185948321921,0,1299990067867,[(3, 4098876023411)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,185618684805,0,1298671519403,[(19, 1318548464),(7, 4099205660527)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,185618684805,0,1298671519403,[(19, 3653490189044),(11, 1318548464)],[27,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,185289047689,0,1297023333823,[(27, 1648185580),(23, 1648185580),(15, 1648185580)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,185948321921,0,1484290204208,[(5, 988911348)],[37,39,45,47,55,63,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,185618684805,0,1482971655744,[(37, 1318548464),(7, 1318548464)],[39,47,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,185618684805,0,1482971655744,[(37, 1318548464),(13, 1318548464)],[45,47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,185289047689,0,1481323470164,[(45, 1648185580),(39, 1648185580),(15, 1648185580)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,185289047689,0,1481323470164,[(39, 4099535297643),(23, 1648185580)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,184959410573,0,1479345647468,[(55, 1977822696),(47, 1977822696),(31, 1977822696)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,185289047689,0,1297023333823,[(23, 1648185580)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,184959410573,0,1295045511127,[(87, 1977822696),(31, 1977822696)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,184959410573,0,1479345647468,[(87, 1977822696),(55, 1977822696)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,184629773457,0,1477038187656,[(119, 2307459812),(95, 2307459812),(63, 2307459812)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,329637116,0,2637096928,[(95, 1292408414199)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 2637096928),(127, 1477038187656)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(25, 102, 33787249074850),(24, 23, 6888964389568),(23, 79, -89848385368886),(22, 14, -4494126736138),(21, 23, -22836429137009),(20, 5, -2500209138250),(19, 42, -62700118820887),(18, 9, -2021607115632),(17, 15, -40379870337720),(16, 3, -5189021068863),(15, 4, -15919539167954),(14, 1, -2948382784945),(13, 18, -20381709920767),(12, 5, 1393105689546),(11, 5, -2508450066150),(10, 2, -1832273567794),(9, 8, -19296032884603),(8, 2, -2244593929310),(7, 3, -4085556766140),(6, 1, -1362841166728),(5, 3, -12976430576865),(4, 1, -2949371696293),(3, 2, -10030025614616),(2, 1, -5015672081540),(1, 1, -5015672081540),(0, 1, -5016001718656)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,136,[]⟩]
def batchB001 : List Choice := [⟨3,59,[]⟩]
def batchB002 : List Choice := [⟨5,68,[]⟩]
def batchB003 : List Choice := [⟨7,32,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,10,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,15,[]⟩,⟨39,6,[]⟩]
def batchB014 : List Choice := [⟨45,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB014)))⟩
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 639225472176078379384912406441386924888680516324135699790974864242574539519819528390020918631957599950648103553761144652043309892886697755346314434996703501079637694507963768964626373157010427346581495935933839055156297565819381812112478570596441407798719077650500578492089250461451185722939868677597397522861760807484404452757606906990495811778614676243032054656752285742388891733969957007576842763941861948087911281815672852819185938183760844668047722442952065679175925775500284812456549182636510189876644266646080706687697625310156892555189261626695698281486456700170343022102358317113063250100798079565287429227801211456948232217)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 18, 33639069273044273921380417834764287304317809366762440897364321850341660336249699519793256155482495124135585527295022673940143276474174826530046640704088687296178973608234489863091023285206677870413558270146730996932887505951750396319680790551210910191823362004315092775978448744816450445258428181724454557474673875231407130034228641629613466844367624270613908541330324817927518755236517330863801025704133734992621566427371867390246643908500820801020035741855832450997714769291571567206244044362594765449230331007434480034429808358317362182178114405654994534763093140131426929436697833128210042359722328063245903072305177)] 2 96295),(Sparse.frame 127 [(1125899906842624, 19, 639225472176078379384912406441386924888680516324135699790974864242574539519819528390020918631957599950648103553761144652043309892886697755346314434996703501079637694507963768964626373157010427346581495935933839055156297565819381812112478570596441407798719077650500578492089250461451185722939868677597397522861760807484404452757606906990495811778614676243032054656752285742388891733969957007576842763941861948087911281815672852819185938183760844668047722442952065679175925775500284812456549182636510189876644266646080706687697625310156892555189261626695698281486456700170343022102358317113063250100798079565287429227801211456948232217)] 5 827167814473735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 136 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 40 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB014)))
end NOTTKernel.R02455

namespace NOTTKernel.R02455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,23,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02455
