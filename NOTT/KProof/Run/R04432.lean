import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028464357112,[],[[74047618219100000,4,3,4],[45060953301290000,7,4,5],[2508912021900000000,1,6],[39260547499670000000,1,7],[583598624801000000000,5,5,7],[35580446390000000,1,0],[35580446390000000,1,1],[35580446390000000,1,2],[35580446390000000,1,3],[35580446390000000,1,4],[35580446390000000,1,5]]⟩
def wire : List Int := (([8,2,-37159898655215,30,0,0,0,4198294219989,0,0,1,1,0,4248642841414,0,1,0,-50348621425,2,1,1,4194736175350,0,1,0,3558044639,3,2,1,5948673415880,0,2,2,-3507874481060,1,-3400061148932,5,2,1,4245084796775,0,1,1,7116089278,7,3,1,5999022037305] ++ ([0,2,5,-5261811721590,3,-151045864275,9,2,1,3450701948521,0,1,1,1595881785786,11,3,1,5150732522987,0,2,9,-5100091723398,3,2393822678679,13,3,1,3447143903882,0,2,9,10674133917,5,2393822678679,15,4,1,5201081144412,0,3,13,-7015748962120,11,-201394485700,7,3191763571572,23,4] ++ [1,1055948184361,0,1,7,19772295411776,31,5,1,258007291468,0,2,23,3989704464465,15,24715369264720,35,3,1,9284013451768,0,1,3,-10006020107664,39,4,1,9334362073193,0,2,35,-201394485700,7,-13341360143552,43,4,1,8486072558875,0,2,35,3191763571572,11,-13341360143552,47,5,1,8536421180300])) ++ (([0,3,43,-251743107125,39,3989704464465,15,-16676700179440,55,5,1,4391288220249,0,2,39,24715369264720,23,-16676700179440,63,6,1,3593347327356,0,3,55,4787645357358,47,29658443117664,31,-20012040215328,79,5,1,4950189942222,0,1,15,1254456010950,95,6,1,7116089278,0,2,79,29658443117664,31,1505347213140] ++ [111,6,1,8285529978110,0,2,79,-20012040215328,47,1505347213140,127,7,1,3342456125166,0,3,111,34601516970608,95,-23347380251216,63,1756238415330,163,4,1,5941557326602,0,1,35,13369824500664,167,5,1,5991905948027,0,2,163,-251743107125,39,16712280625830,171,5,1,5143616433709,0,2,163,3989704464465]) ++ ([43,16712280625830,175,6,1,5193965055134,0,3,171,-302091728550,167,4787645357358,47,20054736750996,183,6,1,1048832095083,0,2,167,29658443117664,55,20054736750996,191,7,1,250891202190,0,3,183,5585586250251,175,34601516970608,63,23397192876162,239,7,1,4943073852944,0,2,175,1756238415330,111,23397192876162,255,8] ++ [1,0,0,3,239,39544590823552,191,2007129617520,127,26739649001328])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255],30,255,-37159898655215,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4198294219989,0,23354571585756,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,4248642841414,0,23404920207181,[(0, -50348621425)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] [⟨2,4194736175350,0,25000695494158,[(0, 3558044639)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5948673415880,0,28508569975218,[(2, -3507874481060),(1, -3400061148932)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4245084796775,0,23397804117903,[(1, 7116089278)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5999022037305,0,28659615839493,[(5, -5261811721590),(3, -151045864275)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3450701948521,0,22607910399769,[(1, 1595881785786)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5150732522987,0,29411590742272,[(9, -5100091723398),(3, 2393822678679)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3447143903882,0,22597236265852,[(9, 10674133917),(5, 2393822678679)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5201081144412,0,29612985227972,[(13, -7015748962120),(11, -201394485700),(7, 3191763571572)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1055948184361,0,8887320427717,[(7, 19772295411776)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,258007291468,0,4897615963252,[(23, 3989704464465),(15, 24715369264720)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,9284013451768,0,50369240378974,[(3, -10006020107664)],[35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,9334362073193,0,52362821883487,[(35, -201394485700),(7, -13341360143552)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,8486072558875,0,53018835485408,[(35, 3191763571572),(11, -13341360143552)],[43,47,63,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,8536421180300,0,55062765611346,[(43, -251743107125),(39, 3989704464465),(15, -16676700179440)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4391288220249,0,27647452618767,[(39, 24715369264720),(23, -16676700179440)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3593347327356,0,25404322493682,[(55, 4787645357358),(47, 29658443117664),(31, -20012040215328)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4950189942222,0,33050711867776,[(15, 1254456010950)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,7116089278,0,3392268750112,[(79, 29658443117664),(31, 1505347213140)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,8285529978110,0,61341165971936,[(79, -20012040215328),(47, 1505347213140)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,3342456125166,0,26739649001328,[(111, 34601516970608),(95, -23347380251216),(63, 1756238415330)],[127,255]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨22,5941557326602,0,36999415878310,[(35, 13369824500664)],[163,167,171,175,183,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,5991905948027,0,37251158985435,[(163, -251743107125),(39, 16712280625830)],[167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5143616433709,0,36306554859578,[(163, 3989704464465),(43, 16712280625830)],[171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,5193965055134,0,36608646588128,[(171, -302091728550),(167, 4787645357358),(47, 20054736750996)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1048832095083,0,7592715867771,[(167, 29658443117664),(55, 20054736750996)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,250891202190,0,2007129617520,[(183, 5585586250251),(175, 34601516970608),(63, 23397192876162)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,4943073852944,0,39544590823552,[(175, 1756238415330),(111, 23397192876162)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 39544590823552),(191, 2007129617520),(127, 26739649001328)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239]⟩
def initial : Sparse.Cells := [(29, 224, 597764874869554),(28, 58, -1773795515828748),(27, 84, -164703998790622),(26, 15, -146129910697398),(25, 32, -1049317929646632),(24, 7, -235134555067278),(23, 7, -257243989105610),(22, 2, -74546914731208),(21, 82, -2118571984257668),(20, 26, -1389004230252888),(19, 19, -224603160156887),(18, 8, -306680635973456),(17, 37, -1025984631677807),(16, 8, -256932917423404),(15, 18, -949323522393328),(14, 5, -252128452394150),(13, 5, -265754991289302),(12, 2, -101286563732536),(11, 11, -171748888469283),(10, 3, -64724671919382),(9, 8, -316716284061056),(8, 2, -70412999865620),(7, 3, -117201335374102),(6, 1, -35614365490854),(5, 3, -124041558154710),(4, 1, -37203131187362),(3, 2, -81274523517208),(2, 1, -37156340610576),(1, 1, -37210247276640),(0, 1, -37159898655215)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,22,[]⟩]
def batchB002 : List Choice := [⟨5,53,[]⟩,⟨7,31,[]⟩]
def batchB004 : List Choice := [⟨9,34,[]⟩,⟨11,11,[]⟩,⟨13,18,[]⟩,⟨15,10,[]⟩]
def batchB008 : List Choice := [⟨23,24,[16,17,20,22,23]⟩,⟨31,7,[6]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB008))⟩
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB008))
end NOTTKernel.R04432

namespace NOTTKernel.R04432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04432
