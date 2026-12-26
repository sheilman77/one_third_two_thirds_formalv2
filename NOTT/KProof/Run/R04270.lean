import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031450213241,[],[[42932982300660000,7,4,5],[14173348165240000000,1,6],[31327727658160000000,1,7],[1164456740905000000000,5,5,7],[39312766550000000,1,0],[39312766550000000,1,1],[39312766550000000,1,2],[39312766550000000,1,3],[39312766550000000,1,4],[39312766550000000,1,5]]⟩
def wire : List Int := (([8,2,-39855995886124,30,0,0,0,4573695242269,0,0,1,1,0,4569763965614,0,1,0,3931276655,2,1,1,4569763965614,0,1,0,3931276655,3,2,1,6797388704947,0,2,2,-4455249478666,1,-4455249478666,5,2,1,4565832688959,0,1,1,7862553310,7,3,1,6793457428292] ++ ([0,2,5,-6682874217999,3,11793829965,9,2,1,4565832688959,0,1,1,7862553310,11,3,1,6793457428292,0,2,9,-6682874217999,3,11793829965,13,3,1,4561901412304,0,2,9,11793829965,5,11793829965,15,4,1,6789526151637,0,3,13,-8910498957332,11,15725106620,7,15725106620,23,4] ++ [1,1429128646489,0,1,7,21457315127212,31,5,1,1425197369834,0,2,23,19656383275,15,26821643909015,35,3,1,8757842176548,0,1,3,-5881360414803,39,4,1,8753910899893,0,2,35,15725106620,7,-7841813886404,43,4,1,8753910899893,0,2,35,15725106620,11,-7841813886404,47,5,1,8749979623238])) ++ (([0,3,43,19656383275,39,19656383275,15,-9802267358005,55,5,1,3389582118090,0,2,39,26821643909015,23,-9802267358005,63,6,1,3385650841435,0,3,55,23587659930,47,32185972690818,31,-11762720829606,73,3,1,3148497872435,0,1,9,4252004449572,75,4,1,5376122611768,0,2,73,-8910498957332,11,5669339266096] ++ [77,4,1,3144566595780,0,2,73,15725106620,13,5669339266096,79,5,1,5372191335113,0,3,77,-11138123696665,75,19656383275,15,7086674082620,95,6,1,7862553310,0,2,79,32185972690818,31,8504008899144,107,5,1,7336576083369,0,2,75,-9802267358005,43,7086674082620,111,6,1,7332644806714,0,3]) ++ ([107,23587659930,79,-11762720829606,47,8504008899144,127,7,1,1968316024911,0,3,111,37550301472621,95,-13723174301207,63,9921343715668,175,6,1,6781663598327,0,1,47,11809896149466,191,7,1,1417334816524,0,2,175,37550301472621,63,13778212174377,239,7,1,5364328781803,0,2,175,9921343715668,111,13778212174377,255,8] ++ [1,0,0,3,239,42914630254424,191,11338678532192,127,15746528199288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,175,191,239,255],30,255,-39855995886124,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4573695242269,0,25333253919678,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4569763965614,0,25329322643023,[(0, 3931276655)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,175,191,239,255]⟩] [⟨2,4569763965614,0,27560878659011,[(0, 3931276655)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6797388704947,0,32016128137677,[(2, -4455249478666),(1, -4455249478666)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4565832688959,0,25321460089713,[(1, 7862553310)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6793457428292,0,32004334307712,[(5, -6682874217999),(3, 11793829965)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4565832688959,0,27338932448426,[(1, 7862553310)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6793457428292,0,37364731812860,[(9, -6682874217999),(3, 11793829965)],[11,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4561901412304,0,28438507748908,[(9, 11793829965),(5, 11793829965)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6789526151637,0,37349006706240,[(13, -8910498957332),(11, 15725106620),(7, 15725106620)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1429128646489,0,10547019180500,[(7, 21457315127212)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1425197369834,0,10527362797225,[(23, 19656383275),(15, 26821643909015)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8757842176548,0,51977847382134,[(3, -5881360414803)],[35,39,43,47,55,63,107,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,8753910899893,0,51962122275514,[(35, 15725106620),(7, -7841813886404)],[39,47,55,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,8753910899893,0,57322519780662,[(35, 15725106620),(11, -7841813886404)],[43,47,63,107,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,8749979623238,0,57302863397387,[(43, 19656383275),(39, 19656383275),(15, -9802267358005)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3389582118090,0,25140478366499,[(39, 26821643909015),(23, -9802267358005)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3385650841435,0,25116890706569,[(55, 23587659930),(47, 32185972690818),(31, -11762720829606)],[63,127,191,255]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨18,3148497872435,0,23086927998854,[(9, 4252004449572)],[73,75,77,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5376122611768,0,34228982972174,[(73, -8910498957332),(11, 5669339266096)],[75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,3144566595780,0,23071202892234,[(73, 15725106620),(13, 5669339266096)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5372191335113,0,34209326588899,[(77, -11138123696665),(75, 19656383275),(15, 7086674082620)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7862553310,0,2023353898081,[(79, 32185972690818),(31, 8504008899144)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨23,7336576083369,0,53320417331839,[(75, -9802267358005),(43, 7086674082620)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,7332644806714,0,53296829671909,[(107, 23587659930),(79, -11762720829606),(47, 8504008899144)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,1968316024911,0,15746528199288,[(111, 37550301472621),(95, -13723174301207),(63, 9921343715668)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6781663598327,0,48888980004813,[(47, 11809896149466)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1417334816524,0,11338678532192,[(175, 37550301472621),(63, 13778212174377)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,5364328781803,0,42914630254424,[(175, 9921343715668),(111, 13778212174377)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 42914630254424),(191, 11338678532192),(127, 15746528199288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(29, 220, 650353541926665),(28, 60, -2017128916070452),(27, 55, -528008644886000),(26, 18, -751250056133922),(25, 105, -1656399492578123),(24, 42, -2023147958142388),(23, 9, -425377951817395),(22, 26, -258193516222946),(21, 15, -610785456180555),(20, 3, -103902610420163),(19, 4, -162612795556129),(18, 1, -35592197606587),(17, 37, -962457865711205),(16, 8, -225034211180148),(15, 18, -963828186824310),(14, 5, -258989457242346),(13, 5, -258989457242346),(12, 2, -100377349005876),(11, 11, -223741748295245),(10, 3, -70746171408862),(9, 8, -367627697308328),(8, 2, -79664816452388),(7, 3, -135118116790498),(6, 1, -39844202056159),(5, 3, -135118116790498),(4, 1, -39844202056159),(3, 2, -88614628176270),(2, 1, -39852064609469),(1, 1, -39852064609469),(0, 1, -39855995886124)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,11,[]⟩,⟨9,12,[]⟩,⟨11,8,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,18,[15]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04270

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04270

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04270

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04270

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04270

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04270

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04270

namespace NOTTKernel.R04270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04270
