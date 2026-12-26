import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010524612671,[],[[735944477585100000,0,2,3],[68189168649800000,4,1,2],[7003637900500000,7,2,3],[5579359575500000,7,5,6],[35018189502500000000,25,6,20,157],[15035160960000000,1,0],[15035160960000000,1,1],[15035160960000000,1,2],[15035160960000000,1,3],[15035160960000000,1,4],[15035160960000000,1,5],[15035160960000000,1,6]]⟩
def wire : List Int := (([7,4,-7325724169735,21,0,0,0,760530117496,0,0,1,1,1,982743736195,0,1,0,-222213618699,2,1,1,27493200125,0,1,0,733036917371,3,2,1,249706818824,0,2,2,-444427237398,1,1466073834742,5,2,1,739050981754,0,1,1,487385508882,7,3,1,6014064383] ++ [0,2,5,2199110752113,3,731078263323,9,2,1,1681604010149,0,1,1,5961724227943,11,3,1,1087242075028,0,2,9,1783085805363,3,4846839007239,13,3,1,1437911255708,0,2,9,731078263323,5,-2096580821862,15,4,1,843549320587,0,3,13,2377447740484,11,974771017764,7,-3350141024816,23,4]) ++ ([1,4510548287,0,1,7,6014064384,31,5,1,842045804491,0,2,23,-4187676281020,15,7517580480,43,4,1,389127619133,0,1,11,2792457823580,47,5,1,145434864692,0,2,43,1218463772205,15,3490572279475,63,6,1,143931348596,0,2,47,9021096576,31,4188686735370,75,4,1,943310726432] ++ ([0,1,11,575725394384,79,5,1,699617971991,0,2,75,1218463772205,15,719656742980,95,6,1,698114455895,0,2,79,9021096576,31,863588091576,107,5,1,245196270537,0,2,75,3490572279475,43,719656742980,111,6,1,1503516096,0,3,107,1462156526646,79,4188686735370,47,863588091576,127,7] ++ [1,0,0,3,111,10524612672,95,4886801191265,63,1007519440172])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,75,79,95,107,111,127],21,127,-7325724169735,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,760530117496,0,2034231902202,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,75,79,95,107,111,127]⟩] [⟨1,982743736195,0,3211696056971,[(0, -222213618699)],[1,3,5,7,9,11,13,15,23,31,43,47,63,75,79,95,107,111,127]⟩]) (HAppend.hAppend [⟨2,27493200125,0,1301194984831,[(0, 733036917371)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩] [⟨3,249706818824,0,1745622222229,[(2, -444427237398),(1, 1466073834742)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,739050981754,0,3213654711019,[(1, 487385508882)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6014064383,0,1014543958906,[(5, 2199110752113),(3, 731078263323)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1681604010149,0,6668120105396,[(1, 5961724227943)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1087242075028,0,4885034300033,[(9, 1783085805363),(3, 4846839007239)],[11,15,31,43,47,63,75,79,95,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1437911255708,0,6742132724207,[(9, 731078263323),(5, -2096580821862)],[13,15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,843549320587,0,4364684983723,[(13, 2377447740484),(11, 974771017764),(7, -3350141024816)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4510548287,0,1008529894522,[(7, 6014064384)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,842045804491,0,5196206175542,[(23, -4187676281020),(15, 7517580480)],[31,63,95,127]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨12,389127619133,0,2092576476453,[(11, 2792457823580)],[43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,145434864692,0,874112704248,[(43, 1218463772205),(15, 3490572279475)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,143931348596,0,1007519440172,[(47, 9021096576),(31, 4188686735370)],[63,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,943310726432,0,4963253418793,[(11, 575725394384)],[75,79,95,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,699617971991,0,4199211348042,[(75, 1218463772205),(15, 719656742980)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,698114455895,0,4886801191265,[(79, 9021096576),(31, 863588091576)],[95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,245196270537,0,1472681139318,[(75, 3490572279475),(43, 719656742980)],[107,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,1503516096,0,10524612672,[(107, 1462156526646),(79, 4188686735370),(47, 863588091576)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 10524612672),(95, 4886801191265),(63, 1007519440172)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,43,47,63,75,79,95,107,111]⟩
def initial : Sparse.Cells := [(20, 72, 104862922770591),(19, 28, 61006301573643),(18, 6, 16278380353049),(17, 22, -75753364255382),(16, 11, -24218781307618),(15, 3, -1501252000952),(14, 22, -10359757594100),(13, 11, 4598740271930),(12, 3, 5148945286636),(11, 11, -61133284017436),(10, 3, -16500221251095),(9, 8, -32130174567121),(8, 2, -10012268398582),(7, 3, -3228428184104),(6, 1, -1586213560491),(5, 3, -16518263444247),(4, 1, -7060552279552),(3, 2, -13118978443454),(2, 1, -6592687252364),(1, 1, -7547937788434),(0, 1, -7325724169735)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩]
def batchB001 : List Choice := [⟨2,56,[39]⟩,⟨3,20,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,24,[1,2,18]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,7,[1]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01234

namespace NOTTKernel.R01234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01234
