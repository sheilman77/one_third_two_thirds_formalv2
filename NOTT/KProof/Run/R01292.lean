import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019422238281,[],[[416506717850300000,0,5,6],[145873320537450000,2,5,6],[145873320537450000000,25,7,20,173],[24277797850000000,1,0],[24277797850000000,1,1],[24277797850000000,1,2],[24277797850000000,1,3],[24277797850000000,1,4],[24277797850000000,1,5],[24277797850000000,1,6],[24277797850000000,1,7]]⟩
def wire : List Int := (([8,4,-24800687646882,18,0,0,0,2936888649029,0,0,1,1,1,2934460869244,0,1,0,2427779785,2,1,1,2934460869244,0,1,0,2427779785,3,2,1,2932033089459,0,2,2,4855559570,1,4855559570,5,2,1,2932033089459,0,1,1,4855559570,7,3,1,2929605309674] ++ [0,2,5,7283339355,3,7283339355,9,2,1,2932033089459,0,1,1,4855559570,11,3,1,2929605309674,0,2,9,7283339355,3,7283339355,13,3,1,2929605309674,0,2,9,7283339355,5,7283339355,15,4,1,2927177529889,0,3,13,9711119140,11,9711119140,7,9711119140,23,4]) ++ ([1,2927177529889,0,1,7,9711119140,31,5,1,2924749750104,0,2,23,12138898925,15,12138898925,55,5,1,7283339355,0,1,23,14599470952670,63,6,1,4855559570,0,2,55,14566678710,31,17519365143204,79,5,1,5842216160853,0,1,15,-10410125976317,95,6,1,5839788381068,0,2] ++ [79,14566678710,31,-13325164607281,127,7,1,2919894190534,0,2,95,20439259333738,63,-20405270416748,255,8,1,0,0,1,127,23359153524272]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,255],18,255,-24800687646882,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2936888649029,0,17592198536754,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,255]⟩] [⟨1,2934460869244,0,17589770756969,[(0, 2427779785)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,255]⟩]) (HAppend.hAppend [⟨2,2934460869244,0,17589770756969,[(0, 2427779785)],[2,3,7,11,15,23,31,55,63,79,95,127,255]⟩] [⟨3,2932033089459,0,17584915197399,[(2, 4855559570),(1, 4855559570)],[3,7,11,15,23,31,55,63,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2932033089459,0,17584915197399,[(1, 4855559570)],[5,7,13,15,23,31,55,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2929605309674,0,17577631858044,[(5, 7283339355),(3, 7283339355)],[7,15,23,31,55,63,79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2932033089459,0,20502381608148,[(1, 4855559570)],[9,11,13,15,31,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2929605309674,0,20495098268793,[(9, 7283339355),(3, 7283339355)],[11,15,31,63,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2929605309674,0,20495098268793,[(9, 7283339355),(5, 7283339355)],[13,15,31,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2927177529889,0,20485387149653,[(13, 9711119140),(11, 9711119140),(7, 9711119140)],[15,31,63,79,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2927177529889,0,17567920738904,[(7, 9711119140)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2924749750104,0,20473248250728,[(23, 12138898925),(15, 12138898925)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,7283339355,0,2968449786234,[(23, 14599470952670)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4855559570,0,2953883107524,[(55, 14566678710),(31, 17519365143204)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5842216160853,0,43812979536720,[(15, -10410125976317)],[79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5839788381068,0,43798412858010,[(79, 14566678710),(31, -13325164607281)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2919894190534,0,23359153524272,[(95, 20439259333738),(63, -20405270416748)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 23359153524272)],[255]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127]⟩
def initial : Sparse.Cells := [(17, 33, 62983582974257),(16, 33, -707868483326719),(15, 19, -700359544304380),(14, 8, -281492286602792),(13, 14, -110181080528889),(12, 3, -30530816689086),(11, 11, -272406980451177),(10, 3, -74329229547096),(9, 8, -198211278792256),(8, 2, -49572241936344),(7, 3, -74358362904516),(6, 1, -24793404307527),(5, 3, -74358362904516),(4, 1, -24793404307527),(3, 2, -49586808615054),(2, 1, -24798259867097),(1, 1, -24798259867097),(0, 1, -24800687646882)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,33,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,25,[]⟩,⟨7,19,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩]
def batchB009 : List Choice := [⟨23,12,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R01292

namespace NOTTKernel.R01292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01292
