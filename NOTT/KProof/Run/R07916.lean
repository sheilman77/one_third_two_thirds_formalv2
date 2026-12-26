import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050349999000,[],[[833333333333000000000,5,6,7],[5000000000000000,12,4,6],[208333333333350000000,25,7,20,173],[62937498750000000,1,0],[62937498750000000,1,1],[62937498750000000,1,2],[62937498750000000,1,3],[62937498750000000,1,4],[62937498750000000,1,5],[62937498750000000,1,6],[62937498750000000,1,7]]⟩
def wire : List Int := (([8,1,-29513717670860,16,0,0,0,4217016665667,0,0,1,1,1,4210722915792,0,1,0,6293749875,2,1,1,4210722915792,0,1,0,6293749875,3,2,1,4204429165917,0,2,2,12587499750,1,12587499750,5,2,1,4204429165917,0,1,1,12587499750,7,3,1,4198135416042] ++ [0,2,5,18881249625,3,18881249625,15,4,1,5025174999500,0,1,7,-3308158333832,31,5,1,18881249625,0,1,15,25031468749375,47,5,1,5018881249625,0,1,15,31468749375,63,6,1,12587499750,0,2,47,30037762499250,31,37762499250,79,5,1,8352214582959,0,1,15,-16635197917295]) ++ ([95,6,1,3345920833084,0,2,79,30037762499250,31,-19962237500754,111,6,1,8345920833084,0,2,79,37762499250,47,-19962237500754,127,7,1,3339627083209,0,3,111,35044056249125,95,44056249125,63,-23289277084213,239,7,1,5006293749875,0,1,111,23377389582463,255,8,1,0,0,2,239,40050349999000] ++ [127,26717016665672]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,239,255],16,255,-29513717670860,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4217016665667,0,25226574995502,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨1,4210722915792,0,25220281245627,[(0, 6293749875)],[1,3,5,7,15,31,47,63,79,95,111,127,239,255]⟩] [⟨2,4210722915792,0,25220281245627,[(0, 6293749875)],[2,3,7,15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4204429165917,0,25207693745877,[(2, 12587499750),(1, 12587499750)],[3,7,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4204429165917,0,25207693745877,[(1, 12587499750)],[5,7,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4198135416042,0,25188812496252,[(5, 18881249625),(3, 18881249625)],[7,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5025174999500,0,28496970830084,[(7, -3308158333832)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,18881249625,0,3465502080709,[(15, 25031468749375)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,5018881249625,0,33465502080709,[(15, 31468749375)],[47,63,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,12587499750,0,3427739581459,[(47, 30037762499250),(31, 37762499250)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,8352214582959,0,56798835414047,[(15, -16635197917295)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,3345920833084,0,26761072914797,[(79, 30037762499250),(31, -19962237500754)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8345920833084,0,61761072914797,[(79, 37762499250),(47, -19962237500754)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3339627083209,0,26717016665672,[(111, 35044056249125),(95, 44056249125),(63, -23289277084213)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨14,5006293749875,0,40050349999000,[(111, 23377389582463)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(239, 40050349999000),(127, 26717016665672)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(15, 24, 147108575791422),(14, 6, -166024956046146),(13, 18, -408074868138528),(12, 6, -306289293540924),(11, 6, -141289293540924),(10, 3, -148257934268211),(9, 6, -31289293540902),(8, 3, -98257934268201),(7, 3, -23257934268201),(6, 3, -98352340516326),(5, 3, -88427865514830),(4, 1, -29494836421235),(3, 2, -58989672842470),(2, 1, -29507423920985),(1, 1, -29507423920985),(0, 1, -29513717670860)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07916

namespace NOTTKernel.R07916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07916

namespace NOTTKernel.R07916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07916

namespace NOTTKernel.R07916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07916

namespace NOTTKernel.R07916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07916

namespace NOTTKernel.R07916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07916

namespace NOTTKernel.R07916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07916
