import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,43,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013583618127,[],[[380610911145300000,4,4,5],[133376539839300000,4,6,7],[1010177521322000000000,5,5,7],[38499479688320000000,32,8,100,997,9970,5],[15092909030000000,1,0],[15092909030000000,1,1],[15092909030000000,1,2],[15092909030000000,1,3],[15092909030000000,1,4],[15092909030000000,1,5],[15092909030000000,1,6],[15092909030000000,1,7],[15092909030000000,1,8]]⟩
def wire : List Int := (([9,7,-36471475873678,25,0,0,0,3863531586955,0,0,1,1,0,3862022296052,0,1,0,1509290903,2,1,0,3862022296052,0,1,0,1509290903,3,2,1,3860513005149,0,2,2,3018581806,1,3018581806,5,2,1,4137597748463,0,1,1,-551150904822,7,3,1,4136088457560] ++ [0,2,5,4527872709,3,-826726357233,11,3,1,5146265978882,0,1,3,-3857258921199,15,4,1,5518939552297,0,2,11,-1490694293660,7,-5531404378948,21,3,1,52894602794,0,1,5,12254109437007,23,4,1,51385311891,0,2,21,6037163612,7,16338812582676,31,5,1,1434236406628,0,2]) ++ ([23,-6914255473685,15,20423515728345,43,4,1,6750524134479,0,1,11,-6417032622388,47,5,1,7123197707894,0,2,43,-1863367867075,15,-8021290777985,63,6,1,3038494562225,0,2,47,24508218874014,31,-9625548933582,79,5,1,4086566741998,0,1,15,7161864051495,95,6,1,1863596329,0,2,79,24508218874014] ++ ([31,8594236861794,111,6,1,5690824897595,0,2,79,-9625548933582,47,8594236861794,127,7,1,1606121751926,0,3,111,28592922019683,95,-11229807089179,63,10026609672093,171,5,1,8995859642288,0,1,43,-11226677539045,175,6,1,9368533215703,0,2,171,-2236041440490,47,-13472013046854,191,7,1,5283830070034,0,2] ++ [175,28592922019683,63,-15717348554663,239,7,1,7936160405404,0,2,175,10026609672093,111,-15717348554663,255,8,1,3851457259735,0,3,239,32677625165352,191,11458982482392,127,-17962684062472,447,8,1,1432372810299,0,1,191,30811658077880,511,9,1,0,0,2,447,12891355292691,255,34663115337615])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,447,511],25,511,-36471475873678,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3863531586955,0,18861110560773,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,447,511]⟩] [⟨1,3862022296052,0,18859601269870,[(0, 1509290903)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,447,511]⟩]) (HAppend.hAppend [⟨2,3862022296052,0,22665710381322,[(0, 1509290903)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,447,511]⟩] (HAppend.hAppend [⟨3,3860513005149,0,22662691799516,[(2, 3018581806),(1, 3018581806)],[3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4137597748463,0,19410752174692,[(1, -551150904822)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4136088457560,0,23489418156749,[(5, 4527872709),(3, -826726357233)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5146265978882,0,32997682482443,[(3, -3857258921199)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5518939552297,0,34488376776103,[(11, -1490694293660),(7, -5531404378948)],[15,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,52894602794,0,7156642737685,[(5, 12254109437007)],[21,23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,51385311891,0,7150605574073,[(21, 6037163612),(7, 16338812582676)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1434236406628,0,14064861047758,[(23, -6914255473685),(15, 20423515728345)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,6750524134479,0,49371891954175,[(11, -6417032622388)],[43,47,63,111,127,171,175,191,239,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7123197707894,0,51235259821250,[(43, -1863367867075),(15, -8021290777985)],[47,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3038494562225,0,26727040947236,[(47, 24508218874014),(31, -9625548933582)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,4086566741998,0,29978843059978,[(15, 7161864051495)],[79,95,111,127,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1863596329,0,5470624185964,[(79, 24508218874014),(31, 8594236861794)],[95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5690824897595,0,45293353294826,[(79, -9625548933582),(47, 8594236861794)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,1606121751926,0,16700431275143,[(111, 28592922019683),(95, -11229807089179),(63, 10026609672093)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨18,8995859642288,0,70059893949764,[(43, -11226677539045)],[171,175,191,239,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,9368533215703,0,72295935390254,[(171, -2236041440490),(47, -13472013046854)],[175,191,239,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5283830070034,0,43703013370571,[(175, 28592922019683),(63, -15717348554663)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,7936160405404,0,67340740502967,[(175, 10026609672093),(111, -15717348554663)],[239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3851457259735,0,34663115337615,[(239, 32677625165352),(191, 11458982482392),(127, -17962684062472)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨23,1432372810299,0,12891355292691,[(191, 30811658077880)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 12891355292691),(255, 34663115337615)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,447]⟩
def initial : Sparse.Cells := [(24, 113, 235405157173533),(23, 25, -276637357259768),(22, 88, -2860595517594094),(21, 21, -1175354669486906),(20, 25, -1046928809206768),(19, 9, -563855630989139),(18, 2, -115935834167202),(17, 42, -856583998808788),(16, 12, -513130342890648),(15, 14, -200845276139150),(14, 5, -176018633642317),(13, 16, -488931899520168),(12, 7, -349143622612979),(11, 2, -93482479089112),(10, 9, -224715868623049),(9, 4, -87348471470242),(8, 1, -24767008050590),(7, 5, -211827953899792),(6, 2, -80648413844336),(5, 3, -111603938331292),(4, 1, -37021117487597),(3, 2, -72933896001938),(2, 1, -36469966582775),(1, 1, -36469966582775),(0, 1, -36471475873678)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,48,[]⟩]
def batchB001 : List Choice := [⟨5,117,[]⟩]
def batchB002 : List Choice := [⟨7,41,[]⟩,⟨11,7,[]⟩,⟨15,10,[]⟩]
def batchB005 : List Choice := [⟨21,67,[]⟩,⟨23,27,[]⟩]
def batchB007 : List Choice := [⟨31,10,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB007)))⟩
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 18, 80295108085261644137497298640055978996200099406051507345082921114840772353631538438566208845810357940527522708008486890691744821801446198269549573835096593618531792701511593465243982779669319535530802296949374432632995303740425626214866775474545801053292730809380901383796111467319080132198510677897241074320240367672696250464405986560455653452323336535104157719047010487879810425332527533685943660533136833828303883945806500400077105560027893503887027776679494904113435791484824225766269164970539389634450129281691578862567996537018404967624381928305722938578362814196419036009110673829002596945629547725639174733047013046727377642250769336411131600920)] 12 337768057405055323560976194677468313605)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(36028797018963968, 8, 1986263121860337564124924339863553982912141717804232085960078356734827629750931926201641796471776018814913652178361509986512406802220027510398324175464791610153439654664933352495736981077483971970544998883473764604016840559025780032450264801773544036524272328518120640092088506976801570840)] 3 532871231),(Sparse.frame 126 [(36028797018963968, 9, 189184045914541318679021823650673203589026018188183653064147395415311594711421087824112982691974476329421223527564891344075480244012750327422511957385049032123362145993854839459613718693151496032426377574993698212885534664910499680939978912187503021070227694570644733931672999356947296298154089516883645684155126765437145112)] 3 532871231),(Sparse.frame 127 [(36028797018963968, 18, 80295108085261644137497298640055978996200099406051507345082921114840772353631538438566208845810357940527522708008486890691744821801446198269549573835096593618531792701511593465243982779669319535530802296949374432632995303740425626214866775474545801053292730809380901383796111467319080132198510677897241074320240367672696250464405986560455653452323336535104157719047010487879810425332527533685943660533136833828303883945806500400077105560027893503887027776679494904113435791484824225766269164970539389634450129281691578862567996537018404967624381928305722938578362814196419036009110673829002596945629547725639174733047013046727377642250769336411131600920)] 7 9374946857850100611103)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 117 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB007)))
end NOTTKernel.R08727

namespace NOTTKernel.R08727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,43,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08727
