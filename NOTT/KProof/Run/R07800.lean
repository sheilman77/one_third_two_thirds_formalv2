import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047607691401,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[52897434890000000,1,0],[52897434890000000,1,1],[52897434890000000,1,2],[52897434890000000,1,3],[52897434890000000,1,4],[52897434890000000,1,5],[52897434890000000,1,6],[52897434890000000,1,7],[52897434890000000,1,8]]⟩
def wire : List Int := (([9,1,-41229534927358,18,0,0,0,5047607691401,0,0,1,1,1,5042317947912,0,1,0,5289743489,2,1,1,5042317947912,0,1,0,5289743489,3,2,1,5037028204423,0,2,2,10579486978,1,10579486978,5,2,1,5037028204423,0,1,1,10579486978,7,3,1,5031738460934] ++ [0,2,5,15869230467,3,15869230467,15,4,1,5026448717445,0,1,7,21158973956,23,4,1,5026448717445,0,1,7,21158973956,31,5,1,5021158973956,0,2,23,26448717445,15,26448717445,47,5,1,5021158973956,0,1,15,26448717445,63,6,1,5015869230467,0,2,47,31738460934]) ++ ([31,31738460934,95,6,1,15869230467,0,1,31,30031738460934,127,7,1,10579486978,0,2,95,37028204423,63,35037028204423,175,6,1,10015869230467,0,1,47,-29968261539066,191,7,1,10010579486978,0,2,175,37028204423,63,-34962971795577,255,8,1,5005289743489,0,2,191,40042317947912,127,-39957682052088] ++ [447,8,1,5005289743489,0,1,191,40042317947912,511,9,1,0,0,2,447,45047607691401,255,45047607691401]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,447,511],18,511,-41229534927358,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5047607691401,0,35238038457005,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨1,5042317947912,0,35232748713516,[(0, 5289743489)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5042317947912,0,35232748713516,[(0, 5289743489)],[2,3,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨3,5037028204423,0,35222169226538,[(2, 10579486978),(1, 10579486978)],[3,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5037028204423,0,35222169226538,[(1, 10579486978)],[5,7,15,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5031738460934,0,35206299996071,[(5, 15869230467),(3, 15869230467)],[7,15,23,31,47,63,95,127,175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5026448717445,0,35185141022115,[(7, 21158973956)],[15,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5026448717445,0,35185141022115,[(7, 21158973956)],[23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5021158973956,0,35158692304670,[(23, 26448717445),(15, 26448717445)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5021158973956,0,40158692304670,[(15, 26448717445)],[47,63,127,175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5015869230467,0,40126953843736,[(47, 31738460934),(31, 31738460934)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,15869230467,0,5126953843736,[(31, 30031738460934)],[95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,10579486978,0,5089925639313,[(95, 37028204423),(63, 35037028204423)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,10015869230467,0,85126953843736,[(47, -29968261539066)],[175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,10010579486978,0,85089925639313,[(175, 37028204423),(63, -34962971795577)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,5005289743489,0,45047607691401,[(191, 40042317947912),(127, -39957682052088)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,5005289743489,0,45047607691401,[(191, 40042317947912)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 45047607691401),(255, 45047607691401)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(17, 39, 201331637656233),(16, 12, -417469249941048),(15, 27, -1138055812367358),(14, 12, -897977065315992),(13, 3, -213355350942267),(12, 15, -121221331644990),(11, 6, -66710701884534),(10, 9, -370066052826801),(9, 3, -123450566325069),(8, 6, -246901132650138),(7, 3, -123529912477404),(6, 3, -123529912477404),(5, 3, -123593389399272),(4, 1, -41213665696891),(3, 2, -82427331393782),(2, 1, -41224245183869),(1, 1, -41224245183869),(0, 1, -41229534927358)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,5,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07800

namespace NOTTKernel.R07800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07800

namespace NOTTKernel.R07800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07800

namespace NOTTKernel.R07800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07800

namespace NOTTKernel.R07800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07800

namespace NOTTKernel.R07800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07800

namespace NOTTKernel.R07800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07800
