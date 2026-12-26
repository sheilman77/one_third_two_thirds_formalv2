import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,79],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007246606311,[],[[464649998829900000,0,5,6],[17878755430320000,7,4,5],[166655065532400000,4,5,6],[18999796391330000000,1,7],[9058257890000000,1,0],[9058257890000000,1,1],[9058257890000000,1,2],[9058257890000000,1,3],[9058257890000000,1,4],[9058257890000000,1,5],[9058257890000000,1,6]]⟩
def wire : List Int := (([8,5,-18124580774975,25,0,0,0,1906320419653,0,0,1,1,0,1905414593864,0,1,0,905825789,2,1,0,1905414593864,0,1,0,905825789,3,2,0,1904508768075,0,2,2,1811651578,1,1811651578,5,2,1,1904508768075,0,1,1,1811651578,7,3,1,2469304296215] ++ ([0,2,5,-1694386584420,3,-1694386584420,9,2,1,1904508768075,0,1,1,1811651578,11,3,1,2024927829994,0,2,9,-361257185757,3,-361257185757,13,3,1,1903602942286,0,2,9,2717477367,5,2717477367,15,4,1,2589723358134,0,3,13,-2744481663392,11,-2259182112560,7,-481676247676,23,4] ++ [1,236146461174,0,1,7,8932631340164,31,5,1,356565523093,0,2,23,-602095309595,15,11165789175205,39,4,1,2468398470427,0,1,7,3623303152,47,5,1,2588817532346,0,2,39,-602095309595,15,4529128940,55,5,1,235240635386,0,2,39,11165789175205,23,4529128940,63,6,1,355659697305])) ++ ([0,3,55,-722514371514,47,13398947010246,31,5434954728,75,4,1,3569247771822,0,1,11,-1530779779013,79,5,1,4134043299962,0,2,75,-2823977640700,15,-3075099720841,95,6,1,1900885464921,0,2,79,13398947010246,31,-4619419662669,111,6,1,4133137474174,0,2,79,5434954728,47,-9265919650968,127,7] ++ ([1,1899979639133,0,3,111,15632104845287,95,6340780516,63,-10810239592796,207,6,1,2234063660829,0,1,79,11399877834798,223,7,1,905825788,0,2,207,15632104845287,95,13299857473931,239,7,1,2233157835041,0,2,207,6340780516,111,13299857473931,255,8,1,0,0,3,239,17865262680328,223,7246606304] ++ [127,15199837113064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255],25,255,-18124580774975,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1906320419653,0,10912574510805,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨1,1905414593864,0,10911668685016,[(0, 905825789)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1905414593864,0,10911668685016,[(0, 905825789)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1904508768075,0,10909857033438,[(2, 1811651578),(1, 1811651578)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1904508768075,0,10909857033438,[(1, 1811651578)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2469304296215,0,12604243617858,[(5, -1694386584420),(3, -1694386584420)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1904508768075,0,12819057464176,[(1, 1811651578)],[9,11,13,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2024927829994,0,13301639537641,[(9, -361257185757),(3, -361257185757)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1903602942286,0,12816339986809,[(9, 2717477367),(5, 2717477367)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2589723358134,0,15560821650201,[(13, -2744481663392),(11, -2259182112560),(7, -481676247676)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,236146461174,0,3671612277694,[(7, 8932631340164)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,356565523093,0,4395032474996,[(23, -602095309595),(15, 11165789175205)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2468398470427,0,14832872323959,[(7, 3623303152)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2588817532346,0,17788544530514,[(39, -602095309595),(15, 4529128940)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,235240635386,0,3667083148754,[(39, 11165789175205),(23, 4529128940)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,355659697305,0,4389597520268,[(55, -722514371514),(47, 13398947010246),(31, 5434954728)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,3569247771822,0,23882073449781,[(11, -1530779779013)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,4134043299962,0,26706051090481,[(75, -2823977640700),(15, -3075099720841)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1900885464921,0,13307104080235,[(79, 13398947010246),(31, -4619419662669)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,4133137474174,0,30831941958351,[(79, 5434954728),(47, -9265919650968)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1899979639133,0,15199837113064,[(111, 15632104845287),(95, 6340780516),(63, -10810239592796)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,2234063660829,0,15639351451591,[(79, 11399877834798)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,905825788,0,7246606304,[(207, 15632104845287),(95, 13299857473931)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,2233157835041,0,17865262680328,[(207, 6340780516),(111, 13299857473931)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 17865262680328),(223, 7246606304),(127, 15199837113064)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 138, 251630225190956),(23, 33, -425780681481980),(22, 33, 60619960193644),(21, 11, -132563716437337),(20, 72, -1067390132120172),(19, 22, -585883578056801),(18, 22, -271366341093658),(17, 11, -257962372620115),(16, 3, -60041700787134),(15, 28, -251499308139091),(14, 6, -58577780449785),(13, 11, -226055873778046),(12, 3, -59437879736628),(11, 11, -109978769296890),(10, 3, -32650855625592),(9, 8, -164847941144153),(8, 2, -36238291640482),(7, 3, -55449361450095),(6, 1, -18121863297608),(5, 3, -59448749646084),(4, 1, -18121863297608),(3, 2, -36243726595216),(2, 1, -18123674949186),(1, 1, -18123674949186),(0, 1, -18124580774975)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,50,[]⟩,⟨7,36,[]⟩]
def batchB002 : List Choice := [⟨9,14,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R01450

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01450

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01450

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01450

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01450

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01450

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R01450

namespace NOTTKernel.R01450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,79],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01450
