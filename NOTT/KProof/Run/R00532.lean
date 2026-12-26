import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨3960000000000,39604472842453200,[1,1,1,2,1,3,1,3,2,8,1,3,6,6,20,3,11,9,40],[[368147921597280000000,0,1,2],[2164879725941988000000,0,2,3],[95292840106332000000,0,4,5],[248086554606000000000,1,4],[16773965993426400000000,1,5],[290402020405629000000000,11,1],[7454737422000000000,1,0],[7454737422000000000,1,1],[7454737422000000000,1,2],[7454737422000000000,1,3],[1,33,1,1,290402020405629000000000],[1,34,1,1,11325678795819531000000000],[1,33,3,1,290402020405629000000000],[1,34,3,0,145201010202814500000000],[1,33,5,1,290402020405629000000000],[1,34,5,0,290402020405629000000000],[1,33,7,1,580804040811258000000000],[1,34,7,0,193601346937086000000000],[1,33,9,1,290402020405629000000000],[1,34,9,0,290402020405629000000000],[1,33,11,1,580804040811258000000000],[1,34,11,0,193601346937086000000000],[1,33,13,1,580804040811258000000000],[1,34,13,0,290402020405629000000000],[1,33,15,1,1742412122433774000000000],[1,34,15,0,217801515304221750000000],[1,33,19,1,290402020405629000000000],[1,34,19,0,96800673468543000000000],[1,33,23,1,871206061216887000000000],[1,34,23,0,145201010202814500000000],[1,33,27,1,871206061216887000000000],[1,34,27,0,145201010202814500000000],[1,33,31,1,3484824244867548000000000],[1,34,31,0,174241212243377400000000],[1,33,43,1,580804040811258000000000],[1,34,43,0,193601346937086000000000],[1,33,47,1,2323216163245032000000000],[1,34,47,0,211201469385912000000000],[1,33,59,1,1452010102028145000000000],[1,34,59,0,161334455780905000000000],[1,33,63,1,7260050510140725000000000],[1,34,63,0,181501262753518125000000]]⟩
def wire : List Int := (([6,4,-5375161020543,19,0,0,0,430602815599,0,0,1,1,1,430414564654,-2860019897935,1,0,188250945,2,1,1,430414564654,0,1,0,188250945,3,2,1,430226313709,36666921768,2,2,376501890,1,376501890,5,2,1,430226313709,73333843536,1,1,930042970570,7,3,1,430038062764] ++ [48889229024,2,5,564752835,3,564752835,9,2,1,430226313709,73333843536,1,1,5467244496693,11,3,1,430038062764,48889229024,2,9,564752835,3,5467432747638,13,3,1,430038062764,73333843536,2,9,930231221515,5,564752835,15,4,1,429849811819,55000382652,3,13,753003780,11,753003780,7,753003780,18,2]) ++ ([1,424149752669,0,1,2,12529623970,19,3,1,423961501724,24444614512,2,18,564752835,3,18794435955,23,4,1,423773250779,36666921768,2,19,753003780,7,25059247940,27,4,1,423773250779,36666921768,2,19,5467620998583,11,25059247940,31,5,1,423584999834,44000306122,3,27,941254725,23,941254725,15,31324059925] ++ [43,4,1,6453062930,48889229024,1,11,1934978484453,47,5,1,6264811985,53333704390,2,43,941254725,15,2358563484287,59,5,1,188250945,40741024187,2,43,31324059925,27,2117924999170,63,6,1,0,45833652210,3,59,1129505670,47,37588871910,31,2541509999004]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,43,47,59,63],19,63,-5375161020543,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,430602815599,0,2398034865647,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,43,47,59,63]⟩] [⟨1,430414564654,-2860019897935,2397846614702,[(0, 188250945)],[1,3,5,7,9,11,13,15,19,23,27,31,43,47,59,63]⟩]) (HAppend.hAppend [⟨2,430414564654,0,2397846614702,[(0, 188250945)],[2,3,7,11,15,18,19,23,27,31,43,47,59,63]⟩] [⟨3,430226313709,36666921768,2397470112812,[(2, 376501890),(1, 376501890)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,430226313709,73333843536,2397470112812,[(1, 930042970570)],[5,7,13,15,23,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,430038062764,48889229024,2396905359977,[(5, 564752835),(3, 564752835)],[7,15,23,31,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,430226313709,73333843536,1967996802883,[(1, 5467244496693)],[9,11,13,15,27,31,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,430038062764,48889229024,1967432050048,[(9, 564752835),(3, 5467432747638)],[11,15,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,430038062764,73333843536,2396905359977,[(9, 930231221515),(5, 564752835)],[13,15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,429849811819,55000382652,2396152356197,[(13, 753003780),(11, 753003780),(7, 753003780)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,424149752669,0,2543769010344,[(2, 12529623970)],[18,19,23,27,31,59,63]⟩]) (HAppend.hAppend [⟨11,423961501724,24444614512,2543204257509,[(18, 564752835),(3, 18794435955)],[19,23,27,31,59,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,423773250779,36666921768,2542451253729,[(19, 753003780),(7, 25059247940)],[23,31,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,423773250779,36666921768,2119054504840,[(19, 5467620998583),(11, 25059247940)],[27,31,59,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,423584999834,44000306122,2541509999004,[(27, 941254725),(23, 941254725),(15, 31324059925)],[31,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,6453062930,48889229024,32453565595,[(11, 1934978484453)],[43,47,59,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6264811985,53333704390,37588871910,[(43, 941254725),(15, 2358563484287)],[47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨17,188250945,40741024187,1129505670,[(43, 31324059925),(27, 2117924999170)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,0,45833652210,0,[(59, 1129505670),(47, 37588871910),(31, 2541509999004)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,43,47,59]⟩
def initial : Sparse.Cells := [(18, 40, 30706969808242),(17, 9, 19934704408687),(16, 11, 7211690576418),(15, 3, 6230112580221),(14, 20, -47693268298970),(13, 6, 903069653668),(12, 6, -30968471846470),(11, 3, -16000148212763),(10, 1, -5362443145628),(9, 8, -17889753642276),(8, 2, -3275194410511),(7, 3, 425177126862),(6, 1, 165605570631),(5, 3, -15045760388867),(4, 1, -4371595955492),(3, 2, -10675858691880),(2, 1, -5374972769598),(1, 1, -8234992667533),(0, 1, -5375161020543)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,85,[30,31,32,38,39,40,41,42,43,44,46,50,51,52,53,60,61,72,73]⟩]
def batchB001 : List Choice := [⟨2,29,[17]⟩,⟨3,13,[]⟩,⟨5,18,[1,8,15]⟩,⟨7,13,[1,2,10]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩]
def batchB010 : List Choice := [⟨19,6,[]⟩,⟨23,4,[1]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB010))⟩
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB010))
end NOTTKernel.R00532

namespace NOTTKernel.R00532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00532
