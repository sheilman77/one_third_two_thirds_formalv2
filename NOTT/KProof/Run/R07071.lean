import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002206284039,[],[[902850915082800000,0,0,1],[67477728289800000,0,7,8],[4850751667550000,26,7,20000,163707],[9984926646150000000,26,8,20,177],[2451426710000000,1,0],[2451426710000000,1,1],[2451426710000000,1,2],[2451426710000000,1,3],[2451426710000000,1,4],[2451426710000000,1,5],[2451426710000000,1,6],[2451426710000000,1,7],[2451426710000000,1,8]]⟩
def wire : List Int := (([9,1,-5813452679033,21,0,0,0,298919850313,0,0,1,1,1,298674707642,0,1,0,245142671,2,1,1,298674707642,0,1,0,9028754293499,3,2,1,298429564971,0,2,2,490285342,1,490285342,5,2,1,298429564971,0,1,1,490285342,7,3,1,298184422300] ++ [0,2,5,735428013,3,735428013,11,3,1,298184422300,0,1,3,735428013,15,4,1,297939279629,0,2,11,980570684,7,980570684,21,3,1,298184422300,0,1,5,735428013,23,4,1,297939279629,0,2,21,980570684,7,980570684,31,5,1,297694136958,0,2]) ++ ([23,1225713355,15,1225713355,43,4,1,297939279629,0,1,11,980570684,47,5,1,297694136958,0,2,43,1225713355,15,1225713355,63,6,1,297448994287,0,2,47,1470856026,31,1470856026,95,6,1,297448994287,0,1,31,1470856026,127,7,1,297203851616,0,2,95,1715998697] ++ [63,1715998697,191,7,1,200188818265,0,1,63,680821232154,255,8,1,199943675594,0,2,191,1961141368,127,778081408176,351,7,1,97505318693,0,1,95,2074383012056,383,8,1,97260176022,0,2,351,1961141368,127,2274326687650,511,9,1,0,0,2,383,875341584198,255,1799493080346]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,351,383,511],21,511,-5813452679033,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,298919850313,0,2487423449959,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,351,383,511]⟩] [⟨1,298674707642,0,2487178307288,[(0, 245142671)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,298674707642,0,2487178307288,[(0, 9028754293499)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,351,383,511]⟩] [⟨3,298429564971,0,2486688021946,[(2, 490285342),(1, 490285342)],[3,7,11,15,23,31,43,47,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,298429564971,0,2486688021946,[(1, 490285342)],[5,7,15,21,23,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,298184422300,0,2485952593933,[(5, 735428013),(3, 735428013)],[7,15,23,31,47,63,95,127,191,255,351,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,298184422300,0,2485952593933,[(3, 735428013)],[11,15,31,43,47,63,95,127,191,255,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,297939279629,0,2484972023249,[(11, 980570684),(7, 980570684)],[15,31,47,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,298184422300,0,2485952593933,[(5, 735428013)],[21,23,31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,297939279629,0,2484972023249,[(21, 980570684),(7, 980570684)],[23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,297694136958,0,2483746309894,[(23, 1225713355),(15, 1225713355)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,297939279629,0,2484972023249,[(11, 980570684)],[43,47,63,127,191,255,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,297694136958,0,2483746309894,[(43, 1225713355),(15, 1225713355)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,297448994287,0,2482275453868,[(47, 1470856026),(31, 1470856026)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,297448994287,0,2579290487219,[(31, 1470856026)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,297203851616,0,2577574488522,[(95, 1715998697),(63, 1715998697)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,200188818265,0,1801454221714,[(63, 680821232154)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,199943675594,0,1799493080346,[(191, 1961141368),(127, 778081408176)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,97505318693,0,877302725566,[(95, 2074383012056)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,97260176022,0,875341584198,[(351, 1961141368),(127, 2274326687650)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 875341584198),(255, 1799493080346)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(20, 75, 17695343696292),(19, 34, -13552084870601),(18, 9, -6519767585490),(17, 41, -72293401590025),(16, 16, -27868680307640),(15, 25, -63908134748673),(14, 9, -25189214693994),(13, 16, -38761820022104),(12, 7, -13582901320292),(11, 2, -2593493353818),(10, 9, -25202452398228),(9, 4, -14215495858464),(8, 1, -5811981823007),(7, 5, -10997987959959),(6, 2, -2595454495186),(5, 3, -8407436318193),(4, 1, -5812717251020),(3, 2, -2596925351212),(2, 1, 3215301614466),(1, 1, -5813207536362),(0, 1, -5813452679033)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,89,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩]
def batchB003 : List Choice := [⟨5,39,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,12,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07071

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07071

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07071

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07071

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07071

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07071

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07071

namespace NOTTKernel.R07071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07071
