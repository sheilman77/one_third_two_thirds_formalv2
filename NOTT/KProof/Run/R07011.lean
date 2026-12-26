import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031970369368,[],[[5000000000000000,12,4,6],[250000000000000000000,25,7,20,173],[39962961710000000,1,0],[39962961710000000,1,1],[39962961710000000,1,2],[39962961710000000,1,3],[39962961710000000,1,4],[39962961710000000,1,5],[39962961710000000,1,6],[39962961710000000,1,7]]⟩
def wire : List Int := (([8,1,-36614346374529,20,0,0,0,5031970369368,0,0,1,1,1,5027974073197,0,1,0,3996296171,2,1,1,5027974073197,0,1,0,3996296171,3,2,1,5023977777026,0,2,2,7992592342,1,7992592342,5,2,1,5023977777026,0,1,1,7992592342,7,3,1,5019981480855] ++ [0,2,5,11988888513,3,11988888513,11,3,1,5019981480855,0,1,3,11988888513,15,4,1,5015985184684,0,2,11,15985184684,7,15985184684,21,3,1,19981480855,0,1,5,15011988888513,23,4,1,15985184684,0,2,21,15985184684,7,20015985184684,31,5,1,11988888513,0,2]) ++ ([23,19981480855,15,25019981480855,43,4,1,5015985184684,0,1,11,15985184684,47,5,1,5011988888513,0,2,43,19981480855,15,19981480855,63,6,1,7992592342,0,2,47,30023977777026,31,23977777026,79,5,1,10011988888513,0,1,15,-24980018519145,95,6,1,5007992592342,0,2,79,30023977777026] ++ [31,-29976022222974,111,6,1,10007992592342,0,2,79,23977777026,47,-29976022222974,127,7,1,5003996296171,0,3,111,35027974073197,95,27974073197,63,-34972025926803,239,7,1,5003996296171,0,1,111,35027974073197,255,8,1,0,0,2,239,40031970369368,127,40031970369368]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,239,255],20,255,-36614346374529,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5031970369368,0,20143866662156,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,239,255]⟩] [⟨1,5027974073197,0,20139870365985,[(0, 3996296171)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5027974073197,0,25139870365985,[(0, 3996296171)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,239,255]⟩] [⟨3,5023977777026,0,25131877773643,[(2, 7992592342),(1, 7992592342)],[3,7,11,15,23,31,43,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5023977777026,0,20131877773643,[(1, 7992592342)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5019981480855,0,25119888885130,[(5, 11988888513),(3, 11988888513)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5019981480855,0,30119888885130,[(3, 11988888513)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5015985184684,0,30103903700446,[(11, 15985184684),(7, 15985184684)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,19981480855,0,5119888885130,[(5, 15011988888513)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,15985184684,0,5103903700446,[(21, 15985184684),(7, 20015985184684)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,11988888513,0,5083922219591,[(23, 19981480855),(15, 25019981480855)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,5015985184684,0,35103903700446,[(11, 15985184684)],[43,47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5011988888513,0,35083922219591,[(43, 19981480855),(15, 19981480855)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,7992592342,0,5059944442565,[(47, 30023977777026),(31, 23977777026)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,10011988888513,0,70083922219591,[(15, -24980018519145)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5007992592342,0,40059944442565,[(79, 30023977777026),(31, -29976022222974)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,10007992592342,0,75059944442565,[(79, 23977777026),(47, -29976022222974)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5003996296171,0,40031970369368,[(111, 35027974073197),(95, 27974073197),(63, -34972025926803)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨18,5003996296171,0,40031970369368,[(111, 35027974073197)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 40031970369368),(127, 40031970369368)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(19, 54, 165594095531858),(18, 12, -353029400980892),(17, 42, -1643102903433122),(16, 12, -773365089859256),(15, 14, -556425938169132),(14, 5, -307772009659820),(13, 16, -174486786479008),(12, 7, -255880813523748),(11, 2, -73148766825638),(10, 9, -128989617387676),(9, 4, -71297533651276),(8, 1, -21590368597503),(7, 5, -182871917064095),(6, 2, -73180737195006),(5, 3, -109771105792509),(4, 1, -36602357486016),(3, 2, -73204714972032),(2, 1, -36610350078358),(1, 1, -36610350078358),(0, 1, -36614346374529)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,168,[]⟩]
def batchB001 : List Choice := [⟨2,55,[]⟩]
def batchB002 : List Choice := [⟨3,44,[]⟩]
def batchB003 : List Choice := [⟨5,106,[]⟩]
def batchB004 : List Choice := [⟨7,30,[]⟩,⟨11,8,[]⟩,⟨15,6,[]⟩,⟨21,43,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 18, 77117970188143823376817591308192195314605772292581059824531874434755978077255934199040831321029622278207623800332851299293507276290616567852175652487088357330867818208526664355299899563432667067209449271083724539438374618875985653959284130741461217325153006299375478603893186225627469806783486242395190261324215992122698375355202568365263861845592239451929635669714774873770369728286536262555449585343586133040123882215185853044384849704529473184127182468356613670981795759514443844389535503690358336386330359514555888839321228374959976421682736564781462673085721693220744823492136227766325325907839366849105177541994701626114172448701858519771808116755)] 12 167543764221072601633707272016739964929)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 14, 65929605518264287890407735790176800976609926502356259874832860920879901110768488620917476302992156769076886067213394249144248056112470289354876959267078433650930396779320451353862421572248149498641928304712171549876276379100165159657059810138715557067704683501446392015786295216614608302225015534511020417845771613160969329563172761922564387600182513431196026757020816004555834030466414064091779023647511029716619101674153530234920800157410291222154056269602632335382021987095180646682624464662949987323109039575059)] 2 63511),(Sparse.frame 127 [(36028797018963968, 18, 77117970188143823376817591308192195314605772292581059824531874434755978077255934199040831321029622278207623800332851299293507276290616567852175652487088357330867818208526664355299899563432667067209449271083724539438374618875985653959284130741461217325153006299375478603893186225627469806783486242395190261324215992122698375355202568365263861845592239451929635669714774873770369728286536262555449585343586133040123882215185853044384849704529473184127182468356613670981795759514443844389535503690358336386330359514555888839321228374959976421682736564781462673085721693220744823492136227766325325907839366849105177541994701626114172448701858519771808116755)] 9 19504661231892253462423951367)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 168 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 72 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 14, 11501986367839494033739530969573947277604059153996170977913597500670726199554575752473770137218619109433006354946749530338255807304397941372866246491230768973740176598825249288908325531250573629961827306575829605344212723305289975781104389875874377723137364186394987118496604874154973685019752123815065008720392062805589457523837643637537974353230322510370670761645793172311894471744555617415564005410258960331286866308182388627669632904931629539071556768263763418438724254409735904011792474013122579)] 8 9523759934648570464974853)]
theorem rootB003 : Sparse.beginGate view 5 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 6, 1139706355797052914475470059835834071504634481601742925659738583483414470022870888444770953667817945021803483446304365187346280355896472432039183578179680836622810306053137367059)] 1 63),(Sparse.frame 126 [(18014398509481984, 6, 1529483485668417271391445584829465013829007864079749926651155327516748678399303495513604548850587780388654967607659023859112157495910943082977154674387533919581053847457009873999420806303496685839833914037272595)] 2 129055),(Sparse.frame 127 [(18014398509481984, 14, 11501986367839494033739530969573947277604059153996170977913597500670726199554575752473770137218619109433006354946749530338255807304397941372866246491230768973740176598825249288908325531250573629961827306575829605344212723305289975781104389875874377723137364186394987118496604874154973685019752123815065008720392062805589457523837643637537974353230322510370670761645793172311894471744555617415564005410258960331286866308182388627669632904931629539071556768263763418438724254409735904011792474013122579)] 3 264337439)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 [] sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 [] sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 106 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB008)))
end NOTTKernel.R07011

namespace NOTTKernel.R07011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07011
