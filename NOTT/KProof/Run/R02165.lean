import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007868501172,[],[[132682767693900000,0,4,5],[66896999185400000,4,1,2],[35419300830170000,7,2,3],[2231136124095000000000,5,3,5],[13119180305180000000,1,6],[920342165173000000000,5,5,6],[11240715960000000,1,0],[11240715960000000,1,1],[11240715960000000,1,2],[11240715960000000,1,3],[11240715960000000,1,4],[11240715960000000,1,5]]⟩
def wire : List Int := (([7,2,-10003018631684,20,0,0,0,1367363475499,0,0,1,1,0,4526423265539,0,1,0,-3159059790040,2,1,1,648568396643,0,1,0,718795078856,3,2,1,3807628186683,0,2,2,-6318119580080,1,1437590157712,5,2,1,723291365240,0,1,1,7606263800598,7,3,1,4496286384] ++ [0,2,5,2156385236568,3,11409395700897,9,2,1,3604957028770,0,1,1,1842932473538,11,3,1,2886161949914,0,2,9,2156385236568,3,2764398710307,13,3,1,722167293644,0,2,9,8648369205378,5,3372214788,15,4,1,3372214788,0,3,13,2875180315424,11,11531158940504,7,4496286384,18,2]) ++ ([1,647444325047,0,1,2,2248143192,19,3,1,3806504115087,0,2,18,-9477179370120,3,3372214788,23,4,1,3372214788,0,2,19,15212527601196,7,4496286384,27,4,1,2885037878318,0,2,19,3685864947076,11,4496286384,31,5,1,2248143192,0,3,27,14413948675630,23,5620357980,15,5620357980] ++ [45,4,1,1111495015797,0,1,13,-230483211673,47,5,1,392699936941,0,2,45,3593975394280,15,-619810933826,63,6,1,391575865345,0,2,47,6744429576,31,-2335966332918,111,6,1,1124071596,0,1,47,2349455192070,127,7,1,0,0,2,111,7868501172,63,2741031057415]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,111,127],20,127,-10003018631684,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1367363475499,0,6225252568534,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,111,127]⟩] [⟨1,4526423265539,0,10177830406027,[(0, -3159059790040)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,648568396643,0,5506457489678,[(0, 718795078856)],[2,3,7,11,15,18,19,23,27,31,47,63,111,127]⟩] [⟨3,3807628186683,0,11824577069758,[(2, -6318119580080),(1, 1437590157712)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,723291365240,0,2571566605429,[(1, 7606263800598)],[5,7,13,15,23,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4496286384,0,415181368861,[(5, 2156385236568),(3, 11409395700897)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3604957028770,0,11934234603279,[(1, 1842932473538)],[9,11,13,15,27,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2886161949914,0,11941844022981,[(9, 2156385236568),(3, 2764398710307)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,722167293644,0,3285865397901,[(9, 8648369205378),(5, 3372214788)],[13,15,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3372214788,0,410685082477,[(13, 2875180315424),(11, 11531158940504),(7, 4496286384)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,647444325047,0,6146033313553,[(2, 2248143192)],[18,19,23,27,31,63,127]⟩] [⟨11,3806504115087,0,15623212683673,[(18, -9477179370120),(3, 3372214788)],[19,23,27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3372214788,0,410685082477,[(19, 15212527601196),(7, 4496286384)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2885037878318,0,14819013400127,[(19, 3685864947076),(11, 4496286384)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2248143192,0,405064724497,[(27, 14413948675630),(23, 5620357980),(15, 5620357980)],[31,63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1111495015797,0,5951299087522,[(13, -230483211673)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,392699936941,0,2357323693242,[(45, 3593975394280),(15, -619810933826)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,391575865345,0,2741031057415,[(47, 6744429576),(31, -2335966332918)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,1124071596,0,7868501172,[(47, 2349455192070)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 7868501172),(63, 2741031057415)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,111]⟩
def initial : Sparse.Cells := [(19, 40, 38298155934276),(18, 10, 10305672760918),(17, 30, -54317133560812),(16, 10, -13188879159782),(15, 2, -8684185572492),(14, 20, 5523627961570),(13, 6, -65968952734644),(12, 6, -8335639464044),(11, 3, -46079241747100),(10, 1, -9281975409636),(9, 8, -6734156905242),(8, 2, -8223219149146),(7, 3, -30960794687924),(6, 1, -11319145948186),(5, 3, -7907469379684),(4, 1, -5555814621126),(3, 2, -27326831396920),(2, 1, -9284223552828),(1, 1, -13162078421724),(0, 1, -10003018631684)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,13,[]⟩,⟨5,60,[]⟩]
def batchB003 : List Choice := [⟨7,21,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,3,[]⟩,⟨18,1,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R02165

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02165

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02165

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02165

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02165

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02165

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R02165

namespace NOTTKernel.R02165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02165
