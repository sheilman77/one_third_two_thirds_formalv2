import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,2,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012988836544,[],[[726560098235200000,0,0,1],[92601468896000000,0,4,5],[5222140626590000,7,0,1],[3475626664190000,7,3,4],[5243788687500000000,1,5],[4163935369490000,7,4,5],[21648060910000000,1,0],[21648060910000000,1,1],[21648060910000000,1,2],[21648060910000000,1,3],[21648060910000000,1,4]]⟩
def wire : List Int := (([6,1,-6211675782187,19,0,0,0,664999204476,0,0,1,1,1,10824030453,0,1,0,654175174023,2,1,1,1374929775392,0,1,0,6555670411436,3,2,1,720754601369,0,2,2,1308350348046,1,-1419861141832,5,2,1,8659224362,0,1,1,4329612182,7,3,1,718589795278] ++ [0,2,5,-2129791712748,3,6494418273,15,4,1,282475622030,0,1,7,1744456692992,18,2,1,1200439485163,0,1,2,348980580458,19,3,1,546264311140,0,2,18,1962525522069,3,523470870687,23,4,1,544099505049,0,2,19,8659224364,7,697961160916,31,5,1,107985331801,0,2]) ++ ([23,2180570866240,15,872451451145,34,2,1,1266944443591,0,1,2,1141985352562,35,3,1,612769269568,0,2,34,1962525522069,3,1249970684363,39,4,1,610604463477,0,2,35,8659224364,7,1357956016164,47,5,1,174490290229,0,2,39,2180570866240,15,1465941347965,50,3,1,1092454153362,0,2] ++ [34,523470870687,18,323955995403,51,4,1,438278979339,0,3,50,2616700696092,35,697961160916,19,431941327204,55,5,1,436114173248,0,3,51,10824030455,39,872451451145,23,539926659005,63,6,1,0,0,3,55,2616685039488,47,1046941741374,31,647911990806]))
def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,34,35,39,47,50,51,55,63],19,63,-6211675782187,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,664999204476,0,1793533208400,[],[0,1,2,3,5,7,15,18,19,23,31,34,35,39,47,50,51,55,63]⟩] (HAppend.hAppend [⟨1,10824030453,0,1139358034377,[(0, 654175174023)],[1,3,5,7,15,19,23,31,35,39,47,51,55,63]⟩] [⟨2,1374929775392,0,4579664901262,[(0, 6555670411436)],[2,3,7,15,18,19,23,31,34,35,39,47,50,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,720754601369,0,3271314553216,[(2, 1308350348046),(1, -1419861141832)],[3,7,15,19,23,31,35,39,47,51,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,8659224362,0,1135028422195,[(1, 4329612182)],[5,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,718589795278,0,3264820134943,[(5, -2129791712748),(3, 6494418273)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,282475622030,0,1520363441951,[(7, 1744456692992)],[15,31,47,63]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1200439485163,0,4799667603479,[(2, 348980580458)],[18,19,23,31,50,51,55,63]⟩] [⟨8,546264311140,0,2837142081410,[(18, 1962525522069),(3, 523470870687)],[19,23,31,51,55,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,544099505049,0,2828482857046,[(19, 8659224364),(7, 697961160916)],[23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,107985331801,0,647911990806,[(23, 2180570866240),(15, 872451451145)],[31,63]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨11,1266944443591,0,5198697354047,[(2, 1141985352562)],[34,35,39,47,50,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨12,612769269568,0,3236171831978,[(34, 1962525522069),(3, 1249970684363)],[35,39,47,51,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,610604463477,0,3227512607614,[(35, 8659224364),(7, 1357956016164)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,174490290229,0,1046941741374,[(39, 2180570866240),(15, 1465941347965)],[47,63]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨15,1092454153362,0,5244209766035,[(34, 523470870687),(18, 323955995403)],[50,51,55,63]⟩] [⟨16,438278979339,0,2627509069943,[(50, 2616700696092),(35, 697961160916),(19, 431941327204)],[51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,436114173248,0,2616685039488,[(51, 10824030455),(39, 872451451145),(23, 539926659005)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(55, 2616685039488),(47, 1046941741374),(31, 647911990806)],[63]⟩])))))).toArray,[1,2,3,5,7,15,18,19,23,31,34,35,39,47,50,51,55]⟩
def initial : Sparse.Cells := [(18, 38, 62918542434834),(17, 20, -1558210992946),(16, 8, 10650346714506),(15, 2, 3026382057608),(14, 9, 1447913852030),(13, 6, -8271714823396),(12, 3, 623430099905),(11, 1, 1485979981811),(10, 9, -4558544803630),(9, 6, -12497703788596),(8, 3, -1622574299551),(7, 1, 692975209707),(6, 3, -7761620565909),(5, 3, -12994990644885),(4, 1, -5553170995982),(3, 2, -5325016772701),(2, 1, 343994629249),(1, 1, -5557500608164),(0, 1, -6211675782187)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,20,22,26,32,40,42,45,50,54,55,59,65,66,74,76,79,84,88,89,92]
def hB000P00000_2 : List Nat := [97,98,100,102]
def batchB000 : List Choice := [⟨1,106,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,33,[1,2,8,10,13,16,18,21,26,30]⟩,⟨7,2,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 46383811664355854381189284575177992846366155856503421357181549879992989061315359707713673418273815556963303695772348648170558653072946936743631177044470684651531932646812352849966699070313053753956320434273003789475010032419361716178589504287167803703405871166155644732889768080746671083279808869305652710781205626776920896573123164608199534607423925953653916861066215542967586842827872660548610917233016884496420980167505179884211157643248276532765196574738)] 8 4686285336272555632236545)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 46383811664355854381189284575177992846366155856503421357181549879992989061315359707713673418273815556963303695772348648170558653072946936743631177044470684651531932646812352849966699070313053753956320434273003789475010032419361716178589504287167803703405871166155644732889768080746671083279808869305652710781205626776920896573123164608199534607423925953653916861066215542967586842827872660548610917233016884496420980167505179884211157643248276532765196574738)] 4 266384480271)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 106 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07549

namespace NOTTKernel.R07549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,2,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07549
