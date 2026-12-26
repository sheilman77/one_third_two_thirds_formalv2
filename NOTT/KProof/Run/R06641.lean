import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004541758879,[],[[515581908226200000,0,0,1],[397798519205500000,0,3,4],[22580490399700000,0,5,6],[3201954108430000,7,0,1],[16009770542150000000,25,6,20,157],[6488226970000000,1,0],[6488226970000000,1,1],[6488226970000000,1,2],[6488226970000000,1,3],[6488226970000000,1,4],[6488226970000000,1,5],[6488226970000000,1,6]]⟩
def wire : List Int := (([7,1,-5554506294395,20,0,0,0,404321739087,0,0,1,1,1,3892936182,0,1,0,400428802905,2,1,1,723868327233,0,1,0,4836272494116,3,2,1,323439524328,0,2,2,800857605810,1,-639093176292,5,2,1,3244113485,0,1,1,1297645394,7,3,1,322790701631] ++ [0,2,5,-958639764438,3,1946468091,10,2,1,723219504536,0,1,2,1297645394,11,3,1,322790701631,0,2,10,1201286408715,3,1946468091,15,4,1,322141878934,0,2,11,2595290788,7,2595290788,21,3,1,2595290788,0,1,5,3979931660146,23,4,1,322141878934,0,2]) ++ ([21,-1278186352584,7,3980580482843,31,5,1,321493056237,0,2,23,3244113485,15,3244113485,39,4,1,322141878934,0,1,7,2595290788,47,5,1,321493056237,0,2,39,3244113485,15,3244113485,55,5,1,321493056237,0,2,39,3981229305540,23,3244113485,63,6,1,320844233540,0,3] ++ [55,3892936182,47,3892936182,31,3892936182,87,5,1,1297645394,0,1,23,1830026071697,95,6,1,648822697,0,2,87,3892936182,31,2150870305237,119,6,1,648822697,0,2,87,3892936182,55,1925065401240,127,7,1,0,0,3,119,4541758879,95,4541758879,63,2245909634780]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,87,95,119,127],20,127,-5554506294395,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,404321739087,0,1604338152250,[],[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,87,95,119,127]⟩] [⟨1,3892936182,0,1203909349345,[(0, 400428802905)],[1,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,723868327233,0,2964055542290,[(0, 4836272494116)],[2,3,7,10,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,323439524328,0,2163197936480,[(2, 800857605810),(1, -639093176292)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3244113485,0,1202611703951,[(1, 1297645394)],[5,7,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,322790701631,0,2161251468389,[(5, -958639764438),(3, 1946468091)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨6,723219504536,0,3362537877104,[(2, 1297645394)],[10,11,15,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨7,322790701631,0,2161251468389,[(10, 1201286408715),(3, 1946468091)],[11,15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,322141878934,0,2158656177601,[(11, 2595290788),(7, 2595290788)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨9,2595290788,0,560274414174,[(5, 3979931660146)],[21,23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,322141878934,0,1838460766758,[(21, -1278186352584),(7, 3980580482843)],[23,31,55,63,87,95,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,321493056237,0,2155412064116,[(23, 3244113485),(15, 3244113485)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,322141878934,0,2253046684447,[(7, 2595290788)],[39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,321493056237,0,2249802570962,[(39, 3244113485),(15, 3244113485)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,321493056237,0,1929607160119,[(39, 3981229305540),(23, 3244113485)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,320844233540,0,2245909634780,[(55, 3892936182),(47, 3892936182),(31, 3892936182)],[63,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,1297645394,0,8434695061,[(23, 1830026071697)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,648822697,0,4541758879,[(87, 3892936182),(31, 2150870305237)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,648822697,0,4541758879,[(87, 3892936182),(55, 1925065401240)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 4541758879),(95, 4541758879),(63, 2245909634780)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(19, 51, 31801852628547),(18, 11, 16302777293301),(17, 14, 7197281501406),(16, 4, 4992737660180),(15, 26, -50205400642415),(14, 7, -2180989920287),(13, 9, -28805896106988),(12, 3, -11810287664239),(11, 10, -19319730955872),(10, 4, -2327366626608),(9, 1, -1172848185950),(8, 6, -17024805464114),(7, 3, -5222303672239),(6, 1, -716936154885),(5, 3, -11818073536603),(4, 1, -5152779846096),(3, 2, -5710546862251),(2, 1, -718233800279),(1, 1, -5154077491490),(0, 1, -5554506294395)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,113,[]⟩]
def batchB001 : List Choice := [⟨2,8,[]⟩,⟨3,13,[]⟩,⟨5,27,[]⟩,⟨7,8,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11775109802947280597984701011008911455913505524704977078350502981756529349450447869763924292485499840427531885231969354374050310899517546184835970972765377809547457654680589910607161706763766460633497104313245794956880311293770911228369437436312571349752460131199167222753012995401452136761702384603622274356054497449254577150532658606438254165473216166066424514312515623655178678871281794076855194324746488736999417177829222106013028961994878155894504546810853659135778404015214582894504214250994238689625401831489754853507943998134134218275823068036530195)] 9 14551690525040967268375205889)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 977415880904699856342151660626582065273167987424504594166953851569437244125152558022147303455466928952284451183066725989513023136610542877531597572830285912388939188716773572296990456382680498262576833317975074422917192338433469390181626220947984312977465795135712963166819100952779516897301450612446689599283628413110492245521786281624048311101859653356703526339257676526045953281676490330156440575008208491466084126883583610999655172858769344284167345294926309959745555)] 2 96295),(Sparse.frame 127 [(562949953421312, 17, 11775109802947280597984701011008911455913505524704977078350502981756529349450447869763924292485499840427531885231969354374050310899517546184835970972765377809547457654680589910607161706763766460633497104313245794956880311293770911228369437436312571349752460131199167222753012995401452136761702384603622274356054497449254577150532658606438254165473216166066424514312515623655178678871281794076855194324746488736999417177829222106013028961994878155894504546810853659135778404015214582894504214250994238689625401831489754853507943998134134218275823068036530195)] 6 1694039735598602247)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 113 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06641

namespace NOTTKernel.R06641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06641
