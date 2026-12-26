import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005322741129,[],[[26625138183860000,7,3,4],[21759849462960000,7,6,7],[249898741693200000,4,7,8],[13312569091930000000,32,8,200,1849,9245,3],[5914156810000000,1,0],[5914156810000000,1,1],[5914156810000000,1,2],[5914156810000000,1,3],[5914156810000000,1,4],[5914156810000000,1,5],[5914156810000000,1,6],[5914156810000000,1,7],[5914156810000000,1,8]]⟩
def wire : List Int := (([9,7,-22064990824666,19,0,0,0,2667836559511,0,0,1,1,0,2667245143830,0,1,0,591415681,2,1,0,2667245143830,0,1,0,591415681,3,2,1,2666653728149,0,2,2,1182831362,1,1182831362,5,2,1,2666653728149,0,1,1,1182831362,7,3,1,3327830122028] ++ [0,2,5,-1983529181637,3,-1983529181637,15,4,1,2957078402,0,1,7,13299492174504,23,4,1,5989752524733,0,1,7,-10647689610820,31,5,1,3387646823462,0,2,23,13010528506355,15,-16923448725300,47,5,1,2365662721,0,1,15,2957078405,63,6,1,3568981691734,0,2,47,-21399696174078]) ++ ([31,-1088009209632,127,7,1,851564271356,0,1,63,19021921942646,159,6,1,2882126653193,0,1,31,3033121021614,191,7,1,3063461521465,0,2,159,-1269344077904,63,3538641191883,255,8,1,346044101087,0,2,191,21739339363024,127,4044161362152,319,7,1,3222937590647,0,1,63,2422308707609,383,8] ++ [1,505520170269,0,2,319,21739339363024,127,2768352808696,447,8,1,2717417420378,0,2,319,4044161362152,191,2768352808696,511,9,1,0,0,3,447,24456756783402,383,4549681532421,255,3114396909783]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,319,383,447,511],19,511,-22064990824666,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2667836559511,0,16101478358818,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,319,383,447,511]⟩] [⟨1,2667245143830,0,16100886943137,[(0, 591415681)],[1,3,5,7,15,23,31,47,63,127,159,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2667245143830,0,16100886943137,[(0, 591415681)],[2,3,7,15,23,31,47,63,127,159,191,255,319,383,447,511]⟩] [⟨3,2666653728149,0,16099704111775,[(2, 1182831362),(1, 1182831362)],[3,7,15,23,31,47,63,127,159,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2666653728149,0,16099704111775,[(1, 1182831362)],[5,7,15,23,31,47,63,127,159,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3327830122028,0,18083233293412,[(5, -1983529181637),(3, -1983529181637)],[7,15,23,31,47,63,127,159,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2957078402,0,4783741118908,[(7, 13299492174504)],[15,31,47,63,127,159,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5989752524733,0,38102999511304,[(7, -10647689610820)],[23,31,63,127,159,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3387646823462,0,25092471004949,[(23, 13010528506355),(15, -16923448725300)],[31,63,127,159,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2365662721,0,4780784040503,[(15, 2957078405)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3568981691734,0,26180480214581,[(47, -21399696174078),(31, -1088009209632)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,851564271356,0,7158558271935,[(63, 19021921942646)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2882126653193,0,23584392194903,[(31, 3033121021614)],[159,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,3063461521465,0,24853736272807,[(159, -1269344077904),(63, 3538641191883)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,346044101087,0,3114396909783,[(191, 21739339363024),(127, 4044161362152)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,3222937590647,0,26289020895445,[(63, 2422308707609)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,505520170269,0,4549681532421,[(319, 21739339363024),(127, 2768352808696)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,2717417420378,0,24456756783402,[(319, 4044161362152),(191, 2768352808696)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 24456756783402),(383, 4549681532421),(255, 3114396909783)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(18, 66, 73167669377820),(17, 24, -507957594014691),(16, 18, -88480416243069),(15, 9, -229223082451941),(14, 24, -73996276584438),(13, 15, -356657255952558),(12, 6, -129865101391659),(11, 9, -79826563336608),(10, 9, -251023860820422),(9, 3, -32232889519053),(8, 6, -148063827521343),(7, 3, -104083306110240),(6, 3, -32241760754268),(5, 3, -72140237277780),(4, 1, -22063216577623),(3, 2, -44126433155246),(2, 1, -22064399408985),(1, 1, -22064399408985),(0, 1, -22064990824666)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,7,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10464

namespace NOTTKernel.R10464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10464

namespace NOTTKernel.R10464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10464

namespace NOTTKernel.R10464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10464

namespace NOTTKernel.R10464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10464

namespace NOTTKernel.R10464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10464

namespace NOTTKernel.R10464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10464
