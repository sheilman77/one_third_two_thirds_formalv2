import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005210564226,[],[[946428571428600000,0,1,2],[5365827130850000000,1,5],[8684273710000000,1,0],[8684273710000000,1,1],[8684273710000000,1,2],[8684273710000000,1,3],[8684273710000000,1,4]]⟩
def wire : List Int := (([6,3,-7126412637856,17,0,0,0,540924849940,0,0,1,1,1,540056422569,0,1,0,868427371,3,2,1,539187995198,0,1,1,1736854742,4,1,1,540056422569,0,1,0,9465154141657,5,2,1,539187995198,0,2,4,1736854742,1,9466022569028,7,3,1,538319567827] ++ [0,2,5,2605282113,3,2605282113,11,3,1,538319567827,0,1,3,2605282113,15,4,1,537451140456,0,2,11,3473709484,7,3473709484,19,3,1,538319567827,0,1,3,2605282113,23,4,1,537451140456,0,2,19,3473709484,7,3473709484,27,4,1,537451140456,0,2]) ++ ([19,3473709484,11,3473709484,31,5,1,536582713085,0,3,27,4342136855,23,4342136855,15,4342136855,37,3,1,2605282113,0,1,5,1609748139255,39,4,1,1736854742,0,2,37,3473709484,7,2146330852340,47,5,1,868427371,0,2,39,4342136855,15,2682913565425,55,5,1,868427371] ++ [0,2,39,4342136855,23,2682913565425,63,6,1,0,0,3,55,5210564226,47,5210564226,31,3219496278510]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,37,39,47,55,63],17,63,-7126412637856,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,540924849940,0,2161094117647,[],[0,1,3,4,5,7,11,15,19,23,27,31,37,39,47,55,63]⟩] (HAppend.hAppend [⟨1,540056422569,0,2160225690276,[(0, 868427371)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,539187995198,0,2158488835534,[(1, 1736854742)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] [⟨3,540056422569,0,1624511404562,[(0, 9465154141657)],[4,5,7,15,23,31,37,39,47,55,63]⟩]) (HAppend.hAppend [⟨4,539187995198,0,1622774549820,[(4, 1736854742),(1, 9466022569028)],[5,7,15,23,31,37,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,538319567827,0,2155883553421,[(5, 2605282113),(3, 2605282113)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,538319567827,0,2691597839135,[(3, 2605282113)],[11,15,27,31,47,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,537451140456,0,2688124129651,[(11, 3473709484),(7, 3473709484)],[15,31,47,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,538319567827,0,2691597839135,[(3, 2605282113)],[19,23,27,31,55,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,537451140456,0,2688124129651,[(19, 3473709484),(7, 3473709484)],[23,31,55,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,537451140456,0,3223838415365,[(19, 3473709484),(11, 3473709484)],[27,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,536582713085,0,3219496278510,[(27, 4342136855),(23, 4342136855),(15, 4342136855)],[31,63]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,2605282113,0,13026410565,[(5, 1609748139255)],[37,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1736854742,0,9552701081,[(37, 3473709484),(7, 2146330852340)],[39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,868427371,0,5210564226,[(39, 4342136855),(15, 2682913565425)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,868427371,0,5210564226,[(39, 4342136855),(23, 2682913565425)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,0,0,0,[(55, 5210564226),(47, 5210564226),(31, 3219496278510)],[63]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,37,39,47,55]⟩
def initial : Sparse.Cells := [(16, 28, 25256795719860),(15, 9, 13122381097229),(14, 9, 13122381097229),(13, 5, 11911358179266),(12, 2, 7900452995596),(11, 10, -33276719415766),(10, 2, -14235456728292),(9, 4, -9542342028012),(8, 1, -7121202073630),(7, 4, -9542342028012),(6, 1, -7121202073630),(5, 3, -2435034792318),(4, 2, 4680956717086),(3, 1, 2338741503801),(2, 1, -7123807355743),(1, 1, -7125544210485),(0, 1, -7126412637856)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[16,17,33,38]⟩,⟨3,50,[1,2,3,16,21,29,30,38,39,47]⟩,⟨4,0,[]⟩]
def batchB003 : List Choice := [⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,13,[1,2,10]⟩,⟨15,0,[]⟩,⟨19,13,[1,2,10]⟩,⟨23,0,[]⟩,⟨27,4,[1]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10815

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10815

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10815

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10815

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10815

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10815

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10815

namespace NOTTKernel.R10815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10815
