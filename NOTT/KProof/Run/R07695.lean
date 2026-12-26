import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07695
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085815499000,[],[[50000000000000000,7,5,6],[2500000000000000000000,5,6,7],[125000000000000000000,25,7,20,173],[107269373750000000,1,0],[107269373750000000,1,1],[107269373750000000,1,2],[107269373750000000,1,3],[107269373750000000,1,4],[107269373750000000,1,5],[107269373750000000,1,6],[107269373750000000,1,7]]⟩
def wire : List Int := (([8,1,-19420628834226,19,0,0,0,2585815499000,0,0,1,1,1,2575088561625,0,1,0,10726937375,2,1,1,2575088561625,0,1,0,10726937375,3,2,1,2564361624250,0,2,2,21453874750,1,21453874750,5,2,1,2564361624250,0,1,1,21453874750,7,3,1,6296384686875] ++ [0,2,5,-11196069187875,3,-11196069187875,15,4,1,6285657749500,0,1,7,42907749500,23,4,1,6285657749500,0,1,7,42907749500,31,5,1,6274930812125,0,2,23,53634686875,15,53634686875,47,5,1,32180812125,0,1,15,31267384686875,63,6,1,21453874750,0,2,47,64361624250]) ++ ([31,37520861624250,71,4,1,6285657749500,0,1,7,42907749500,79,5,1,6274930812125,0,2,71,53634686875,15,53634686875,87,5,1,6274930812125,0,2,71,53634686875,23,53634686875,95,6,1,6264203874750,0,3,87,64361624250,79,64361624250,31,64361624250,111,6,1,21453874750,0,2] ++ [79,37520861624250,47,64361624250,127,7,1,10726937375,0,3,111,75088561625,95,43774338561625,63,75088561625,239,7,1,10726937375,0,1,111,75088561625,255,8,1,0,0,2,239,85815499000,127,85815499000]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,239,255],19,255,-19420628834226,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2585815499000,0,20371669745500,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨1,2575088561625,0,20360942808125,[(0, 10726937375)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2575088561625,0,20360942808125,[(0, 10726937375)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨3,2564361624250,0,20339488933375,[(2, 21453874750),(1, 21453874750)],[3,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2564361624250,0,20339488933375,[(1, 21453874750)],[5,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6296384686875,0,31535558121250,[(5, -11196069187875),(3, -11196069187875)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6285657749500,0,31492650371750,[(7, 42907749500)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6285657749500,0,37735400371750,[(7, 42907749500)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6274930812125,0,37681765684875,[(23, 53634686875),(15, 53634686875)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,32180812125,0,225265684875,[(15, 31267384686875)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,21453874750,0,160904060625,[(47, 64361624250),(31, 37520861624250)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6285657749500,0,37735400371750,[(7, 42907749500)],[71,79,87,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6274930812125,0,37681765684875,[(71, 53634686875),(15, 53634686875)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6274930812125,0,43924515684875,[(71, 53634686875),(23, 53634686875)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6264203874750,0,43860154060625,[(87, 64361624250),(79, 64361624250),(31, 64361624250)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,21453874750,0,160904060625,[(79, 37520861624250),(47, 64361624250)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,10726937375,0,85815499000,[(111, 75088561625),(95, 43774338561625),(63, 75088561625)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨17,10726937375,0,85815499000,[(111, 75088561625)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 85815499000),(127, 85815499000)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(18, 45, 379905341007330),(17, 9, 45243528710466),(16, 36, 330800114841864),(15, 9, 44567731655841),(14, 18, -547625036688318),(13, 6, -182927848641606),(12, 6, -182927848641606),(11, 3, -91624828381428),(10, 9, 44567731655841),(9, 3, 2177325679197),(8, 6, -182927848641606),(7, 3, -91624828381428),(6, 3, -91624828381428),(5, 3, -91753551629928),(4, 1, -19388448022101),(3, 2, -38776896044202),(2, 1, -19409901896851),(1, 1, -19409901896851),(0, 1, -19420628834226)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07695

namespace NOTTKernel.R07695
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07695

namespace NOTTKernel.R07695
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07695

namespace NOTTKernel.R07695
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07695

namespace NOTTKernel.R07695
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07695

namespace NOTTKernel.R07695
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07695

namespace NOTTKernel.R07695
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07695
