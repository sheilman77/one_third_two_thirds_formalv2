import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,21,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006814159136,[],[[553716050865400000,0,6,7],[127968508429800000,4,5,6],[110600672088100000,4,6,7],[20771476861660000000,32,8,100,997,9970,5],[7571287930000000,1,0],[7571287930000000,1,1],[7571287930000000,1,2],[7571287930000000,1,3],[7571287930000000,1,4],[7571287930000000,1,5],[7571287930000000,1,6],[7571287930000000,1,7],[7571287930000000,1,8]]⟩
def wire : List Int := (([9,7,-21672455411897,29,0,0,0,2083961845300,0,0,1,1,0,2083204716507,0,1,0,757128793,2,1,0,2083204716507,0,1,0,757128793,3,2,1,2082447587714,0,2,2,1514257586,1,1514257586,5,2,1,2082447587714,0,1,1,1514257586,7,3,1,2081690458921] ++ ([0,2,5,2271386379,3,2271386379,11,3,1,2174851533058,0,1,3,-277211836032,15,4,1,2347772767683,0,2,11,-691684938500,7,-1064329235048,21,3,1,2162207748202,0,1,5,-239280481464,23,4,1,2161450619409,0,2,21,3028515172,7,-319040641952,31,5,1,2427532928171,0,2] ++ [23,-1330411543810,15,-398800802440,43,4,1,801248245831,0,1,11,5494413148908,47,5,1,974169480456,0,2,43,-864606173125,15,6868016436135,63,6,1,1053929640944,0,2,47,-478560962928,31,8241619723362,79,5,1,2347015638890,0,1,15,3785643965,95,6,1,2426775799378,0,2,79,-478560962928])) ++ ([31,4542772758,111,6,1,973412351663,0,2,79,8241619723362,47,4542772758,127,7,1,1053172512151,0,3,111,-558321123416,95,9615223010589,63,5299901551,149,4,1,3186940051010,0,1,21,1438231297422,151,5,1,3186182922217,0,2,149,3785643965,23,413498994614,159,6,1,3452265230979,0,2] ++ ([151,-1596493852572,31,-611233308194,191,7,1,2078661943752,0,2,159,9615223010589,63,-1635965611002,223,7,1,3451508102186,0,2,159,5299901551,95,-7173126119656,255,8,1,2077904814959,0,3,223,10988826297816,191,6057030344,127,-8197858422464,407,6,1,1108278107258,0,1,151,12467428889754,415,7,1,1374360416020] ++ [0,2,407,-1862576161334,159,14545333704713,447,8,1,757128793,0,2,415,10988826297816,191,16623238519672,479,8,1,1373603287227,0,2,415,6057030344,223,16623238519672,511,9,1,0,0,3,479,12362429585043,447,6814159137,255,18701143334631])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511],29,511,-21672455411897,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2083961845300,0,14304373087639,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2083204716507,0,14303615958846,[(0, 757128793)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩] [⟨2,2083204716507,0,14303615958846,[(0, 757128793)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2082447587714,0,14302101701260,[(2, 1514257586),(1, 1514257586)],[3,7,11,15,23,31,43,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2082447587714,0,15755465148975,[(1, 1514257586)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2081690458921,0,15753193762596,[(5, 2271386379),(3, 2271386379)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2174851533058,0,14579313537292,[(3, -277211836032)],[11,15,31,43,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2347772767683,0,16817522997644,[(11, -691684938500),(7, -1064329235048)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2162207748202,0,17422821508442,[(5, -239280481464)],[21,23,31,63,95,127,149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2161450619409,0,17419792993270,[(21, 3028515172),(7, -319040641952)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2427532928171,0,18750204537080,[(23, -1330411543810),(15, -398800802440)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,801248245831,0,9084900388384,[(11, 5494413148908)],[43,47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,974169480456,0,9949506561509,[(43, -864606173125),(15, 6868016436135)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1053929640944,0,10508584813718,[(47, -478560962928),(31, 8241619723362)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,2347015638890,0,18186583512113,[(15, 3785643965)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2426775799378,0,20118507922756,[(79, -478560962928),(31, 4542772758)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,973412351663,0,9944963788751,[(79, 8241619723362),(47, 4542772758)],[111,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1053172512151,0,10503284912167,[(111, -558321123416),(95, 9615223010589),(63, 5299901551)],[127,255,511]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3186940051010,0,21604278829338,[(21, 1438231297422)],[149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3186182922217,0,21600493185373,[(149, 3785643965),(23, 413498994614)],[151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3452265230979,0,25540974161666,[(151, -1596493852572),(31, -611233308194)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,2078661943752,0,16630052678809,[(159, 9615223010589),(63, -1635965611002)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,3451508102186,0,28985668104715,[(159, 5299901551),(95, -7173126119656)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2077904814959,0,18701143334631,[(223, 10988826297816),(191, 6057030344),(127, -8197858422464)],[255,511]⟩] (List.replicate 151 (default : Site))) (HAppend.hAppend [⟨24,1108278107258,0,9133064295619,[(151, 12467428889754)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1374360416020,0,10995640456953,[(407, -1862576161334),(159, 14545333704713)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,757128793,0,6814159137,[(415, 10988826297816),(191, 16623238519672)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1373603287227,0,12362429585043,[(415, 6057030344),(223, 16623238519672)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 12362429585043),(447, 6814159137),(255, 18701143334631)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479]⟩
def initial : Sparse.Cells := [(28, 196, 145096908336156),(27, 47, -466915628356120),(26, 49, 56653251009772),(25, 19, -178843961618152),(24, 5, -44343602973452),(23, 100, -1896123132075330),(22, 28, -753637428865320),(21, 30, -471987642620740),(20, 14, -328822149704012),(19, 5, -106680747422222),(18, 1, -20471233209560),(17, 42, -634056854094950),(16, 12, -185986043790240),(15, 14, -324465712107838),(14, 5, -113455959002836),(13, 16, -251603165288942),(12, 7, -113769982813520),(11, 2, -32905965425284),(10, 9, -208657833245184),(9, 4, -87867295835083),(8, 1, -21909464506982),(7, 5, -113474887222661),(6, 2, -43894791723100),(5, 3, -65003737917417),(4, 1, -21670184025518),(3, 2, -43340368051036),(2, 1, -21671698283104),(1, 1, -21671698283104),(0, 1, -21672455411897)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,63,[]⟩]
def batchB001 : List Choice := [⟨5,38,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨11,37,[]⟩,⟨15,16,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨43,14,[]⟩]
def batchB009 : List Choice := [⟨47,8,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,3,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB009))
end NOTTKernel.R08666

namespace NOTTKernel.R08666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,21,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08666
