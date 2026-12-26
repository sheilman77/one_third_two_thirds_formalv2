import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002381975922,[],[[195782602703100000,0,1,2],[293713120427800000,0,3,4],[453694601161900000,0,4,5],[14202418926800000,2,1,2],[2844453745230000000,1,5],[3969959870000000,1,0],[3969959870000000,1,1],[3969959870000000,1,2],[3969959870000000,1,3],[3969959870000000,1,4]]⟩
def wire : List Int := (([6,7,-5060805836380,16,0,0,0,286430354458,0,0,1,1,0,286033358471,0,1,0,396995987,2,1,0,1984979935,0,1,0,284445374523,3,2,1,1587983948,0,2,2,793991974,1,568890749046,5,2,1,569684741020,0,1,1,1390523261933,7,3,1,285239366497] ++ [0,2,5,853336123569,3,-850954147647,15,4,1,284842370510,0,1,7,1587983948,21,3,1,569287745033,0,1,5,2938322192239,23,4,1,284842370510,0,2,21,1137781498092,7,2938719188226,31,5,1,284445374523,0,2,23,1984979935,15,1984979935,37,3,1,285239366497,0,1]) ++ ([5,5390282135188,39,4,1,793991974,0,2,37,1137781498092,7,5674727509711,47,5,1,396995987,0,2,39,1984979935,15,5959172884234,53,4,1,284842370510,0,2,37,2938719188226,21,1137781498092,55,5,1,396995987,0,3,53,1422226872615,39,2939116184213,23,1422226872615,63,6,1,0] ++ [0,3,55,2381975922,47,2381975922,31,1706672247138]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,37,39,47,53,55,63],16,63,-5060805836380,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,286430354458,0,1144530429871,[],[0,1,2,3,5,7,15,21,23,31,37,39,47,53,55,63]⟩] (HAppend.hAppend [⟨1,286033358471,0,1428181812420,[(0, 396995987)],[1,3,5,7,15,21,23,31,37,39,47,53,55,63]⟩] [⟨2,1984979935,0,860085055348,[(0, 284445374523)],[2,3,7,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1587983948,0,859291063374,[(2, 793991974),(1, 568890749046)],[3,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,569684741020,0,2563581334590,[(1, 1390523261933)],[5,7,15,21,23,31,37,39,47,53,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,285239366497,0,1710245211021,[(5, 853336123569),(3, -850954147647)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,284842370510,0,1708657227073,[(7, 1587983948)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,569287745033,0,2562390346629,[(5, 2938322192239)],[21,23,31,53,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,284842370510,0,1424608848537,[(21, 1137781498092),(7, 2938719188226)],[23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,284445374523,0,1706672247138,[(23, 1984979935),(15, 1984979935)],[31,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,285239366497,0,1142148453949,[(5, 5390282135188)],[37,39,47,53,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,793991974,0,4366955857,[(37, 1137781498092),(7, 5674727509711)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,396995987,0,2381975922,[(39, 1984979935),(15, 5959172884234)],[47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,284842370510,0,1424608848537,[(37, 2938719188226),(21, 1137781498092)],[53,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,396995987,0,2381975922,[(53, 1422226872615),(39, 2939116184213),(23, 1422226872615)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,0,0,[(55, 2381975922),(47, 2381975922),(31, 1706672247138)],[63]⟩])))))).toArray,[3,5,7,15,21,23,31,37,39,47,53,55]⟩
def initial : Sparse.Cells := [(15, 24, 30747459138196),(14, 10, 26888811467039),(13, 2, 5065333856825),(12, 7, 10201498485409),(11, 4, 6096818272538),(10, 1, 1720396556728),(9, 7, -18330050134892),(8, 4, -4563166634866),(7, 1, -731563386221),(6, 3, -13780778359571),(5, 3, -13785542311415),(4, 1, -3669885578460),(3, 2, -9267084561230),(2, 1, -4776360461857),(1, 1, -5060408840393),(0, 1, -5060805836380)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,4,16,18,19,22,23,25,29,31,32,35,36,38,39,41,42,44,45,48,49,51,57,61,62,65,66,68,69,73,74,75,77,78,79,82,83,84,86,87,91,93,94]
def hB000P00000_2 : List Nat := (steps [(128,59,0,166565362278720994754534214493524937421691338044786433879437792244502822306044803928159456807441546291235097565458990137569)])
def hB000P00000_3 : List Nat := [193,194,195]
def batchB000 : List Choice := [⟨3,196,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨5,18,[8,9,11,13,17]⟩,⟨7,32,[1,5,9,10,13,14,16,17,21,22,23,25,26,27,30,31]⟩,⟨15,20,[1,2,6,7,8,9,11,12,13,14,16,17,18,19]⟩,⟨21,0,[]⟩,⟨23,2,[]⟩,⟨31,3,[1,2]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 9, 5131806700259279163190040909638644457624298837010971300835109240624626407569723559632749008379864943551843550529591850576281128272819715259719627921449052191060021375635460697158003428225009434597435147101748680504809242949869064454849291154616114721587622630799378420479128536530941263887)] 5 545555398801411)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(2251799813685248, 8, 3536188661727098162501408043922223357044417342693878181313048529197996511575182547733894927337117796273960747895947991246576803919444899707945869096682866808025974025191163981360087790700622616893957378245025541681139173952718601642548485643252634339600572362752308428815)] 1 31),(Sparse.frame 125 [(1125899906842624, 8, 115235286507539242589682004591807860173593608949433017177757287323229319861028202305396407719680174231247462189723322007377237837401626563595449139961457528803569318956960077729496069403822499258724803386753280078975954458629750107253002832819822574591887189364441103)] 3 130070543),(Sparse.frame 126 [(562949953421312, 9, 672405566353389384511009338801996835011125197321951708119265753083639331195508494260515554868864605548501819062471067397771411057667273736459200415746602696813705989493592911576874706977755657506016626824637855245286758545952934158794279423989555383841390291247294179135547347640712843714682895)] 3 130070543),(Sparse.frame 127 [(281474976710656, 9, 5131806700259279163190040909638644457624298837010971300835109240624626407569723559632749008379864943551843550529591850576281128272819715259719627921449052191060021375635460697158003428225009434597435147101748680504809242949869064454849291154616114721587622630799378420479128536530941263887)] 4 266384472071)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 9, 5131806700259279163190040909638644457624298837010971300835109240624626407569723559632749008379864943551843550529591850576281128272819715259719627921449052191060021375635460697158003428225009434597435147101748680504809242949869064454849291154616114721587622630799378420479128536530941263887)] 1 31)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 196 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10057

namespace NOTTKernel.R10057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10057
