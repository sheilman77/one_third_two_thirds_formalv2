import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,11,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034274282958,[],[[14430838506810000,7,4,5],[167446601385200000,4,5,6],[34412250677330000,7,6,7],[19666706758160000000,1,8],[1478362645580000000000,5,7,8],[38082536620000000,1,0],[38082536620000000,1,1],[38082536620000000,1,2],[38082536620000000,1,3],[38082536620000000,1,4],[38082536620000000,1,5],[38082536620000000,1,6],[38082536620000000,1,7]]⟩
def wire : List Int := ((([9,7,-18274831794206,36,0,0,0,1997136705108,0,0,1,1,0,1993328451446,0,1,0,3808253662,2,1,0,1993328451446,0,1,0,3808253662,3,2,1,1989520197784,0,2,2,7616507324,1,7616507324,5,2,1,2470099814680,0,1,1,-953542726468,7,3,1,2466291561018] ++ [0,2,5,11424760986,3,-1430314089702,11,3,1,4441292206097,0,1,3,-7355316024939,15,4,1,4918063569331,0,2,11,-1907085452936,7,-9807088033252,21,3,1,664529219251,0,1,5,5416711786287,23,4,1,660720965589,0,2,21,15233014648,7,7222282381716,31,5,1,3112492973902,0,2]) ++ ([23,-12258860041565,15,9027852977145,37,3,1,2113008272039,0,1,5,1071274627923,39,4,1,2109200018377,0,2,37,15233014648,7,1428366170564,47,5,1,4560972026690,0,2,39,-12258860041565,15,1785457713205,53,4,1,307437676610,0,2,37,7222282381716,21,1428366170564,55,5,1,303629422948,0,3] ++ [53,19041268310,39,9027852977145,23,1785457713205,63,6,1,2755401431261,0,3,55,-14710632049878,47,10833423572574,31,2142549255846,75,4,1,1693507282161,0,1,11,10991139695744,79,5,1,2170278645395,0,2,75,-2383856816170,15,13738924619680,95,6,1,364708049966,0,2,79,10833423572574,31,16486709543616,111,6])) ++ (([1,1813187102754,0,2,79,2142549255846,47,16486709543616,127,7,1,7616507325,0,3,111,12638994168003,95,2499640798487,63,19234494467552,139,4,1,4921983729008,0,1,11,-1922766091644,143,5,1,5398755092242,0,2,139,-2383856816170,15,-2403457614555,159,6,1,3593184496813,0,2,143,10833423572574,31,-2884149137466] ++ [175,6,1,5041663549601,0,2,143,2142549255846,47,-2884149137466,191,7,1,3236092954172,0,3,175,12638994168003,159,2499640798487,63,-3364840660377,203,5,1,2174198805072,0,2,139,13738924619680,75,-2403457614555,207,6,1,2650970168306,0,3,203,-2860628179404,143,16486709543616,79,-2884149137466,223,7,1,845399572877]) ++ ([0,3,207,12638994168003,159,19234494467552,95,-3364840660377,239,7,1,2293878625665,0,3,207,2499640798487,175,19234494467552,111,-3364840660377,255,8,1,488308030236,0,4,239,14444564763432,223,2856732341128,191,21982279391488,127,-3845532183288,415,7,1,3104876466577,0,1,159,3418156211652,447,8,1,2747784923936,0,2] ++ [415,2856732341128,191,3906464241888,479,8,1,357091542641,0,2,415,21982279391488,223,3906464241888,511,9,1,0,0,3,479,3213823883769,447,24730064315424,255,4394772272124])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,415,447,479,511],36,511,-18274831794206,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1997136705108,0,10987487258865,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,415,447,479,511]⟩] [⟨1,1993328451446,0,10983679005203,[(0, 3808253662)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,1993328451446,0,12658145019053,[(0, 3808253662)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,415,447,479,511]⟩] [⟨3,1989520197784,0,12650528511729,[(2, 7616507324),(1, 7616507324)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2470099814680,0,11937221731671,[(1, -953542726468)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2466291561018,0,14080842601431,[(5, 11424760986),(3, -1430314089702)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4441292206097,0,22489587339471,[(3, -7355316024939)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4918063569331,0,27621229079577,[(11, -1907085452936),(7, -9807088033252)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,664529219251,0,6520509945384,[(5, 5416711786287)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,660720965589,0,6858560219715,[(21, 15233014648),(7, 7222282381716)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3112492973902,0,19535590430939,[(23, -12258860041565),(15, 9027852977145)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2113008272039,0,12314426156536,[(5, 1071274627923)],[37,39,47,53,55,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2109200018377,0,14100955483655,[(37, 15233014648),(7, 1428366170564)],[39,47,55,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4560972026690,0,29674943800455,[(39, -12258860041565),(15, 1785457713205)],[47,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,307437676610,0,5092143774820,[(37, 7222282381716),(21, 1428366170564)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,303629422948,0,5073102506510,[(53, 19041268310),(39, 9027852977145),(23, 1785457713205)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2755401431261,0,19783734556388,[(55, -14710632049878),(47, 10833423572574),(31, 2142549255846)],[63,127,191,255,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨17,1693507282161,0,11498447643727,[(11, 10991139695744)],[75,79,95,111,127,203,207,223,239,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2170278645395,0,13882304459897,[(75, -2383856816170),(15, 13738924619680)],[79,95,111,127,207,223,239,255,479,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,364708049966,0,3048880887323,[(79, 10833423572574),(31, 16486709543616)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1813187102754,0,13188234256839,[(79, 2142549255846),(47, 16486709543616)],[111,127,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7616507325,0,549240088836,[(111, 12638994168003),(95, 2499640798487),(63, 19234494467552)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,4921983729008,0,30637578733936,[(11, -1922766091644)],[139,143,159,175,191,203,207,223,239,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,5398755092242,0,36245991837276,[(139, -2383856816170),(15, -2403457614555)],[143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3593184496813,0,26354782593209,[(143, 10833423572574),(31, -2884149137466)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5041663549601,0,38073831503108,[(143, 2142549255846),(47, -2884149137466)],[175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨26,3236092954172,0,26377051663612,[(175, 12638994168003),(159, 2499640798487),(63, -3364840660377)],[191,255,447,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,2174198805072,0,16898654114256,[(139, 13738924619680),(75, -2403457614555)],[203,207,223,239,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨28,2650970168306,0,19759282293660,[(203, -2860628179404),(143, 16486709543616),(79, -2884149137466)],[207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,845399572877,0,7120288125657,[(207, 12638994168003),(159, 19234494467552),(95, -3364840660377)],[223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,2293878625665,0,18839337035556,[(207, 2499640798487),(175, 19234494467552),(111, -3364840660377)],[239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,488308030236,0,4394772272124,[(239, 14444564763432),(223, 2856732341128),(191, 21982279391488),(127, -3845532183288)],[255,511]⟩] (List.replicate 159 (default : Site))) (HAppend.hAppend [⟨32,3104876466577,0,25196103275257,[(159, 3418156211652)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,2747784923936,0,24730064315424,[(415, 2856732341128),(191, 3906464241888)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,357091542641,0,3213823883769,[(415, 21982279391488),(223, 3906464241888)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,0,0,0,[(479, 3213823883769),(447, 24730064315424),(255, 4394772272124)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,415,447,479]⟩
def initial : Sparse.Cells := [(35, 362, 1354359119558198),(34, 66, -25493440345281),(33, 76, -1311121848817913),(32, 16, -308070320948431),(31, 220, -367472755446866),(30, 50, -684521727063578),(29, 50, -264462801755058),(28, 18, -301234967899875),(27, 4, -61667211014186),(26, 60, -1283147099840810),(25, 16, -481536102663479),(24, 16, -362760820334863),(23, 7, -214941444878537),(22, 2, -55082978299606),(21, 60, -88610814507420),(20, 16, -200658651787790),(19, 16, -81883369459174),(18, 7, -108401722132586),(17, 2, -29255166724830),(16, 28, -586852797815752),(15, 10, -103199074206932),(14, 2, -23310497567534),(13, 9, -255635160338670),(12, 4, -72453543864619),(11, 1, -18153291639089),(10, 9, -197695998227150),(9, 4, -50726358072799),(8, 1, -13807854480725),(7, 5, -143073464873816),(6, 2, -51237446116318),(5, 3, -58600583751870),(4, 1, -19224566267012),(3, 2, -36526814066440),(2, 1, -18271023540544),(1, 1, -18271023540544),(0, 1, -18274831794206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,42,[]⟩,⟨7,10,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,28,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨37,10,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,6,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩]
def batchB017 : List Choice := [⟨111,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB017))⟩
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB017))
end NOTTKernel.R08104

namespace NOTTKernel.R08104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,11,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08104
