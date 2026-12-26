import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,111],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005369935617,[],[[115418155293100000,0,4,5],[734537245129800000,0,5,6],[7502229978860000,7,4,5],[7508942398380000000,1,7],[6712419520000000,1,0],[6712419520000000,1,1],[6712419520000000,1,2],[6712419520000000,1,3],[6712419520000000,1,4],[6712419520000000,1,5],[6712419520000000,1,6]]⟩
def wire : List Int := (([8,5,-9639919472394,23,0,0,0,755592933501,0,0,1,1,0,754921691549,0,1,0,671241952,2,1,0,754921691549,0,1,0,671241952,3,2,0,754250449597,0,2,2,1342483904,1,1342483904,5,2,1,754250449597,0,1,1,1342483904,7,3,1,940047133770] ++ [0,2,5,-557390052519,3,-557390052519,9,2,1,754250449597,0,1,1,1342483904,11,3,1,753579207645,0,2,9,2013725856,3,2013725856,13,3,1,753579207645,0,2,9,2013725856,5,2013725856,15,4,1,939375891818,0,3,13,-743186736692,11,-743186736692,7,2684967808,23,4]) ++ ([1,2684967808,0,1,7,3749448663848,31,5,1,2013725856,0,2,23,3356209760,15,4686810829810,39,4,1,1689598889704,0,1,7,-1844025470805,47,5,1,1688927647752,0,2,39,3356209760,15,-2593577226739,55,5,1,752236723742,0,2,39,4686810829810,23,-3747758779670,63,6,1,751565481790] ++ ([0,3,55,4027451712,47,5624172995772,31,-4497310535604,75,4,1,752907965693,0,1,11,7348057419106,79,5,1,938704649866,0,2,75,-928983420865,15,7348728661058,95,6,1,1342483904,0,2,79,5624172995772,31,7349399903010,111,6,1,1688256405800,0,2,79,-3343128982673,47,4027451712,127,7] ++ [1,750894239838,0,3,111,6561535161734,95,-5246862291538,63,4698693664,239,7,1,937362165962,0,1,111,5256259678866,255,8,1,0,0,2,239,7498897327696,127,6007153918704])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255],23,255,-9639919472394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,755592933501,0,4711970623709,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] [⟨1,754921691549,0,4711299381757,[(0, 671241952)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,754921691549,0,4711299381757,[(0, 671241952)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,754250449597,0,4709956897853,[(2, 1342483904),(1, 1342483904)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,754250449597,0,4709956897853,[(1, 1342483904)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,940047133770,0,5267346950372,[(5, -557390052519),(3, -557390052519)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,754250449597,0,5460179895738,[(1, 1342483904)],[9,11,13,15,31,47,63,75,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,753579207645,0,5458166169882,[(9, 2013725856),(3, 2013725856)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,753579207645,0,5458166169882,[(9, 2013725856),(5, 2013725856)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,939375891818,0,6201352906574,[(13, -743186736692),(11, -743186736692),(7, 2684967808)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2684967808,0,1517898286524,[(7, 3749448663848)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,2013725856,0,1514542076764,[(23, 3356209760),(15, 4686810829810)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1689598889704,0,10702690893890,[(7, -1844025470805)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1688927647752,0,11636025608140,[(39, 3356209760),(15, -2593577226739)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,752236723742,0,6015880064080,[(39, 4686810829810),(23, -3747758779670)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,751565481790,0,6011852612368,[(55, 4027451712),(47, 5624172995772),(31, -4497310535604)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,752907965693,0,5455481202073,[(11, 7348057419106)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,938704649866,0,6384464622938,[(75, -928983420865),(15, 7348728661058)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,1342483904,0,760291627166,[(79, 5624172995772),(31, 7349399903010)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1688256405800,0,12568689080438,[(79, -3343128982673),(47, 4027451712)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,750894239838,0,6007153918704,[(111, 6561535161734),(95, -5246862291538),(63, 4698693664)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,937362165962,0,7498897327696,[(111, 5256259678866)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 7498897327696),(127, 6007153918704)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 94, 124610077930842),(21, 22, -93755994239830),(20, 72, -379124751185328),(19, 22, -209393707174882),(18, 22, 45069238408642),(17, 11, -33333851059476),(16, 3, -6863503804728),(15, 28, -243854648985992),(14, 6, -52638349064793),(13, 11, -139329739274835),(12, 3, -36117963809586),(11, 11, -64306212418484),(10, 3, -19337541405627),(9, 8, -82473226280617),(8, 2, -19271784041364),(7, 3, -28907676062046),(6, 1, -9637905746538),(5, 3, -30585887397171),(4, 1, -9637905746538),(3, 2, -19275811493076),(2, 1, -9639248230442),(1, 1, -9639248230442),(0, 1, -9639919472394)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,57,[]⟩,⟨7,26,[]⟩]
def batchB002 : List Choice := [⟨9,38,[]⟩,⟨11,16,[]⟩,⟨13,16,[]⟩,⟨15,8,[]⟩,⟨23,13,[]⟩]
def batchB007 : List Choice := [⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R01452

namespace NOTTKernel.R01452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,111],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01452
