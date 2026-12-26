import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008618238243,[],[[34161906120290000,7,6,7],[340834993912300000,4,7,8],[15877297244240000000,32,8,200,1849,9245,3],[9575820270000000,1,0],[9575820270000000,1,1],[9575820270000000,1,2],[9575820270000000,1,3],[9575820270000000,1,4],[9575820270000000,1,5],[9575820270000000,1,6],[9575820270000000,1,7],[9575820270000000,1,8]]⟩
def wire : List Int := (([9,7,-26236730911626,19,0,0,0,3184077687089,0,0,1,1,0,3183120105062,0,1,0,957582027,2,1,0,3183120105062,0,1,0,957582027,3,2,1,3182162523035,0,2,2,1915164054,1,1915164054,5,2,1,3182162523035,0,1,1,1915164054,7,3,1,3181204941008] ++ [0,2,5,2872746081,3,2872746081,15,4,1,4277469411169,0,1,7,-4385057880644,23,4,1,3180247358981,0,1,7,3830328108,31,5,1,4276511829142,0,2,23,-5481322350805,15,4787910135,47,5,1,4276511829142,0,1,15,4787910135,63,6,1,4275554247115,0,2,47,5745492162]) ++ ([31,5745492162,127,7,1,257439752009,0,1,63,28126801465742,143,5,1,4036224626480,0,1,15,1206223923445,159,6,1,4035267044453,0,2,143,5745492162,31,1447468708134,175,6,1,4035267044453,0,2,143,5745492162,47,1447468708134,191,7,1,4034309462426,0,3,175,6703074189,159,6703074189] ++ [63,1688713492823,255,8,1,16194967320,0,2,191,32144915960848,127,1929958277512,383,8,1,241244784689,0,1,127,129559738560,511,9,1,0,0,2,383,2171203062201,255,145754705880]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,383,511],19,511,-26236730911626,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3184077687089,0,24736513410761,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,383,511]⟩] [⟨1,3183120105062,0,24735555828734,[(0, 957582027)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,3183120105062,0,24735555828734,[(0, 957582027)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,383,511]⟩] [⟨3,3182162523035,0,24733640664680,[(2, 1915164054),(1, 1915164054)],[3,7,15,23,31,47,63,127,143,159,175,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3182162523035,0,24733640664680,[(1, 1915164054)],[5,7,15,23,31,47,63,127,143,159,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3181204941008,0,24730767918599,[(5, 2872746081),(3, 2872746081)],[7,15,23,31,47,63,127,143,159,175,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4277469411169,0,30213047851431,[(7, -4385057880644)],[15,31,47,63,127,143,159,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3180247358981,0,24726937590491,[(7, 3830328108)],[23,31,63,127,159,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4276511829142,0,30208259941296,[(23, -5481322350805),(15, 4787910135)],[31,63,127,159,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4276511829142,0,30208259941296,[(15, 4787910135)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4275554247115,0,30202514449134,[(47, 5745492162),(31, 5745492162)],[63,127,191,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,257439752009,0,2075712983392,[(63, 28126801465742)],[127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4036224626480,0,32303119233079,[(15, 1206223923445)],[143,159,175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4035267044453,0,32297373740917,[(143, 5745492162),(31, 1447468708134)],[159,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4035267044453,0,32297373740917,[(143, 5745492162),(47, 1447468708134)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,4034309462426,0,32290670666728,[(175, 6703074189),(159, 6703074189),(63, 1688713492823)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,16194967320,0,145754705880,[(191, 32144915960848),(127, 1929958277512)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,241244784689,0,2171203062201,[(127, 129559738560)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 2171203062201),(255, 145754705880)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,383]⟩
def initial : Sparse.Cells := [(18, 42, 57531816679737),(17, 9, -24434004398145),(16, 33, 57615088224033),(15, 24, -705632477288742),(14, 6, -175703581699020),(13, 9, -266486607901101),(12, 3, -88229458129989),(11, 9, -25600042045185),(10, 9, -278741255236863),(9, 3, -91833766169919),(8, 6, -186959198496402),(7, 3, -78681465274068),(6, 3, -91848129900324),(5, 3, -78692956258392),(4, 1, -26233858165545),(3, 2, -52467716331090),(2, 1, -26235773329599),(1, 1, -26235773329599),(0, 1, -26236730911626)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,5,[1,4]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,2,[1]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10450

namespace NOTTKernel.R10450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10450

namespace NOTTKernel.R10450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10450

namespace NOTTKernel.R10450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10450

namespace NOTTKernel.R10450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10450

namespace NOTTKernel.R10450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10450

namespace NOTTKernel.R10450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10450
