import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004210288585,[],[[342678504238900000,0,1,2],[612535124446600000,0,3,4],[11196592828600000,2,1,2],[2245333263700000000,1,6],[6014697980000000,1,0],[6014697980000000,1,1],[6014697980000000,1,2],[6014697980000000,1,3],[6014697980000000,1,4],[6014697980000000,1,5]]⟩
def wire : List Int := (([7,7,-4933349048221,17,0,0,0,228142145158,0,0,1,1,0,227540675360,0,1,0,601469798,2,1,0,3608818788,0,1,0,224533326370,3,2,1,3007348990,0,2,2,1202939596,1,449066652740,5,2,1,450871062134,0,1,1,2980124268841,7,3,1,226337735764] ++ [0,2,5,673599979110,3,-669991160322,13,3,1,450269592336,0,1,5,1804409394,15,4,1,225736265966,0,2,13,898133305480,7,2405879192,19,3,1,2405879192,0,1,3,6127155653860,23,4,1,225736265966,0,2,19,-893321547096,7,6127757123658,31,5,1,225134796168,0,2]) ++ ([23,3007348990,15,3007348990,45,4,1,449668122538,0,1,13,2405879192,47,5,1,225134796168,0,2,45,1122666631850,15,3007348990,63,6,1,224533326370,0,2,47,3608818788,31,3608818788,87,5,1,1202939596,0,1,23,1122666631850,95,6,1,601469798,0,2,87,3608818788] ++ [31,1347199958220,127,7,1,0,0,2,95,4210288586,63,1571733284590]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,87,95,127],17,127,-4933349048221,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,228142145158,0,912568580632,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,227540675360,0,1135898967406,[(0, 601469798)],[1,3,5,7,13,15,19,23,31,45,47,63,87,95,127]⟩] [⟨2,3608818788,0,688035254262,[(0, 224533326370)],[2,3,7,15,19,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3007348990,0,686832314666,[(2, 1202939596),(1, 449066652740)],[3,7,15,19,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,450871062134,0,2030423454098,[(1, 2980124268841)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,226337735764,0,1356823474988,[(5, 673599979110),(3, -669991160322)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,450269592336,0,2252550901276,[(5, 1804409394)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,225736265966,0,1354417595796,[(13, 898133305480),(7, 2405879192)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,2405879192,0,237164192128,[(3, 6127155653860)],[19,23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,225736265966,0,1130485739224,[(19, -893321547096),(7, 6127757123658)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,225134796168,0,1351410246806,[(23, 3007348990),(15, 3007348990)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,449668122538,0,2698008735228,[(13, 2405879192)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,225134796168,0,1575342103378,[(45, 1122666631850),(15, 3007348990)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,224533326370,0,1571733284590,[(47, 3608818788),(31, 3608818788)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,1202939596,0,7819107374,[(23, 1122666631850)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,601469798,0,4210288586,[(87, 3608818788),(31, 1347199958220)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 4210288586),(63, 1571733284590)],[127]⟩])))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,87,95]⟩
def initial : Sparse.Cells := [(16, 28, 24091063257272),(15, 14, 20626168736914),(14, 5, 13462679676760),(13, 14, -18598315504106),(12, 5, -13669484309372),(11, 1, -1948413020996),(10, 9, -4979354657766),(9, 5, 7849346517510),(8, 2, 3063017599782),(7, 4, -12855767316186),(6, 1, -1950818900188),(5, 3, -11810299359054),(4, 1, -1952623309582),(3, 2, -9191293707938),(2, 1, -4708815721851),(1, 1, -4932747578423),(0, 1, -4933349048221)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,27,28,46,47,54,56,66,67,74,76,77,78,87,91]
def hB000P00000_2 : List Nat := [101,102,111,113,114,115,121,123]
def batchB000 : List Choice := [⟨3,126,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,14,[10]⟩,⟨7,19,[10,11,18]⟩,⟨13,9,[5]⟩,⟨15,10,[1,2]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 133963798453877994642978889477571890139386541192356937858485128299247999562239080647033289500402332788191006342685977562038887394558519133192211666276275299236192182461741684393359598922784267597477111669220774160391177238977227883823128511841106149711780275770057268862529541199399018381948518615784808047918254999340087812021278887615553261734025859088)] 4 403789854723)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 9, 1411668676895654320357674794657027432214742626529936190950988194374946945574030480583841246766756689876363371563155620898421080431388212342040641126609212243675121502958853923066296750562615176641249848097885148187093498678566513312303793181979248288225101218916575404348750600473753017147603527578181648)] 2 96271),(Sparse.frame 126 [(1125899906842624, 9, 195333197343924894183377855857486261686628437785757623967917662358018378969876949420160131732232367825211396886264780032011939237741558852475921486137080101503445585470616985636414975965352594582033700570386793188838373394042233045163812812400613084582375341585663439564043913877935078824103733207056)] 2 96271),(Sparse.frame 127 [(281474976710656, 11, 133963798453877994642978889477571890139386541192356937858485128299247999562239080647033289500402332788191006342685977562038887394558519133192211666276275299236192182461741684393359598922784267597477111669220774160391177238977227883823128511841106149711780275770057268862529541199399018381948518615784808047918254999340087812021278887615553261734025859088)] 2 96271)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 126 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 30 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09850

namespace NOTTKernel.R09850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09850
