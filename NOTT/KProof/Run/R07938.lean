import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043267840002,[],[[50000000000000000,7,6,7],[250000000000000000000,26,8,20,177],[48075377780000000,1,0],[48075377780000000,1,1],[48075377780000000,1,2],[48075377780000000,1,3],[48075377780000000,1,4],[48075377780000000,1,5],[48075377780000000,1,6],[48075377780000000,1,7],[48075377780000000,1,8]]⟩
def wire : List Int := (([9,1,-42859433472456,17,0,0,0,5043267840002,0,0,1,1,1,5038460302224,0,1,0,4807537778,2,1,1,5038460302224,0,1,0,4807537778,3,2,1,5033652764446,0,2,2,9615075556,1,9615075556,5,2,1,5033652764446,0,1,1,9615075556,7,3,1,5028845226668] ++ [0,2,5,14422613334,3,14422613334,15,4,1,5024037688890,0,1,7,19230151112,31,5,1,6261980151112,0,1,15,-6189712311110,47,5,1,5019230151112,0,1,15,24037688890,63,6,1,6257172613334,0,2,47,-7427654773332,31,28845226668,95,6,1,14422613334,0,1,31,37485345226668]) ++ ([127,7,1,9615075556,0,2,95,33652764446,63,43732902764446,159,6,1,11257172613334,0,1,31,-29971154773332,191,7,1,11252365075556,0,2,159,33652764446,63,-34966347235554,223,7,1,5009615075556,0,2,159,43732902764446,95,-34966347235554,255,8,1,5004807537778,0,3,223,38460302224,191,49980460302224] ++ [127,-39961539697776,511,9,1,0,0,1,255,45043267840002]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,511],17,511,-42859433472456,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5043267840002,0,36459089200010,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨1,5038460302224,0,36454281662232,[(0, 4807537778)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,511]⟩] [⟨2,5038460302224,0,36454281662232,[(0, 4807537778)],[2,3,7,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5033652764446,0,36444666586676,[(2, 9615075556),(1, 9615075556)],[3,7,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5033652764446,0,36444666586676,[(1, 9615075556)],[5,7,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5028845226668,0,36430243973342,[(5, 14422613334),(3, 14422613334)],[7,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5024037688890,0,36411013822230,[(7, 19230151112)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6261980151112,0,42600726133340,[(15, -6189712311110)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,5019230151112,0,41386976133340,[(15, 24037688890)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6257172613334,0,48814630906672,[(47, -7427654773332),(31, 28845226668)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,14422613334,0,5115380906672,[(31, 37485345226668)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,9615075556,0,5081728142226,[(95, 33652764446),(63, 43732902764446)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,11257172613334,0,88814630906672,[(31, -29971154773332)],[159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,11252365075556,0,95023728142226,[(159, 33652764446),(63, -34966347235554)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5009615075556,0,45081728142226,[(159, 43732902764446),(95, -34966347235554)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5004807537778,0,45043267840002,[(223, 38460302224),(191, 49980460302224),(127, -39961539697776)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 45043267840002)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(16, 24, 112489487461296),(15, 24, -968548940698752),(14, 6, -245164184488032),(13, 9, -744175401732048),(12, 3, -236916675537354),(11, 9, -69610401732048),(10, 3, -34547175537354),(9, 6, -297561601074708),(8, 3, -128361961217358),(7, 3, -147003211217358),(6, 3, -128434074284028),(5, 3, -128491764737364),(4, 1, -42845010859122),(3, 2, -85690021718244),(2, 1, -42854625934678),(1, 1, -42854625934678),(0, 1, -42859433472456)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07938

namespace NOTTKernel.R07938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07938

namespace NOTTKernel.R07938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07938

namespace NOTTKernel.R07938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07938

namespace NOTTKernel.R07938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07938

namespace NOTTKernel.R07938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07938

namespace NOTTKernel.R07938
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07938
