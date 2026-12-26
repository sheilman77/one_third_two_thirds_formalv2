import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018827730225,[],[[22803659952440000,7,5,6],[263878452235900000,3,6,7,6],[25207737306340000,7,7,8],[256007575176300000,6,8],[20919700250000000,1,0],[20919700250000000,1,1],[20919700250000000,1,2],[20919700250000000,1,3],[20919700250000000,1,4],[20919700250000000,1,5],[20919700250000000,1,6],[20919700250000000,1,7],[20919700250000000,1,8]]⟩
def wire : List Int := (([9,7,-23256656776467,24,0,0,0,2578903481984,0,0,1,1,0,2576811511959,0,1,0,2091970025,2,1,0,2576811511959,0,1,0,2091970025,3,2,1,3439344897598,0,2,2,-1725066771278,1,-1725066771278,5,2,1,2574719541934,0,1,1,4183940050,7,3,1,3437252927573] ++ [0,2,5,-2587600156917,3,6275910075,15,4,1,4247352886246,0,1,7,-3240399834692,31,5,1,4245260916221,0,1,15,10459850125,63,6,1,1396017982835,0,1,31,17095457600316,79,5,1,3641435428527,0,1,15,3029587288595,95,6,1,3639343458502,0,2,79,12551820150,31,3635504746314]) ++ ([127,7,1,790100525116,0,2,95,19944700533702,63,4241422204033,191,7,1,885398493786,0,1,63,3574336423343,255,8,1,279481036067,0,2,191,4847339661752,127,4084955912392,259,3,1,3159863861531,0,1,3,838443108201,263,4,1,3157771891506,0,2,259,8367880100,7,1117924144268,271,5] ++ ([1,3967871850179,0,2,263,-4050499793365,15,1397405180335,287,6,1,3965779880154,0,2,271,12551820150,31,1676886216402,319,7,1,1116536946768,0,2,287,19944700533702,63,1956367252469,335,6,1,3361954392460,0,2,271,3635504746314,79,1676886216402,351,7,1,3359862422435,0,3,335,14643790175,287,4241422204033] ++ [95,1956367252469,383,8,1,510619489049,0,3,351,22793943467088,319,4847339661752,127,2235848288536,447,8,1,605917457719,0,2,319,4084955912392,191,2235848288536,511,9,1,0,0,3,447,5453257119471,383,4595575401441,255,2515329324603])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,259,263,271,287,319,335,351,383,447,511],24,511,-23256656776467,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2578903481984,0,22125900809935,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,259,263,271,287,319,335,351,383,447,511]⟩] [⟨1,2576811511959,0,22123808839910,[(0, 2091970025)],[1,3,5,7,15,31,63,79,95,127,191,255,259,263,271,287,319,335,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,2576811511959,0,22988434195574,[(0, 2091970025)],[2,3,7,15,31,63,79,95,127,191,255,259,263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend [⟨3,3439344897598,0,24713500966852,[(2, -1725066771278),(1, -1725066771278)],[3,7,15,31,63,79,95,127,191,255,259,263,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2574719541934,0,22119624899860,[(1, 4183940050)],[5,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3437252927573,0,24707225056777,[(5, -2587600156917),(3, 6275910075)],[7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4247352886246,0,27947624891469,[(7, -3240399834692)],[15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4245260916221,0,27937165041344,[(15, 10459850125)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,1396017982835,0,10841707441028,[(31, 17095457600316)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3641435428527,0,26557537590847,[(15, 3029587288595)],[79,95,127,255,335,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3639343458502,0,26544985770697,[(79, 12551820150),(31, 3635504746314)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,790100525116,0,6600285236995,[(95, 19944700533702),(63, 4241422204033)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,885398493786,0,7362668986355,[(63, 3574336423343)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,279481036067,0,2515329324603,[(191, 4847339661752),(127, 4084955912392)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3159863861531,0,25358035503780,[(3, 838443108201)],[259,263,271,287,319,335,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3157771891506,0,25349667623680,[(259, 8367880100),(7, 1117924144268)],[263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3967871850179,0,29400167417045,[(263, -4050499793365),(15, 1397405180335)],[271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3965779880154,0,29387615596895,[(271, 12551820150),(31, 1676886216402)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1116536946768,0,9442915063193,[(287, 19944700533702),(63, 1956367252469)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3361954392460,0,27404162658704,[(271, 3635504746314),(79, 1676886216402)],[335,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3359862422435,0,27389518868529,[(335, 14643790175),(287, 4241422204033),(95, 1956367252469)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,510619489049,0,4595575401441,[(351, 22793943467088),(319, 4847339661752),(127, 2235848288536)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,605917457719,0,5453257119471,[(319, 4084955912392),(191, 2235848288536)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 5453257119471),(383, 4595575401441),(255, 2515329324603)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,259,263,271,287,319,335,351,383,447]⟩
def initial : Sparse.Cells := [(23, 80, 163635576898598),(22, 17, -71101709980472),(21, 51, -97624731169286),(20, 28, -659563888424018),(19, 11, -264565169770300),(18, 14, -111533507378245),(17, 11, -302606175495022),(16, 8, -222262736393128),(15, 5, -120696561104633),(14, 2, -48282376939038),(13, 12, -24901650351378),(12, 3, -23465130241323),(11, 9, -52743142306839),(10, 6, -150947472609798),(9, 3, -76417129996890),(8, 3, -34188139511352),(7, 3, -85474512312300),(6, 3, -85505891862675),(5, 3, -75784692358599),(4, 1, -23250380866392),(3, 2, -49959263155440),(2, 1, -23254564806442),(1, 1, -23254564806442),(0, 1, -23256656776467)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10697

namespace NOTTKernel.R10697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10697

namespace NOTTKernel.R10697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10697

namespace NOTTKernel.R10697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10697

namespace NOTTKernel.R10697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10697

namespace NOTTKernel.R10697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10697

namespace NOTTKernel.R10697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10697
