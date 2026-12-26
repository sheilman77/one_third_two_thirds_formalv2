import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002715926112,[],[[373861189332400000,0,6,7],[514333328313800000,0,7,8],[55902741176900000000,26,8,20,177],[3017695680000000,1,0],[3017695680000000,1,1],[3017695680000000,1,2],[3017695680000000,1,3],[3017695680000000,1,4],[3017695680000000,1,5],[3017695680000000,1,6],[3017695680000000,1,7],[3017695680000000,1,8]]⟩
def wire : List Int := (([9,1,-12875963593772,21,0,0,0,1120770749650,0,0,1,1,1,1120468980082,0,1,0,301769568,2,1,1,1120468980082,0,1,0,301769568,3,2,1,1120167210514,0,2,2,603539136,1,603539136,5,2,1,1120167210514,0,1,1,603539136,7,3,1,1119865440946] ++ [0,2,5,905308704,3,905308704,11,3,1,1119865440946,0,1,3,905308704,15,4,1,1119563671378,0,2,11,1207078272,7,1207078272,21,3,1,1119865440946,0,1,5,905308704,23,4,1,1119563671378,0,2,21,1207078272,7,1207078272,31,5,1,1119261901810,0,2]) ++ ([23,1508847840,15,1508847840,47,5,1,1119261901810,0,1,15,1508847840,63,6,1,1118960132242,0,2,47,1810617408,31,1810617408,95,6,1,1118960132242,0,1,31,1810617408,127,7,1,1118658362674,0,2,95,2112386976,63,2112386976,191,7,1,1118658362674,0,1,63,3740724280300] ++ ([255,8,1,1118356593106,0,2,191,2414156544,127,2414156544,319,7,1,603539136,0,1,63,12971829434880,383,8,1,301769568,0,2,319,2414156544,127,14090186027986,447,8,1,301769568,0,2,319,3741026049868,191,8946852744848,511,9,1,0,0,3,447,2715926112,383,2715926112] ++ [255,10065209337954])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,319,383,447,511],21,511,-12875963593772,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1120770749650,0,10076073042402,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨1,1120468980082,0,10075771272834,[(0, 301769568)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1120468980082,0,10075771272834,[(0, 301769568)],[2,3,7,11,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨3,1120167210514,0,10075167733698,[(2, 603539136),(1, 603539136)],[3,7,11,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1120167210514,0,10075167733698,[(1, 603539136)],[5,7,15,21,23,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1119865440946,0,10074262424994,[(5, 905308704),(3, 905308704)],[7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1119865440946,0,10074262424994,[(3, 905308704)],[11,15,31,47,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1119563671378,0,10073055346722,[(11, 1207078272),(7, 1207078272)],[15,31,47,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1119865440946,0,10074262424994,[(5, 905308704)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1119563671378,0,10073055346722,[(21, 1207078272),(7, 1207078272)],[23,31,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1119261901810,0,10071546498882,[(23, 1508847840),(15, 1508847840)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1119261901810,0,10071546498882,[(15, 1508847840)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,1118960132242,0,10069735881474,[(47, 1810617408),(31, 1810617408)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1118960132242,0,10069735881474,[(31, 1810617408)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,1118658362674,0,10067623494498,[(95, 2112386976),(63, 2112386976)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1118658362674,0,8949568670960,[(63, 3740724280300)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1118356593106,0,10065209337954,[(191, 2414156544),(127, 2414156544)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,603539136,0,5130082656,[(63, 12971829434880)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,301769568,0,2715926112,[(319, 2414156544),(127, 14090186027986)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,301769568,0,2715926112,[(319, 3741026049868),(191, 8946852744848)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 2715926112),(383, 2715926112),(255, 10065209337954)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(20, 102, 29763762130872),(19, 28, 51256515018912),(18, 37, 29586095808834),(17, 14, 1430842028504),(16, 37, -423668129398452),(15, 14, -127804630135616),(14, 23, -295952823054964),(13, 9, -115826637895596),(12, 14, -180174770059816),(11, 5, -64357185251260),(10, 9, -115842933452268),(9, 4, -51491783592368),(8, 1, -12874152976364),(7, 5, -64364729490460),(6, 2, -25748305952728),(5, 3, -38622458929092),(4, 1, -12875058285068),(3, 2, -25750116570136),(2, 1, -12875661824204),(1, 1, -12875661824204),(0, 1, -12875963593772)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[]⟩]
def batchB001 : List Choice := [⟨2,42,[]⟩,⟨3,30,[]⟩]
def batchB003 : List Choice := [⟨5,22,[]⟩,⟨7,10,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩]
def batchB015 : List Choice := [⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB015))⟩
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB015))
end NOTTKernel.R07275

namespace NOTTKernel.R07275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07275
