import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,31,415],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037990417270,[],[[99353793036800000,4,5,6],[32228123439170000,7,6,7],[300215402321100000,4,7,8],[17701381736410000000,1,9],[1015156570590000000000,5,8,9],[37990417270000000,1,0],[37990417270000000,1,1],[37990417270000000,1,2],[37990417270000000,1,3],[37990417270000000,1,4],[37990417270000000,1,5],[37990417270000000,1,6],[37990417270000000,1,7],[37990417270000000,1,8]]⟩
def wire : List Int := ((([10,2,-17698622277931,38,0,0,0,1804329549180,0,0,1,1,0,1800530507453,0,1,0,3799041727,2,1,1,1800530507453,0,1,0,3799041727,3,2,1,1869061027057,0,2,2,-137061039208,1,-137061039208,5,2,1,1796731465726,0,1,1,7598083454,7,3,1,1865261985330] ++ [0,2,5,-205591558812,3,11397125181,9,2,1,1796731465726,0,1,1,7598083454,11,3,1,1865261985330,0,2,9,-205591558812,3,11397125181,13,3,1,1792932423999,0,2,9,11397125181,5,11397125181,15,4,1,1861462943603,0,3,13,-274122078416,11,15196166908,7,15196166908,23,4]) ++ ([1,2881049764574,0,1,7,-4063151116976,31,5,1,4183293667658,0,2,23,-6511219515420,15,-11609153620275,35,3,1,799394493632,0,1,3,3208999600275,39,4,1,795595451905,0,2,35,15196166908,7,4278666133700,43,4,1,795595451905,0,2,35,15196166908,11,4278666133700,47,5,1,791796410178] ++ [0,3,43,18995208635,39,18995208635,15,5348332667125,55,5,1,1811383231149,0,2,39,-5078938896220,23,5348332667125,63,6,1,3113627134233,0,3,55,-7813463418504,47,-13930984344330,31,6417999200550,95,6,1,1076860642971,0,1,31,18638598148122,127,7,1,7194109546,0,2,95,7487665733975,63,21745031172809])) ++ (([151,5,1,2879352230664,0,1,23,8487669550,159,6,1,4181596133748,0,2,151,-7813463418504,31,10185203460,183,6,1,1809685697239,0,2,151,6417999200550,55,10185203460,191,7,1,3111929600323,0,3,183,-9115707321588,159,7487665733975,63,11882737370,223,7,1,1075163109061,0,2,159,21745031172809] ++ [95,11882737370,255,8,1,5496575636,0,3,223,8557332267400,191,24851464197496,127,13580271280,287,6,1,4932778695073,0,1,31,-4496910164490,319,7,1,3863112161648,0,2,287,7487665733975,63,-5246395191905,351,7,1,1826345670386,0,2,287,21745031172809,95,-5246395191905,383,8,1,756679136961,0,3]) ++ ([351,8557332267400,319,24851464197496,127,-5995880219320,415,7,1,4931081161163,0,2,287,11882737370,159,-5246395191905,447,8,1,3861414627738,0,3,415,8557332267400,319,13580271280,191,-5995880219320,479,8,1,1824648136476,0,3,415,24851464197496,351,13580271280,223,-5995880219320,511,9,1,754981603051,0,4,479,9626998800825] ++ [447,27957897222183,383,15277805190,255,-6745365246735,927,8,1,4176099558112,0,1,415,6039852824408,959,9,1,3106433024687,0,2,927,9626998800825,447,6794834427459,991,9,1,1069666533425,0,2,927,27957897222183,479,6794834427459,1023,10,1,0,0,3,991,10696665334250,959,31064330246870,511,7549816030510])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023],38,1023,-17698622277931,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1804329549180,0,11742006861871,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨1,1800530507453,0,11738207820144,[(0, 3799041727)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend [⟨2,1800530507453,0,11738207820144,[(0, 3799041727)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨3,1869061027057,0,11875268859352,[(2, -137061039208),(1, -137061039208)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1796731465726,0,12724147667057,[(1, 7598083454)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1865261985330,0,12929739225869,[(5, -205591558812),(3, 11397125181)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1796731465726,0,12724147667057,[(1, 7598083454)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1865261985330,0,12929739225869,[(9, -205591558812),(3, 11397125181)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1792932423999,0,13706288472243,[(9, 11397125181),(5, 11397125181)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1861462943603,0,13980410550659,[(13, -274122078416),(11, 15196166908),(7, 15196166908)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2881049764574,0,20097931476485,[(7, -4063151116976)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4183293667658,0,26944294937152,[(23, -6511219515420),(15, -11609153620275)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,799394493632,0,8666269259077,[(3, 3208999600275)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,795595451905,0,8651073092169,[(35, 15196166908),(7, 4278666133700)],[39,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,795595451905,0,8651073092169,[(35, 15196166908),(11, 4278666133700)],[43,47,63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,791796410178,0,8632077883534,[(43, 18995208635),(39, 18995208635),(15, 5348332667125)],[47,63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1811383231149,0,14749598809360,[(39, -5078938896220),(23, 5348332667125)],[55,63,127,183,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3113627134233,0,22563062227864,[(55, -7813463418504),(47, -13930984344330),(31, 6417999200550)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1076860642971,0,8305696789030,[(31, 18638598148122)],[95,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,7194109546,0,818031055055,[(95, 7487665733975),(63, 21745031172809)],[127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2879352230664,0,22958206860233,[(23, 8487669550)],[151,159,183,191,223,255,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4181596133748,0,31106814223984,[(151, -7813463418504),(31, 10185203460)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,1809685697239,0,16540207659683,[(151, 6417999200550),(55, 10185203460)],[183,191,255,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3111929600323,0,25655914981271,[(183, -9115707321588),(159, 7487665733975),(63, 11882737370)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1075163109061,0,9361783051175,[(159, 21745031172809),(95, 11882737370)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,5496575636,0,804450783775,[(223, 8557332267400),(191, 24851464197496),(127, 13580271280)],[255,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,4932778695073,0,37867457275909,[(31, -4496910164490)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,3863112161648,0,32416558033196,[(287, 7487665733975),(63, -5246395191905)],[319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1826345670386,0,16122426103100,[(287, 21745031172809),(95, -5246395191905)],[351,383,479,511,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,756679136961,0,7565093835700,[(351, 8557332267400),(319, 24851464197496),(127, -5995880219320)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,4931081161163,0,42028279028831,[(287, 11882737370),(159, -5246395191905)],[415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3861414627738,0,35507713252693,[(415, 8557332267400),(319, 13580271280),(191, -5995880219320)],[447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,1824648136476,0,17176814831335,[(415, 24851464197496),(351, 13580271280),(223, -5995880219320)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,754981603051,0,7549816030510,[(479, 9626998800825),(447, 27957897222183),(383, 15277805190),(255, -6745365246735)],[511,1023]⟩] (List.replicate 415 (default : Site))) (HAppend.hAppend [⟨34,4176099558112,0,38654562556433,[(415, 6039852824408)],[927,959,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,3106433024687,0,31064330246870,[(927, 9626998800825),(447, 6794834427459)],[959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨36,1069666533425,0,10696665334250,[(927, 27957897222183),(479, 6794834427459)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,0,0,0,[(991, 10696665334250),(959, 31064330246870),(511, 7549816030510)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991]⟩
def initial : Sparse.Cells := [(37, 717, 3182095918695710),(36, 97, -423210083599081),(35, 160, -3531216718448947),(34, 25, -702827522358508),(33, 460, -2344262030212312),(32, 72, -908558070572196),(31, 135, -3986366813818029),(30, 25, -853823842968708),(29, 118, -819688124681828),(28, 22, -304969310602068),(27, 48, -1430610760924079),(26, 11, -370472448915372),(25, 135, -188287532497559),(24, 25, -221453282423980),(23, 62, -1544772796033842),(22, 11, -191348412595031),(21, 14, -410032571477736),(20, 3, -65697781354302),(19, 48, -177437393990929),(18, 11, -115981857476640),(17, 37, -948386012981947),(16, 8, -144986110470059),(15, 18, -239726031065984),(14, 5, -69913169627382),(13, 5, -69913169627382),(12, 2, -29245769350274),(11, 11, -321006437105982),(10, 3, -65723244362952),(9, 8, -142876305234570),(8, 2, -35351656055138),(7, 3, -53533791012024),(6, 1, -17687225152750),(5, 3, -53533791012024),(4, 1, -17687225152750),(3, 2, -35663768550824),(2, 1, -17694823236204),(1, 1, -17694823236204),(0, 1, -17698622277931)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,46,[]⟩,⟨3,36,[]⟩]
def batchB002 : List Choice := [⟨5,24,[]⟩,⟨7,16,[]⟩,⟨9,22,[]⟩,⟨11,14,[]⟩,⟨13,9,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨35,39,[]⟩,⟨39,14,[]⟩,⟨43,8,[]⟩,⟨47,5,[]⟩]
def batchB014 : List Choice := [⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,10,[]⟩,⟨127,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨927,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB007 batchB014))⟩
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB007 passB014))
end NOTTKernel.R05092

namespace NOTTKernel.R05092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,31,415],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05092
