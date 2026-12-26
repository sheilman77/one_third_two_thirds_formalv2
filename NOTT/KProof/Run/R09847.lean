import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009038854064,[],[[300447011752200000,0,1,2],[11805769703400000,0,4,5],[207805878549800000,4,1,2],[962660732382000000000,5,2,3],[199156639894300000,4,5,6],[9637905891400000000,1,7],[882525536239000000000,5,6,7],[11298567580000000,1,0],[11298567580000000,1,1],[11298567580000000,1,2],[11298567580000000,1,3],[11298567580000000,1,4],[11298567580000000,1,5],[11298567580000000,1,6]]⟩
def wire : List Int := (([8,7,-8522782447408,20,0,0,0,1122982266027,0,0,1,1,0,2235795821236,0,1,0,-1112813555209,2,1,0,-1107489055813,0,1,0,2230471321840,3,2,1,5324499396,0,2,2,-2225627110418,1,4460942643680,5,2,1,2236120605628,0,1,1,3003820548738,7,3,1,5649283788] ++ [0,2,5,6691413965520,3,-974353176,13,3,1,3342637515096,0,1,5,-3319550728404,15,4,1,2139677763339,0,2,13,4811839007028,7,-8536113918204,19,3,1,4194642638,0,1,3,3389570274,23,4,1,4519427030,0,2,19,-1299137568,7,4519427032,31,5,1,2138547906581,0,2]) ++ ([23,-10670142397755,15,5649283790,45,4,1,1204955225552,0,1,13,8668786855210,47,5,1,1995473795,0,2,45,6014798758785,15,10806469144754,63,6,1,865617037,0,2,47,6779140548,31,12826093737264,79,5,1,2220077199203,0,1,15,-401997179320,95,6,1,2218947342445,0,2,79,6779140548] ++ [31,-482396615184,111,6,1,82394909659,0,2,79,12944151434298,47,-482396615184,127,7,1,81265052901,0,3,111,7908997306,95,14963776026808,63,-562796051048,239,7,1,1129856758,0,1,111,568855370307,255,8,1,0,0,2,239,9038854064,127,650120423208]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,239,255],20,255,-8522782447408,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1122982266027,0,2250210355797,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,239,255]⟩] [⟨1,2235795821236,0,6706308788055,[(0, -1112813555209)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,-1107489055813,0,19739033957,[(0, 2230471321840)],[2,3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩] [⟨3,5324499396,0,2245366144375,[(2, -2225627110418),(1, 4460942643680)],[3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2236120605628,0,8939209104221,[(1, 3003820548738)],[5,7,13,15,23,31,45,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5649283788,0,2247795138701,[(5, 6691413965520),(3, -974353176)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3342637515096,0,14777689126703,[(5, -3319550728404)],[13,15,31,45,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2139677763339,0,10900572657462,[(13, 4811839007028),(7, -8536113918204)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4194642638,0,2241976574101,[(3, 3389570274)],[19,23,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,4519427030,0,2243275711669,[(19, -1299137568),(7, 4519427032)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2138547906581,0,12913418109424,[(23, -10670142397755),(15, 5649283790)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,1204955225552,0,6108902271493,[(13, 8668786855210)],[45,47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1995473795,0,94103512708,[(45, 6014798758785),(15, 10806469144754)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,865617037,0,87324372160,[(47, 6779140548),(31, 12826093737264)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,2220077199203,0,13522045658669,[(15, -401997179320)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2218947342445,0,15613896450016,[(79, 6779140548),(31, -482396615184)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,82394909659,0,577894224371,[(79, 12944151434298),(47, -482396615184)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,81265052901,0,650120423208,[(111, 7908997306),(95, 14963776026808),(63, -562796051048)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨18,1129856758,0,9038854064,[(111, 568855370307)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 9038854064),(127, 650120423208)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(19, 45, 47922897491617),(18, 9, 12069006848481),(17, 36, 12368205721072),(16, 9, 6949308515718),(15, 13, -175325772222410),(14, 4, -45990719436781),(13, 14, -5976455181822),(12, 5, 3575405291227),(11, 1, -1282539327073),(10, 9, -125020599811165),(9, 5, -27309754238049),(8, 2, -13685812454375),(7, 4, -44382730719501),(6, 1, -9951326182283),(5, 3, -13634901789634),(4, 1, -6631775453879),(3, 2, -13692591594923),(2, 1, -6292311125568),(1, 1, -9635596002617),(0, 1, -8522782447408)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,29,30,55,56,57,65,69,70,74,75,76,90]
def hB000P00000_2 : List Nat := [98,99,100,113,114,115,116]
def batchB000 : List Choice := [⟨3,119,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,5,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,26,[1,9,10,11,20,21,22,23]⟩,⟨23,6,[3]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,2,[]⟩,⟨63,3,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 14, 2061109766492097417106977206601064016225554523034151021651592780412460056843588498394002731607782141559335407274143941534517986472854471774477602562066377072639539056605322112912347563251534877726378455651419368060711168170097628026062614385507703130656024161898242647154636427146694048368353075712460792263936199541719281969429076107375933041935847780587520721542411568358598185907883942269631626744105721105158442732741407142170283151710887446575297122382443993248165888019)] 8 9523759934648553285105667)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 7, 2590291538799773302753184753361539350304652780577779551715883500461371280049694895142069792925097377285926834497896795340770031227470533765252655175723536416297610851178051376571225367491602669585580241615179689059496666601800703542584606739)] 2 129055),(Sparse.frame 127 [(2251799813685248, 14, 2061109766492097417106977206601064016225554523034151021651592780412460056843588498394002731607782141559335407274143941534517986472854471774477602562066377072639539056605322112912347563251534877726378455651419368060711168170097628026062614385507703130656024161898242647154636427146694048368353075712460792263936199541719281969429076107375933041935847780587520721542411568358598185907883942269631626744105721105158442732741407142170283151710887446575297122382443993248165888019)] 4 541363075095)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 119 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 23 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09847

namespace NOTTKernel.R09847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09847
