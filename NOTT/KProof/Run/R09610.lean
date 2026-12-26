import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019322472555,[],[[150532487573800000,4,4,5],[212366878106550000,2,6,7],[1615966254104000000000,5,7,8],[26313713080270000000,32,8,100,953,9530,5],[21469413950000000,1,0],[21469413950000000,1,1],[21469413950000000,1,2],[21469413950000000,1,3],[21469413950000000,1,4],[21469413950000000,1,5],[21469413950000000,1,6],[21469413950000000,1,7],[21469413950000000,1,8]]⟩
def wire : List Int := (([9,7,-21791445746122,19,0,0,0,2650693780580,0,0,1,1,0,2648546839185,0,1,0,2146941395,2,1,0,2648546839185,0,1,0,2146941395,3,2,1,2646399897790,0,2,2,4293882790,1,4293882790,5,2,1,2755987548744,0,1,1,-214881419118,7,3,1,2753840607349] ++ [0,2,5,6440824185,3,-322322128677,11,3,1,2644252956395,0,1,3,6440824185,15,4,1,2861281316908,0,2,11,-868113442052,7,-429762838236,21,3,1,1138928080658,0,1,5,4851178404258,23,4,1,1136781139263,0,2,21,8587765580,7,6468237872344,31,5,1,2860188102926,0,2]) ++ ([23,-8617034818315,15,5466069910,47,5,1,4254871600298,0,1,15,-6967951416950,63,6,1,4253778386316,0,2,47,6559283892,31,-8361541700340,111,6,1,5387096772,0,1,47,25496907021156,127,7,1,4293882790,0,2,111,7652497874,63,29746391524682,159,6,1,3873446215454,0,1,31,-6079548675168] ++ [191,7,1,5267036498844,0,2,159,-9755131983730,63,-7092806787696,255,8,1,1017551995318,0,2,191,33995876028208,127,-8106064900224,511,9,1,0,0,1,255,9157967957862]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,511],19,511,-21791445746122,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2650693780580,0,18466749755780,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,511]⟩] [⟨1,2648546839185,0,18464602814385,[(0, 2146941395)],[1,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,511]⟩]) (HAppend.hAppend [⟨2,2648546839185,0,18731132424641,[(0, 2146941395)],[2,3,7,11,15,23,31,47,63,111,127,159,191,255,511]⟩] [⟨3,2646399897790,0,18726838541851,[(2, 4293882790),(1, 4293882790)],[3,7,11,15,23,31,47,63,111,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2755987548744,0,18679484233503,[(1, -214881419118)],[5,7,15,21,23,31,47,63,111,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2753840607349,0,19158748321482,[(5, 6440824185),(3, -322322128677)],[7,15,23,31,47,63,111,127,159,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2644252956395,0,18720397717666,[(3, 6440824185)],[11,15,31,47,63,111,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2861281316908,0,19588511159718,[(11, -868113442052),(7, -429762838236)],[15,31,47,63,111,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1138928080658,0,13828305829245,[(5, 4851178404258)],[21,23,31,63,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1136781139263,0,13819718063665,[(21, 8587765580),(7, 6468237872344)],[23,31,63,127,159,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2860188102926,0,22436752881980,[(23, -8617034818315),(15, 5466069910)],[31,63,127,159,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,4254871600298,0,26556462576668,[(15, -6967951416950)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4253778386316,0,30798294582320,[(47, 6559283892),(31, -8361541700340)],[63,127,191,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,5387096772,0,1059555555512,[(47, 25496907021156)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4293882790,0,1051903057638,[(111, 7652497874),(63, 29746391524682)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,3873446215454,0,33398712002340,[(31, -6079548675168)],[159,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5267036498844,0,43153843986070,[(159, -9755131983730),(63, -7092806787696)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,1017551995318,0,9157967957862,[(191, 33995876028208),(127, -8106064900224)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 9157967957862)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,159,191,255]⟩
def initial : Sparse.Cells := [(18, 42, 87775067580211),(17, 42, -296859586649993),(16, 23, -887043173934934),(15, 9, -265903878033289),(14, 19, -37706328259587),(13, 5, -20150259074174),(12, 14, -434043813020331),(11, 5, -147634794179954),(10, 9, -211187939956777),(9, 4, -63952093937863),(8, 1, -17153001819587),(7, 5, -112795037095204),(6, 2, -43557128195504),(5, 3, -66212393500888),(4, 1, -22004180223845),(3, 2, -43570009843874),(2, 1, -21789298804727),(1, 1, -21789298804727),(0, 1, -21791445746122)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09610

namespace NOTTKernel.R09610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09610

namespace NOTTKernel.R09610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09610

namespace NOTTKernel.R09610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09610

namespace NOTTKernel.R09610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09610

namespace NOTTKernel.R09610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09610

namespace NOTTKernel.R09610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09610
