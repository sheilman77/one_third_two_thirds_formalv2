import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040673287272,[],[[50000000000000000,7,4,5],[42004129349750000000,1,7],[804671225934000000000,5,5,7],[50841609090000000,1,0],[50841609090000000,1,1],[50841609090000000,1,2],[50841609090000000,1,3],[50841609090000000,1,4],[50841609090000000,1,5],[50841609090000000,1,6]]⟩
def wire : List Int := (([8,2,-37840872798713,25,0,0,0,4236002061338,0,0,1,1,0,4230917900429,0,1,0,5084160909,2,1,1,4230917900429,0,1,0,5084160909,3,2,1,6273254965454,0,2,2,-4084674130050,1,-4084674130050,5,2,1,4225833739520,0,1,1,10168321818,7,3,1,6268170804545] ++ ([0,2,5,-6127011195075,3,15252482727,9,2,1,4225833739520,0,1,1,10168321818,11,3,1,6268170804545,0,2,9,-6127011195075,3,15252482727,13,3,1,4220749578611,0,2,9,15252482727,5,15252482727,15,4,1,6263086643636,0,3,13,-8169348260100,11,20336643636,7,20336643636,23,4] ++ [1,20336643636,0,1,7,24991336643636,31,5,1,15252482727,0,2,23,25420804545,15,31239170804545,35,3,1,9658828352677,0,1,3,-10156720161669,39,4,1,9653744191768,0,2,35,20336643636,7,-13542293548892,43,4,1,9653744191768,0,2,35,20336643636,11,-13542293548892,47,5,1,9648660030859])) ++ ([0,3,43,25420804545,39,25420804545,15,-16927866936115,55,5,1,3405910030859,0,2,39,31239170804545,23,-16927866936115,63,6,1,3400825869950,0,3,55,30504965454,47,37487004965454,31,-20313440323338,75,4,1,6263086643636,0,1,11,20336643636,79,5,1,6258002482727,0,2,75,25420804545,15,25420804545] ++ ([95,6,1,10168321818,0,2,79,37487004965454,31,30504965454,107,5,1,9648660030859,0,2,75,-16927866936115,43,25420804545,111,6,1,9643575869950,0,3,107,30504965454,79,-20313440323338,47,30504965454,127,7,1,3395741709041,0,3,111,43734839126363,95,-23699013710561,63,35589126363,255,8,1,0] ++ [0,1,127,27165933672328])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255],25,255,-37840872798713,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4236002061338,0,22402423663054,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩] [⟨1,4230917900429,0,22397339502145,[(0, 5084160909)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩]) (HAppend.hAppend [⟨2,4230917900429,0,24444760728079,[(0, 5084160909)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩] (HAppend.hAppend [⟨3,6273254965454,0,28529434858129,[(2, -4084674130050),(1, -4084674130050)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4225833739520,0,22387171180327,[(1, 10168321818)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6268170804545,0,28514182375402,[(5, -6127011195075),(3, 15252482727)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4225833739520,0,26582499954393,[(1, 10168321818)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6268170804545,0,34756932375402,[(9, -6127011195075),(3, 15252482727)],[11,15,31,43,47,63,75,79,95,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4220749578611,0,26567247471666,[(9, 15252482727),(5, 15252482727)],[13,15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6263086643636,0,34736595731766,[(13, -8169348260100),(11, 20336643636),(7, 20336643636)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,20336643636,0,3522845731766,[(7, 24991336643636)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,15252482727,0,3497424927221,[(23, 25420804545),(15, 31239170804545)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,9658828352677,0,58491535212326,[(3, -10156720161669)],[35,39,43,47,55,63,107,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,9653744191768,0,58471198568690,[(35, 20336643636),(7, -13542293548892)],[39,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,9653744191768,0,64713948568690,[(35, 20336643636),(11, -13542293548892)],[43,47,63,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,9648660030859,0,64688527764145,[(43, 25420804545),(39, 25420804545),(15, -16927866936115)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3405910030859,0,27232027764145,[(39, 31239170804545),(23, -16927866936115)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,3400825869950,0,27201522798691,[(55, 30504965454),(47, 37487004965454),(31, -20313440323338)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,6263086643636,0,40979345731766,[(11, 20336643636)],[75,79,95,107,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6258002482727,0,40953924927221,[(75, 25420804545),(15, 25420804545)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,10168321818,0,3466919961767,[(79, 37487004965454),(31, 30504965454)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,9648660030859,0,70931277764145,[(75, -16927866936115),(43, 25420804545)],[107,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,9643575869950,0,70900772798691,[(107, 30504965454),(79, -20313440323338),(47, 30504965454)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3395741709041,0,27165933672328,[(111, 43734839126363),(95, -23699013710561),(63, 35589126363)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 27165933672328)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127]⟩
def initial : Sparse.Cells := [(24, 96, 371938069907744),(23, 96, -2235991562635744),(22, 37, -2175842303009182),(21, 8, -450862164235792),(20, 22, -212256250335900),(19, 11, -474785929787944),(18, 3, -127702042150407),(17, 37, -946020553009182),(16, 8, -219880414235792),(15, 18, -1027539494530532),(14, 5, -272503625299765),(13, 5, -272503625299765),(12, 2, -104154365859046),(11, 11, -150162929787944),(10, 3, -52789042150407),(9, 8, -347363516487532),(8, 2, -75620735666518),(7, 3, -127763052081315),(6, 1, -37825620315986),(5, 3, -127763052081315),(4, 1, -37825620315986),(3, 2, -83840925535708),(2, 1, -37835788637804),(1, 1, -37835788637804),(0, 1, -37840872798713)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,50,[]⟩,⟨3,38,[]⟩]
def batchB002 : List Choice := [⟨5,48,[]⟩,⟨7,30,[]⟩,⟨9,10,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R04302

namespace NOTTKernel.R04302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04302
