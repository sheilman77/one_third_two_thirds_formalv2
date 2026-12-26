import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,63],5)
def packet : Insertion.Rows.Replay.Packet := ⟨138600000000000,1386044130067165800,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,11,22,22,72,28,100],[[28232795245748940000000,0,3,4],[20921239192696920000000,0,4,5],[1953621016467120000000,0,6,7],[170731093737204000000000,1,7],[63978370448162940000000,22],[21807214785403740000000,23],[55162583784000000000,1,0],[55162583784000000000,1,1],[55162583784000000000,1,2],[55162583784000000000,1,3],[55162583784000000000,1,4],[55162583784000000000,1,5],[55162583784000000000,1,6],[1,33,7,0,639783704481629400000000000],[1,34,7,1,213261234827209800000000000],[1,33,11,0,654216443562112200000000000],[1,34,11,1,218072147854037400000000000],[1,33,13,1,2791639704861037800000000000],[1,34,13,0,1395819852430518900000000000],[1,33,15,1,1497639556817296200000000000],[1,34,15,0,187204944602162025000000000],[1,33,23,0,639783704481629400000000000],[1,34,23,1,213261234827209800000000000],[1,33,31,1,857855852335666800000000000],[1,34,31,0,77986895666878800000000000],[1,33,39,0,639783704481629400000000000],[1,34,39,1,213261234827209800000000000],[1,33,47,1,857855852335666800000000000],[1,34,47,0,77986895666878800000000000],[1,33,55,0,1279567408963258800000000000],[1,34,55,1,213261234827209800000000000],[1,33,63,1,436144295708074800000000000],[1,34,63,0,15576581989574100000000000],[1,33,75,0,654216443562112200000000000],[1,34,75,1,218072147854037400000000000],[1,33,79,1,843423113255184000000000000],[1,34,79,0,76674828477744000000000000],[1,33,95,1,1701278965590850800000000000],[1,34,95,0,77330862072311400000000000],[1,33,111,1,1701278965590850800000000000],[1,34,111,0,77330862072311400000000000],[1,33,127,1,3838702226889776400000000000],[1,34,127,0,53315308706802450000000000],[1,33,191,1,436144295708074800000000000],[1,34,191,0,15576581989574100000000000],[1,33,255,1,4274846522597851200000000000],[1,34,255,0,42748465225978512000000000]]⟩
def wire : List Int := (([8,5,-2391783281595,23,0,0,0,123461206222,0,0,1,1,0,123421406378,0,1,0,39799844,2,1,0,123421406378,0,1,0,39799844,3,2,0,123381606534,0,2,2,79599688,1,79599688,5,2,1,123381606534,0,1,1,79599688,7,3,1,123341806690] ++ [-1538681347960,2,5,119399532,3,119399532,9,2,1,123381606534,0,1,1,79599688,11,3,1,123341806690,-1573392120159,2,9,119399532,3,119399532,13,3,1,123341806690,10070850306136,2,9,119399532,5,119399532,15,4,1,123302006846,1350685025989,3,13,159199376,11,159199376,7,159199376,23,4]) ++ ([1,123302006846,-1538681347960,1,7,2037157413355,31,5,1,123262207002,562676014912,2,23,198999220,15,198999220,39,4,1,123302006846,-1538681347960,1,7,1509628116598,47,5,1,123262207002,562676014912,2,39,198999220,15,1509667916442,55,5,1,123262207002,-1538681347960,2,39,2037197213199,23,198999220,63,6,1,123222407158] ++ ([112385151439,3,55,238799064,47,238799064,31,238799064,75,4,1,123302006846,-1573392120159,1,11,159199376,79,5,1,123262207002,553209440676,2,75,198999220,15,198999220,95,6,1,123222407158,557942727794,2,79,238799064,31,238799064,111,6,1,123222407158,557942727794,2,79,1509707716286,47,238799064,127,7] ++ [1,123182607314,384670336989,3,111,278598908,95,278598908,63,278598908,191,7,1,39799844,112385151439,1,63,1003232148490,255,8,1,0,308430485035,2,191,318398752,127,985460858512])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255],23,255,-2391783281595,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,123461206222,0,986575254144,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] [⟨1,123421406378,0,986535454300,[(0, 39799844)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,123421406378,0,986535454300,[(0, 39799844)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,123381606534,0,986455854612,[(2, 79599688),(1, 79599688)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,123381606534,0,986455854612,[(1, 79599688)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,123341806690,-1538681347960,986336455080,[(5, 119399532),(3, 119399532)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,123381606534,0,986455854612,[(1, 79599688)],[9,11,13,15,31,47,63,75,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,123341806690,-1573392120159,986336455080,[(9, 119399532),(3, 119399532)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,123341806690,10070850306136,986336455080,[(9, 119399532),(5, 119399532)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,123302006846,1350685025989,986177255704,[(13, 159199376),(11, 159199376),(7, 159199376)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,123302006846,-1538681347960,986177255704,[(7, 2037157413355)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,123262207002,562676014912,985978256484,[(23, 198999220),(15, 198999220)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,123302006846,-1538681347960,986177255704,[(7, 1509628116598)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,123262207002,562676014912,985978256484,[(39, 198999220),(15, 1509667916442)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,123262207002,-1538681347960,985978256484,[(39, 2037197213199),(23, 198999220)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,123222407158,112385151439,985739457420,[(55, 238799064),(47, 238799064),(31, 238799064)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,123302006846,-1573392120159,986177255704,[(11, 159199376)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,123262207002,553209440676,985978256484,[(75, 198999220),(15, 198999220)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,123222407158,557942727794,985739457420,[(79, 238799064),(31, 238799064)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,123222407158,557942727794,985739457420,[(79, 1509707716286),(47, 238799064)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,123182607314,384670336989,985460858512,[(111, 278598908),(95, 278598908),(63, 278598908)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,39799844,112385151439,318398752,[(63, 1003232148490)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,308430485035,0,[(191, 318398752),(127, 985460858512)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(22, 100, 9071364628075),(21, 28, 3756303588543),(20, 72, -65647035938388),(19, 22, -7117788476810),(18, 22, -34215110013757),(17, 11, -20217745275849),(16, 3, -11894332209942),(15, 28, -24334196569177),(14, 6, -6828809755830),(13, 11, -3509454869811),(12, 3, -7261793141679),(11, 11, -14002618317316),(10, 3, -5679205251408),(9, 8, -8325602057328),(8, 2, 15358611647210),(7, 3, -11894809808070),(6, 1, -2391663882063),(5, 3, -11790677491473),(4, 1, -2391663882063),(3, 2, -4783327764126),(2, 1, -2391743481751),(1, 1, -2391743481751),(0, 1, -2391783281595)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,30,[]⟩]
def batchB001 : List Choice := [⟨7,78,[1,56]⟩]
def batchB002 : List Choice := [⟨9,63,[]⟩]
def hB003P00000_1 : List Nat := [1,2,49,61,74,79,87,88]
def hB003P00000_2 : List Nat := [101,106]
def batchB003 : List Choice := [⟨11,113,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨13,0,[]⟩,⟨15,4,[]⟩,⟨23,11,[1]⟩,⟨31,2,[]⟩,⟨39,3,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,27,[1,2,15,20]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 228784893929339674897530003669565511213158942494072264008956236977180947552551444712170789599618187899808219795048410055086088390389002391986476321316237246452975854671422698874284010101089228142071557678113747953629093342664399516874296215329776758687244676573969898420447484077757937564612721277430858836157695878493288983196533680077402729975184412743624460427489362220952226694355174195222)] 6 3424126143874234379)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 6, 402372897340193068807441383466358886405425344828078703795879221667666803945066504697582588560752199834932789922797197614174346958282857536478217167139558399922383947725695970623440638183608716722198)] 1 95),(Sparse.frame 125 [(2251799813685248, 6, 24025336552283331858237425745283411940689425239783164429264099402621870546431927963769496818752478933369719123919962403746475285155424985265150796999411302378280930958328191352963399634366261153349189654)] 2 194639),(Sparse.frame 126 [(1125899906842624, 6, 12133494260759788702712434424603791224212697399800997427856882413545239650844455360824957910906002748131091084924148612129643793481699907439680399890928008658066209944530537277026953565489081777766422)] 2 194639),(Sparse.frame 127 [(562949953421312, 12, 228784893929339674897530003669565511213158942494072264008956236977180947552551444712170789599618187899808219795048410055086088390389002391986476321316237246452975854671422698874284010101089228142071557678113747953629093342664399516874296215329776758687244676573969898420447484077757937564612721277430858836157695878493288983196533680077402729975184412743624460427489362220952226694355174195222)] 2 194639)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  Sparse.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 113 :=
  Sparse.segment view sB003P00000_1 96 hB003P00000_2 [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R01448

namespace NOTTKernel.R01448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,63],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01448
