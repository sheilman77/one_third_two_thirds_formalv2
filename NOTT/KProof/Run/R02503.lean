import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003607625160,[],[[237423352035300000,0,2,3],[302847606703900000,0,3,4],[428168097649300000,0,4,5],[3161248111370000000,1,6],[5153750230000000,1,0],[5153750230000000,1,1],[5153750230000000,1,2],[5153750230000000,1,3],[5153750230000000,1,4],[5153750230000000,1,5]]⟩
def wire : List Int := (([7,2,-5889512897949,22,0,0,0,319217061275,0,0,1,1,0,318701686252,0,1,0,515375023,2,1,1,318701686252,0,1,0,515375023,3,2,1,318186311229,0,2,2,1030750046,1,1030750046,5,2,1,318186311229,0,1,1,1030750046,7,3,1,317670936206] ++ [0,2,5,1546125069,3,1546125069,9,2,1,318186311229,0,1,1,2375264270399,11,3,1,317670936206,0,2,9,1546125069,3,2375779645422,13,3,1,317670936206,0,2,9,1546125069,5,1546125069,15,4,1,317155561183,0,3,13,2061500092,11,2061500092,7,2061500092,19,3]) ++ ([1,317670936206,0,1,3,3030022192108,23,4,1,317155561183,0,2,19,2061500092,7,3030537567131,27,4,1,317155561183,0,2,19,2376295020445,11,2061500092,31,5,1,316640186160,0,3,27,2576875115,23,2576875115,15,2576875115,37,3,1,317670936206,0,1,5,4283227101562,39,4] ++ ([1,317155561183,0,2,37,2061500092,7,4283742476585,45,4,1,317155561183,0,2,37,2061500092,13,4283742476585,47,5,1,316640186160,0,3,45,2576875115,39,2576875115,15,4284257851608,55,5,1,316640186160,0,2,39,3031052942154,23,2576875115,63,6,1,316124811137,0,3,55,3092250138] ++ [47,3092250138,31,3092250138,119,6,1,515375023,0,1,55,1896748866822,127,7,1,0,0,2,119,3607625161,63,2212873677959])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127],22,127,-5889512897949,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,319217061275,0,2223696553442,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127]⟩] [⟨1,318701686252,0,2223181178419,[(0, 515375023)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,318701686252,0,2223181178419,[(0, 515375023)],[2,3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,318186311229,0,2222150428373,[(2, 1030750046),(1, 1030750046)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,318186311229,0,2222150428373,[(1, 1030750046)],[5,7,13,15,23,31,37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,317670936206,0,2220604303304,[(5, 1546125069),(3, 1546125069)],[7,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,318186311229,0,2222150428373,[(1, 2375264270399)],[9,11,13,15,27,31,45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,317670936206,0,2220604303304,[(9, 1546125069),(3, 2375779645422)],[11,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,317670936206,0,2220604303304,[(9, 1546125069),(5, 1546125069)],[13,15,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,317155561183,0,2218542803212,[(13, 2061500092),(11, 2061500092),(7, 2061500092)],[15,31,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,317670936206,0,1904994867190,[(3, 3030022192108)],[19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,317155561183,0,1902933367098,[(19, 2061500092),(7, 3030537567131)],[23,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,317155561183,0,2218542803212,[(19, 2376295020445),(11, 2061500092)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,316640186160,0,2215965928097,[(27, 2576875115),(23, 2576875115),(15, 2576875115)],[31,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,317670936206,0,2220604303304,[(5, 4283227101562)],[37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,317155561183,0,2218542803212,[(37, 2061500092),(7, 4283742476585)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,317155561183,0,2218542803212,[(37, 2061500092),(13, 4283742476585)],[45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,316640186160,0,2215965928097,[(45, 2576875115),(39, 2576875115),(15, 4284257851608)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,316640186160,0,1900356491983,[(39, 3031052942154),(23, 2576875115)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,316124811137,0,2212873677959,[(55, 3092250138),(47, 3092250138),(31, 3092250138)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨20,515375023,0,3607625161,[(55, 1896748866822)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 3607625161),(63, 2212873677959)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119]⟩
def initial : Sparse.Cells := [(21, 51, 17632714925373),(20, 9, 8517707857285),(19, 42, -83858156032639),(18, 9, -8553031944113),(17, 15, -12130351839900),(16, 3, -2433800993325),(15, 4, -6410712684904),(14, 1, -1604739671318),(13, 18, -63304646754422),(12, 5, -11493676002752),(11, 5, -14279415403400),(10, 2, -5715889161544),(9, 8, -37577939100340),(8, 2, -9398607775269),(7, 3, -10536561382374),(6, 1, -3513733252527),(5, 3, -17659261943433),(4, 1, -5887966772880),(3, 2, -11775933545760),(2, 1, -5888997522926),(1, 1, -5888997522926),(0, 1, -5889512897949)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,49,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,36,[]⟩,⟨7,10,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R02503

namespace NOTTKernel.R02503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02503
