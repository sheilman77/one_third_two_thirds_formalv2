import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030264556056,[],[[50000000000000000,7,4,5],[42314597949590000000,1,7],[772323274548000000000,5,5,7],[37830695070000000,1,0],[37830695070000000,1,1],[37830695070000000,1,2],[37830695070000000,1,3],[37830695070000000,1,4],[37830695070000000,1,5],[37830695070000000,1,6]]⟩
def wire : List Int := (([8,2,-38082654458750,23,0,0,0,4257941281508,0,0,1,1,0,4254158212001,0,1,0,3783069507,2,1,1,4254158212001,0,1,0,3783069507,3,2,1,6265448417042,0,2,2,-4022580410082,1,-4022580410082,5,2,1,4250375142494,0,1,1,7566139014,7,3,1,6261665347535] ++ [0,2,5,-6033870615123,3,11349208521,9,2,1,4250375142494,0,1,1,7566139014,11,3,1,6261665347535,0,2,9,-6033870615123,3,11349208521,13,3,1,4246592072987,0,2,9,11349208521,5,11349208521,15,4,1,6257882278028,0,3,13,-8045160820164,11,15132278028,7,15132278028,23,4]) ++ ([1,15132278028,0,1,7,24986132278028,31,5,1,11349208521,0,2,23,18915347535,15,31232665347535,35,3,1,9717018798439,0,1,3,-10354711144191,39,4,1,9713235728932,0,2,35,15132278028,7,-13806281525588,43,4,1,9713235728932,0,2,35,15132278028,11,-13806281525588,47,5,1,9709452659425] ++ ([0,3,43,18915347535,39,18915347535,15,-17257851906985,55,5,1,3466702659425,0,2,39,31232665347535,23,-17257851906985,63,6,1,3462919589918,0,3,55,22698417042,47,37479198417042,31,-20709422288382,79,5,1,6254099208521,0,1,15,18915347535,95,6,1,7566139014,0,2,79,37479198417042,31,22698417042] ++ [111,6,1,9705669589918,0,2,79,-20709422288382,47,22698417042,127,7,1,3459136520411,0,3,111,43725731486549,95,-24160992669779,63,26481486549,255,8,1,0,0,1,127,27673092163288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,255],23,255,-38082654458750,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4257941281508,0,22517324129512,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩] [⟨1,4254158212001,0,22513541060005,[(0, 3783069507)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,4254158212001,0,24528614334553,[(0, 3783069507)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,6265448417042,0,28551194744635,[(2, -4022580410082),(1, -4022580410082)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4250375142494,0,22505974920991,[(1, 7566139014)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6261665347535,0,28539845536114,[(5, -6033870615123),(3, 11349208521)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4250375142494,0,26733651646443,[(1, 7566139014)],[9,11,13,15,31,43,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6261665347535,0,34782595536114,[(9, -6033870615123),(3, 11349208521)],[11,15,31,43,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4246592072987,0,26722302437922,[(9, 11349208521),(5, 11349208521)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6257882278028,0,34767463258086,[(13, -8045160820164),(11, 15132278028),(7, 15132278028)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,15132278028,0,3553713258086,[(7, 24986132278028)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,11349208521,0,3534797910551,[(23, 18915347535),(15, 31232665347535)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,9717018798439,0,58970069692442,[(3, -10354711144191)],[35,39,43,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,9713235728932,0,58954937414414,[(35, 15132278028),(7, -13806281525588)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,9713235728932,0,65197687414414,[(35, 15132278028),(11, -13806281525588)],[43,47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,9709452659425,0,65178772066879,[(43, 18915347535),(39, 18915347535),(15, -17257851906985)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3466702659425,0,27722272066879,[(39, 31232665347535),(23, -17257851906985)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3462919589918,0,27699573649837,[(55, 22698417042),(47, 37479198417042),(31, -20709422288382)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6254099208521,0,40991297910551,[(15, 18915347535)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7566139014,0,3512099493509,[(79, 37479198417042),(31, 22698417042)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,9705669589918,0,71398823649837,[(79, -20709422288382),(47, 22698417042)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3459136520411,0,27673092163288,[(111, 43725731486549),(95, -24160992669779),(63, 26481486549)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 27673092163288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(22, 82, 233531137463676),(21, 82, -2035662419925940),(20, 26, -1549542124008942),(19, 19, -200554726984905),(18, 8, -348538879369216),(17, 37, -964355541858879),(16, 8, -223523500150856),(15, 18, -1035736437839426),(14, 5, -274586286954700),(13, 5, -274586286954700),(12, 2, -104912325887032),(11, 11, -152099117539487),(10, 3, -53326984212876),(9, 8, -348690202149496),(8, 2, -76119912083416),(7, 3, -128285381046960),(6, 1, -38071305250229),(5, 3, -128285381046960),(4, 1, -38071305250229),(3, 2, -84202903598650),(2, 1, -38078871389243),(1, 1, -38078871389243),(0, 1, -38082654458750)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,49,[]⟩,⟨3,37,[]⟩]
def batchB002 : List Choice := [⟨5,48,[]⟩,⟨7,30,[]⟩,⟨9,9,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R04441

namespace NOTTKernel.R04441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04441
