import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002372573344,[],[[249070878029300000,0,3,4],[422242035500600000,0,4,5],[313565456639700000,0,5,6],[1515128699720000000,1,7],[2965716680000000,1,0],[2965716680000000,1,1],[2965716680000000,1,2],[2965716680000000,1,3],[2965716680000000,1,4],[2965716680000000,1,5],[2965716680000000,1,6]]⟩
def wire : List Int := (([8,7,-4715826963180,21,0,0,0,153588871648,0,0,1,1,0,153292299980,0,1,0,296571668,2,1,0,153292299980,0,1,0,296571668,3,2,1,152995728312,0,2,2,593143336,1,593143336,5,2,1,152995728312,0,1,1,593143336,7,3,1,152699156644] ++ [0,2,5,889715004,3,889715004,11,3,1,152699156644,0,1,3,889715004,15,4,1,152402584976,0,2,11,1186286672,7,1186286672,21,3,1,152699156644,0,1,5,2491598495297,23,4,1,152402584976,0,2,21,1186286672,7,2491895066965,31,5,1,152106013308,0,2]) ++ ([23,1482858340,15,1482858340,39,4,1,152402584976,0,1,7,4223606641678,47,5,1,152106013308,0,2,39,1482858340,15,4223903213346,55,5,1,152106013308,0,2,39,2492191638633,23,1482858340,63,6,1,151809441640,0,3,55,1779430008,47,1779430008,31,1779430008,79,5,1,152106013308] ++ ([0,1,15,3137137424737,95,6,1,151809441640,0,2,79,1779430008,31,3137433996405,111,6,1,151809441640,0,2,79,4224199785014,47,1779430008,127,7,1,151512869972,0,3,111,2076001676,95,2076001676,63,2076001676,239,7,1,296571668,0,1,111,1060590089804,255,8,1,0] ++ [0,2,239,2372573344,127,1212102959776])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,239,255],21,255,-4715826963180,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,153588871648,0,1220406966480,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨1,153292299980,0,1220110394812,[(0, 296571668)],[1,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,153292299980,0,1220110394812,[(0, 296571668)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨3,152995728312,0,1219517251476,[(2, 593143336),(1, 593143336)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,152995728312,0,1219517251476,[(1, 593143336)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,152699156644,0,1218627536472,[(5, 889715004),(3, 889715004)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,152699156644,0,1218627536472,[(3, 889715004)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,152402584976,0,1217441249800,[(11, 1186286672),(7, 1186286672)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,152699156644,0,1218627536472,[(5, 2491598495297)],[21,23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,152402584976,0,1217441249800,[(21, 1186286672),(7, 2491895066965)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,152106013308,0,1215958391460,[(23, 1482858340),(15, 1482858340)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,152402584976,0,1066224951496,[(7, 4223606641678)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,152106013308,0,1064742093156,[(39, 1482858340),(15, 4223903213346)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,152106013308,0,1215958391460,[(39, 2492191638633),(23, 1482858340)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,151809441640,0,1214178961452,[(55, 1779430008),(47, 1779430008),(31, 1779430008)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,152106013308,0,1215958391460,[(15, 3137137424737)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,151809441640,0,1214178961452,[(79, 1779430008),(31, 3137433996405)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,151809441640,0,1062962663148,[(79, 4224199785014),(47, 1779430008)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,151512869972,0,1212102959776,[(111, 2076001676),(95, 2076001676),(63, 2076001676)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨19,296571668,0,2372573344,[(111, 1060590089804)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 2372573344),(127, 1212102959776)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(20, 64, 43173202766393),(19, 13, 23132622158539),(18, 51, -41807513794194),(17, 13, 9344950991087),(16, 14, -12072386363398),(15, 5, -7878619108815),(14, 24, -39185954507359),(13, 7, -2877426190051),(12, 8, -3911664265232),(11, 3, -1471322674482),(10, 9, -32439570372268),(9, 4, -8888609864828),(8, 1, -2223338752879),(7, 5, -23564306232500),(6, 2, -9428095066344),(5, 3, -14142142599516),(4, 1, -4714937248176),(3, 2, -9429874496352),(2, 1, -4715530391512),(1, 1, -4715530391512),(0, 1, -4715826963180)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [107]
def batchB000 : List Choice := [⟨3,116,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,62,[]⟩]
def batchB002 : List Choice := [⟨7,35,[]⟩,⟨11,38,[25,26]⟩,⟨15,17,[8]⟩]
def batchB005 : List Choice := [⟨21,18,[]⟩,⟨23,12,[]⟩,⟨31,7,[6]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 69021154770651637234351402406100630583677602190450636038223250512566534449293622270002081703696115908312197980333539044130603200444582934477440462026546455927200531748151951281296241609984150155540974630040590871054126293939336137048299978167661889694796014063110877684896025605107162426100059674854249495591972663312133574414706442718169925801228594381683510404225031174683209984028034630042299534557160580990595357158082136578410627816027379832701448862205740891681697021959915654711627647213017065066063682619390197283529617485844)] 11 102587810978750893063212130369550339)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 10, 27638577441665150065721976371186944408785825271712551163066264021806024157739763107175031887235264414755874323913477670442715332020685514947179079679746269055099579051046377601438006029075018152725417772949176227761698664325936760203013319419088903004354161638417675942980574156422187571904255463362913240012413169738400038160003172765716)] 3 264337439),(Sparse.frame 127 [(1125899906842624, 16, 69021154770651637234351402406100630583677602190450636038223250512566534449293622270002081703696115908312197980333539044130603200444582934477440462026546455927200531748151951281296241609984150155540974630040590871054126293939336137048299978167661889694796014063110877684896025605107162426100059674854249495591972663312133574414706442718169925801228594381683510404225031174683209984028034630042299534557160580990595357158082136578410627816027379832701448862205740891681697021959915654711627647213017065066063682619390197283529617485844)] 7 5831441909478536050711)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 116 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08509

namespace NOTTKernel.R08509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08509
