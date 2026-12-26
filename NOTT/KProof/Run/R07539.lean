import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,1,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004433962182,[],[[510459164855600000,0,3,4],[461984985785900000,0,4,5],[2762974872820000000,1,5],[7389936970000000,1,0],[7389936970000000,1,1],[7389936970000000,1,2],[7389936970000000,1,3],[7389936970000000,1,4]]⟩
def wire : List Int := (([6,3,-5294705709686,18,0,0,0,279992455767,0,0,1,1,1,279253462070,0,1,0,738993697,2,1,1,279253462070,0,1,0,738993697,3,2,1,278514468373,0,2,2,1477987394,1,1477987394,5,2,1,278514468373,0,1,1,1477987394,7,3,1,277775474676] ++ [0,2,5,2216981091,3,2216981091,15,4,1,277036480979,0,1,7,2955974788,17,2,1,278514468373,0,1,1,5106069635950,19,3,1,277775474676,0,2,17,2216981091,3,5106808629647,21,3,1,277775474676,0,2,17,2216981091,5,5106808629647,23,4,1,277036480979,0,3]) ++ ([21,2955974788,19,2955974788,7,5107547623344,31,5,1,276297487282,0,2,23,3694968485,15,3694968485,35,3,1,2216981091,0,1,3,5448742319705,39,4,1,1477987394,0,2,35,2955974788,7,5725039806987,47,5,1,738993697,0,2,39,3694968485,15,6001337294269,51,4,1,1477987394] ++ [0,2,35,5107547623344,19,1105189949128,55,5,1,738993697,0,3,51,3694968485,39,5108286617041,23,1381487436410,63,6,1,0,0,3,55,4433962182,47,4433962182,31,1657784923692]))
def view : Image := ⟨[0,1,2,3,5,7,15,17,19,21,23,31,35,39,47,51,55,63],18,63,-5294705709686,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,279992455767,0,1668869829147,[],[0,1,2,3,5,7,15,17,19,21,23,31,35,39,47,51,55,63]⟩] [⟨1,279253462070,0,1668130835450,[(0, 738993697)],[1,3,5,7,15,17,19,21,23,31,35,39,47,51,55,63]⟩]) (HAppend.hAppend [⟨2,279253462070,0,1668130835450,[(0, 738993697)],[2,3,7,15,19,23,31,35,39,47,51,55,63]⟩] [⟨3,278514468373,0,1666652848056,[(2, 1477987394),(1, 1477987394)],[3,7,15,19,23,31,35,39,47,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,278514468373,0,1666652848056,[(1, 1477987394)],[5,7,15,21,23,31,39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,277775474676,0,1664435866965,[(5, 2216981091),(3, 2216981091)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,277036480979,0,1661479892177,[(7, 2955974788)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,278514468373,0,1115535860886,[(1, 5106069635950)],[17,19,21,23,31,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,277775474676,0,1113318879795,[(17, 2216981091),(3, 5106808629647)],[19,23,31,51,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,277775474676,0,1388877373380,[(17, 2216981091),(5, 5106808629647)],[21,23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,277036480979,0,1385921398592,[(21, 2955974788),(19, 2955974788),(7, 5107547623344)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,276297487282,0,1657784923692,[(23, 3694968485),(15, 3694968485)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2216981091,0,11084905455,[(3, 5448742319705)],[35,39,47,51,55,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1477987394,0,8128930667,[(35, 2955974788),(7, 5725039806987)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,738993697,0,4433962182,[(39, 3694968485),(15, 6001337294269)],[47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1477987394,0,8128930667,[(35, 5107547623344),(19, 1105189949128)],[51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,738993697,0,4433962182,[(51, 3694968485),(39, 5108286617041),(23, 1381487436410)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 4433962182),(47, 4433962182),(31, 1657784923692)],[63]⟩])))))).toArray,[1,2,3,5,7,15,17,19,21,23,31,35,39,47,51,55]⟩
def initial : Sparse.Cells := [(17, 37, 54909953951903),(16, 18, 50058869715323),(15, 5, 13286131979448),(14, 8, 3783262717329),(13, 5, 1622723310245),(12, 2, 312507182220),(11, 11, -17283095658093),(10, 8, -1461792993280),(9, 2, -371360197896),(8, 3, -557040296844),(7, 1, -187897080039),(6, 3, -15861947318148),(5, 3, -15870815242512),(4, 1, -5292488728595),(3, 2, -10584977457190),(2, 1, -5293966715989),(1, 1, -5293966715989),(0, 1, -5294705709686)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,85,[1,36,37,41,51,52,56,64,65,69,73,74,78,79,80]⟩]
def batchB001 : List Choice := [⟨2,75,[1,32,33,37,50,51,55,59,60,65,66,67,71,73]⟩]
def batchB002 : List Choice := [⟨3,38,[1,14,15,19,23,24,28,29,30,34,36]⟩,⟨5,29,[1,9,10,19,20,21,25,27]⟩,⟨7,16,[6,7,8,12,14]⟩]
def batchB005 : List Choice := [⟨15,17,[1,2,3,7,8,10,11,13,14,16]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R07539

namespace NOTTKernel.R07539
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,1,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07539
