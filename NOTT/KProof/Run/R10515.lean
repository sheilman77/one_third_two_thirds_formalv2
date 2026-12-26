import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,5,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007855802002,[],[[452055113888000000,0,4,5],[495955050940700000,0,5,6],[12997458792800000,2,1,2],[2610714332850000000,1,6],[11222574290000000,1,0],[11222574290000000,1,1],[11222574290000000,1,2],[11222574290000000,1,3],[11222574290000000,1,4],[11222574290000000,1,5]]⟩
def wire : List Int := (([7,7,-5206016919201,18,0,0,0,267804977859,0,0,1,1,0,266682720430,0,1,0,1122257429,2,1,0,6733544574,0,1,0,261071433285,3,2,1,5611287145,0,2,2,2244514858,1,522142866570,5,2,1,525509638857,0,1,1,-517653836854,7,3,1,264438205572] ++ [0,2,5,783214299855,3,-776480755281,15,4,1,263315948143,0,1,7,4489029716,31,5,1,262193690714,0,1,15,5611287145,37,3,1,524387381428,0,1,5,4523917911167,39,4,1,263315948143,0,2,37,1044285733140,7,4525040168596,47,5,1,262193690714,0,2,39,5611287145]) ++ ([15,4526162426025,63,6,1,261071433285,0,2,47,6733544574,31,6733544574,71,4,1,3366772287,0,1,7,6003836242547,79,5,1,2244514858,0,2,71,5611287145,15,6264907675832,95,6,1,1122257429,0,2,79,6733544574,31,6525979109117,103,5,1,2244514858,0,2,71,4526162426025] ++ [39,1305357166425,111,6,1,1122257429,0,3,103,6733544574,79,4527284683454,47,1566428599710,127,7,1,0,0,3,111,7855802003,95,7855802003,63,1827500032995]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,37,39,47,63,71,79,95,103,111,127],18,127,-5206016919201,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,267804977859,0,1331169087292,[],[0,1,2,3,5,7,15,31,37,39,47,63,71,79,95,103,111,127]⟩] [⟨1,266682720430,0,1589996005719,[(0, 1122257429)],[1,3,5,7,15,31,37,39,47,63,71,79,95,103,111,127]⟩]) (HAppend.hAppend [⟨2,6733544574,0,1070097654007,[(0, 261071433285)],[2,3,7,15,31,39,47,63,71,79,95,103,111,127]⟩] [⟨3,5611287145,0,1067853139149,[(2, 2244514858),(1, 522142866570)],[3,7,15,31,39,47,63,71,79,95,103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,525509638857,0,2627548194285,[(1, -517653836854)],[5,7,15,31,37,39,47,63,71,79,95,103,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,264438205572,0,1844333894430,[(5, 783214299855),(3, -776480755281)],[7,15,31,39,47,63,71,79,95,103,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,263315948143,0,1839844864714,[(7, 4489029716)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,262193690714,0,1834233577569,[(15, 5611287145)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,524387381428,0,2364232246142,[(5, 4523917911167)],[37,39,47,63,103,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,263315948143,0,1319946513002,[(37, 1044285733140),(7, 4525040168596)],[39,47,63,103,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,262193690714,0,1574284401713,[(39, 5611287145),(15, 4526162426025)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,261071433285,0,1827500032995,[(47, 6733544574),(31, 6733544574)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3366772287,0,20200633722,[(7, 6003836242547)],[71,79,95,103,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2244514858,0,14589346577,[(71, 5611287145),(15, 6264907675832)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1122257429,0,7855802003,[(79, 6733544574),(31, 6525979109117)],[95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2244514858,0,14589346577,[(71, 4526162426025),(39, 1305357166425)],[103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1122257429,0,7855802003,[(103, 6733544574),(79, 4527284683454),(47, 1566428599710)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 7855802003),(95, 7855802003),(63, 1827500032995)],[127]⟩])))))).toArray,[3,5,7,15,31,37,39,47,63,71,79,95,103,111]⟩
def initial : Sparse.Cells := [(17, 39, 60987572002203),(16, 20, 55573260453031),(15, 7, 17996703371699),(14, 9, 8131926824319),(13, 6, 4601035754534),(12, 3, 1893760252048),(11, 10, -21220433863184),(10, 7, -5200321783914),(9, 4, -2696972824124),(8, 1, -1198630587459),(7, 3, -16087447525010),(6, 3, -16104281386445),(5, 3, -16117748475593),(4, 1, -5722548498626),(3, 2, -9625452766260),(2, 1, -4944945485916),(1, 1, -5204894661772),(0, 1, -5206016919201)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,30,31,47,48,54,67,68,74,78,79,85,86,87,91,93,95]
def hB000P00000_2 : List Nat := [100,101,111,112,122,123,124,126,128,131,135,136,137,139,141,143,147,148,149,150,152,153,155,156,158,159,161,162]
def batchB000 : List Choice := [⟨3,166,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,74,[1,28,29,33,46,47,52,56,57,63,64,65,69,71,73]⟩]
def batchB002 : List Choice := [⟨7,54,[1,16,17,18,23,27,28,29,31,33,36,37,38,39,41,42,44,45,47,48,50]⟩,⟨15,35,[1,5,6,7,9,11,13,17,18,19,20,22,23,25,26,28,29,31,32]⟩]
def batchB004 : List Choice := [⟨31,24,[1,2,3,4,6,7,8,10,11,12,14,15,16,18,19,20,22,23]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 4156506574230593734056752669413615073071279589761375191050308118855121067654599302905251892957682149369660163670156944755180465894561239135352293066640963776220409274219634143471809085126747956762247806972435222187972289177182865642119692080270698386687119816815421164526921494064745403573301523028649688959957196702462075901783891801928798418860438462079428720590395192368666156859493925320764688271901764437095715020048891925856273)] 7 4650273546396304947203)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 13, 4674347678840681838041426449194403367608225998124125613848447003368860864290939603399138040597137892412194317329088028760351539530496167389890024176804830600141703321878247455856173290340553087385119779805230499928454661722102299160170246538911382477516707946010497580522163809252724915936329311498588111986647268249944249098825250113892813813104292818077506500523859958718657660423470078548356246781639714957965368074433283225286390078990529110033)] 3 264337447),(Sparse.frame 127 [(1125899906842624, 13, 4156506574230593734056752669413615073071279589761375191050308118855121067654599302905251892957682149369660163670156944755180465894561239135352293066640963776220409274219634143471809085126747956762247806972435222187972289177182865642119692080270698386687119816815421164526921494064745403573301523028649688959957196702462075901783891801928798418860438462079428720590395192368666156859493925320764688271901764437095715020048891925856273)] 6 2270641380076320775)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 166 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 70 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R10515

namespace NOTTKernel.R10515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,5,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10515
