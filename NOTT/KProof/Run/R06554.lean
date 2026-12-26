import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,63,319],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040528162660,[],[[38294138185510000,7,7,8],[1752518565610000000000,5,8,9],[1170586181449000,12,6,8],[3247481434390000000,27,10450],[40528162660000000,1,0],[40528162660000000,1,1],[40528162660000000,1,2],[40528162660000000,1,3],[40528162660000000,1,4],[40528162660000000,1,5],[40528162660000000,1,6],[40528162660000000,1,7],[40528162660000000,1,8],[40528162660000000,1,9]]⟩
def wire : List Int := (([10,6,-31341053078409,26,0,0,0,3288009597049,-19484888606340,0,1,1,0,3283956780783,-19484888606340,1,0,4052816266,2,1,1,3283956780783,0,1,0,4052816266,3,2,1,3279903964517,0,2,2,8105632532,1,8105632532,5,2,1,3279903964517,-19484888606340,1,1,8105632532,7,3,1,3275851148251] ++ ([0,2,5,12158448798,3,12158448798,9,2,1,3279903964517,-19484888606340,1,1,8105632532,11,3,1,3275851148251,0,2,9,12158448798,3,12158448798,13,3,1,3275851148251,-19484888606340,2,9,12158448798,5,12158448798,15,4,1,3271798331985,0,3,13,16211265064,11,16211265064,7,16211265064,23,4] ++ [1,3271798331985,0,1,7,16211265064,31,5,1,3267745515719,0,2,23,20264081330,15,20264081330,63,6,1,5968012069664,0,1,31,-16201599323670,87,5,1,2097159334270,0,1,23,5873194988575,95,6,1,2093106518004,0,2,87,24316897596,31,7047833986290,127,7,1,4793373071949,0,2])) ++ ([95,-18901865877615,63,8222472984005,191,7,1,1182744630247,0,1,63,33496872075919,255,8,1,8105632532,0,2,191,9397111981720,127,38282139515336,319,7,1,7458922122178,0,1,63,-10436370367598,383,8,1,6284283124463,0,2,319,9397111981720,127,-11927280420112,447,8,1,2673654682761,0,2,319,38282139515336] ++ ([191,-11927280420112,511,9,1,1499015685046,0,3,447,10571750979435,383,43067406954753,255,-13418190472626,831,8,1,5959906437132,0,1,319,11992125480368,895,9,1,4785267439417,0,2,831,10571750979435,383,13491141165414,959,9,1,1174638997715,0,2,831,43067406954753,447,13491141165414,1023,10,1,0,0,3] ++ [959,11746389977150,895,47852674394170,511,14990156850460])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023],26,1023,-31341053078409,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3288009597049,-19484888606340,26890280064386,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend [⟨1,3283956780783,-19484888606340,26886227248120,[(0, 4052816266)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] [⟨2,3283956780783,0,26886227248120,[(0, 4052816266)],[2,3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023]⟩])) (HAppend.hAppend [⟨3,3279903964517,0,26878121615588,[(2, 8105632532),(1, 8105632532)],[3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3279903964517,-19484888606340,26878121615588,[(1, 8105632532)],[5,7,13,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3275851148251,0,26865963166790,[(5, 12158448798),(3, 12158448798)],[7,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3279903964517,-19484888606340,28048707797037,[(1, 8105632532)],[9,11,13,15,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3275851148251,0,28036549348239,[(9, 12158448798),(3, 12158448798)],[11,15,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3275851148251,-19484888606340,28036549348239,[(9, 12158448798),(5, 12158448798)],[13,15,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3271798331985,0,28020338083175,[(13, 16211265064),(11, 16211265064),(7, 16211265064)],[15,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3271798331985,0,26849751901726,[(7, 16211265064)],[23,31,63,87,95,127,191,255,319,383,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3267745515719,0,28000074001845,[(23, 20264081330),(15, 20264081330)],[31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,5968012069664,0,44465950435473,[(31, -16201599323670)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,2097159334270,0,20976556913151,[(23, 5873194988575)],[87,95,127,255,383,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2093106518004,0,20952240015555,[(87, 24316897596),(31, 7047833986290)],[95,127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,4793373071949,0,39854105893170,[(95, -18901865877615),(63, 8222472984005)],[127,255,383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1182744630247,0,10969078359554,[(63, 33496872075919)],[191,255,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,8105632532,0,1571966377834,[(191, 9397111981720),(127, 38282139515336)],[255,511,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨18,7458922122178,0,63519670657900,[(63, -10436370367598)],[319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,6284283124463,0,58057563805213,[(319, 9397111981720),(127, -11927280420112)],[383,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,2673654682761,0,25237531142564,[(319, 38282139515336),(191, -11927280420112)],[447,511,959,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1499015685046,0,14990156850460,[(447, 10571750979435),(383, 43067406954753),(255, -13418190472626)],[511,1023]⟩] (HAppend.hAppend (List.replicate 319 (default : Site)) [⟨22,5959906437132,0,54813796931903,[(319, 11992125480368)],[831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨23,4785267439417,0,47852674394170,[(831, 10571750979435),(383, 13491141165414)],[895,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,1174638997715,0,11746389977150,[(831, 43067406954753),(447, 13491141165414)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(959, 11746389977150),(895, 47852674394170),(511, 14990156850460)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,831,895,959]⟩
def initial : Sparse.Cells := [(25, 174, 830833204160973),(24, 33, -235672527996081),(23, 47, -1774376242875944),(22, 11, -505187155498509),(21, 94, -1204899334682182),(20, 22, -501031954638963),(19, 36, -1871159430106124),(18, 11, -637100535782557),(17, 36, -132658264841237),(16, 11, -153834868903870),(15, 25, -1039245115619687),(14, 14, -342765734418153),(13, 3, -76281989781522),(12, 11, -522300461738979),(11, 11, -344082869178609),(10, 3, -93901574747247),(9, 8, -250404199325992),(8, 2, -101603249574306),(7, 3, -93950208542439),(6, 1, -50813783235951),(5, 3, -93950208542439),(4, 1, -50813783235951),(3, 2, -62657789259222),(2, 1, -31337000262143),(1, 1, -50821888868483),(0, 1, -50825941684749)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,22,[]⟩,⟨7,6,[]⟩,⟨9,18,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,3,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨63,0,[]⟩]
def batchB011 : List Choice := [⟨87,4,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨191,4,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R06554

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06554

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06554

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06554

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06554

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06554

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R06554

namespace NOTTKernel.R06554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,63,319],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06554
