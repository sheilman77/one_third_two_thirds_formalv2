import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014864534128,[],[[100022419430600000,4,3,4],[44998879028470000,7,4,5],[863689393341000000000,5,5,7],[181809925475300000000,25,7,20,173],[18580667660000000,1,0],[18580667660000000,1,1],[18580667660000000,1,2],[18580667660000000,1,3],[18580667660000000,1,4],[18580667660000000,1,5],[18580667660000000,1,6],[18580667660000000,1,7]]⟩
def wire : List Int := (([8,1,-29652098443233,23,0,0,0,3651063043632,0,0,1,1,1,3649204976866,0,1,0,1858066766,2,1,1,3649204976866,0,1,0,1858066766,3,2,1,3720163231446,0,2,2,-141916509160,1,-141916509160,5,2,1,5702299763040,0,1,1,-4106189572348,7,3,1,5773258017620] ++ [0,2,5,-212874763740,3,-6159284358522,11,3,1,2645264649029,0,1,3,3224695747251,15,4,1,4698359435203,0,2,11,-8212379144696,7,4299594329668,21,3,1,1009514528135,0,1,5,14078355704715,23,4,1,1080472782715,0,2,21,-283833018320,7,18771140939620,31,5,1,5574200298,0,2]) ++ ([23,5374492912085,15,23463926174525,37,3,1,8472950812439,0,1,5,-8311953148197,39,4,1,8543909067019,0,2,37,-283833018320,7,-11082604197596,47,5,1,7469010484602,0,2,39,5374492912085,15,-13853255246995,53,4,1,3780165577534,0,2,37,18771140939620,21,-11082604197596,55,5,1,3851123832114,0,3] ++ ([53,-354791272900,39,23463926174525,23,-13853255246995,63,6,1,2776225249697,0,3,55,6449391494502,47,28156711409430,31,-16623906296394,75,4,1,2643406582263,0,1,11,7432267064,79,5,1,4696501368437,0,2,75,-10265473930870,15,9290333830,95,6,1,3716133532,0,2,79,28156711409430,31,11148400596,111,6] ++ [1,7467152417836,0,2,79,-16623906296394,47,11148400596,127,7,1,2774367182931,0,3,111,32849496644335,95,-19394557345793,63,13006467362,255,8,1,0,0,1,127,22194937463448])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,255],23,255,-29652098443233,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3651063043632,0,17876212611149,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,255]⟩] [⟨1,3649204976866,0,17874354544383,[(0, 1858066766)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,3649204976866,0,20655961502274,[(0, 1858066766)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,3720163231446,0,20797878011434,[(2, -141916509160),(1, -141916509160)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5702299763040,0,21980544116731,[(1, -4106189572348)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5773258017620,0,26957162369956,[(5, -212874763740),(3, -6159284358522)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2645264649029,0,18063075548080,[(3, 3224695747251)],[11,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4698359435203,0,26275454692776,[(11, -8212379144696),(7, 4299594329668)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1009514528135,0,7902188412016,[(5, 14078355704715)],[21,23,31,53,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1080472782715,0,8186021430336,[(21, -283833018320),(7, 18771140939620)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5574200298,0,2811528518251,[(23, 5374492912085),(15, 23463926174525)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,8472950812439,0,47073685092032,[(5, -8311953148197)],[37,39,47,53,55,63,111,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8543909067019,0,52121261599837,[(37, -283833018320),(7, -11082604197596)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,7469010484602,0,50364655340240,[(39, 5374492912085),(15, -13853255246995)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3780165577534,0,28302544152412,[(37, 18771140939620),(21, -11082604197596)],[53,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3851123832114,0,28657335425312,[(53, -354791272900),(39, 23463926174525),(23, -13853255246995)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2776225249697,0,22207943930810,[(55, 6449391494502),(47, 28156711409430),(31, -16623906296394)],[63,127,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2643406582263,0,20691617596215,[(11, 7432267064)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,4696501368437,0,30957091527085,[(75, -10265473930870),(15, 9290333830)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3716133532,0,2800380117655,[(79, 28156711409430),(31, 11148400596)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7467152417836,0,55044434107783,[(79, -16623906296394),(47, 11148400596)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,2774367182931,0,22194937463448,[(111, 32849496644335),(95, -19394557345793),(63, 13006467362)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 22194937463448)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(22, 60, 86946422869360),(21, 60, -1244749824937520),(20, 16, -744178252456202),(19, 16, -132176477143274),(18, 7, -236137638713207),(17, 2, -53120057742624),(16, 28, -584038305200852),(15, 10, -267317706988154),(14, 2, -54057920599088),(13, 9, -391773605273601),(12, 4, -181472215908973),(11, 1, -42068383097012),(10, 9, -93236153901441),(9, 4, -69520671644413),(8, 1, -19678074244100),(7, 5, -162533084777993),(6, 2, -53134922276752),(5, 3, -105872187200853),(4, 1, -33756429948815),(3, 2, -59584313771254),(2, 1, -29650240376467),(1, 1, -29650240376467),(0, 1, -29652098443233)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,40,[]⟩,⟨2,20,[]⟩,⟨3,19,[]⟩]
def batchB003 : List Choice := [⟨5,33,[]⟩,⟨7,16,[]⟩,⟨11,8,[]⟩,⟨15,6,[]⟩]
def batchB007 : List Choice := [⟨21,41,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB007))
end NOTTKernel.R06859

namespace NOTTKernel.R06859
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06859
