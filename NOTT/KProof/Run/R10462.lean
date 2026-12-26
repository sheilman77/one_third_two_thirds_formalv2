import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036472490289,[],[[36727749554790000,7,6,7],[30770177543920000,7,7,8],[16251036450645000000,32,8,200,1849,9245,3],[40524989210000000,1,0],[40524989210000000,1,1],[40524989210000000,1,2],[40524989210000000,1,3],[40524989210000000,1,4],[40524989210000000,1,5],[40524989210000000,1,6],[40524989210000000,1,7],[40524989210000000,1,8]]⟩
def wire : List Int := (([9,7,-28031438004224,21,0,0,0,3286679780416,0,0,1,1,0,3282627281495,0,1,0,4052498921,2,1,0,3282627281495,0,1,0,4052498921,3,2,1,3278574782574,0,2,2,8104997842,1,8104997842,5,2,1,3278574782574,0,1,1,8104997842,7,3,1,3274522283653] ++ [0,2,5,12157496763,3,12157496763,15,4,1,3270469784732,0,1,7,16209995684,23,4,1,3270469784732,0,1,7,16209995684,31,5,1,4944078263851,0,2,23,-8368042395595,15,-8368042395595,47,5,1,3266417285811,0,1,15,20262494605,63,6,1,4940025764930,0,2,47,-10041650874714]) ++ ([31,24314993526,127,7,1,350330095346,0,1,63,32127869687088,159,6,1,4770990203163,0,1,31,1038528364128,191,7,1,4766937704242,0,2,159,28367492447,63,1211616424816,255,8,1,177242034658,0,2,191,36717565356672,127,1384704485504,287,6,1,4766836229193,0,1,31,1063452207948,319,7] ++ ([1,4762783730272,0,2,287,28367492447,63,1240694242606,383,8,1,173088060688,0,2,319,36717565356672,127,1417936277264,415,7,1,4593748168505,0,2,287,1211616424816,159,1240694242606,447,8,1,4589695669584,0,3,415,32419991368,319,1384704485504,191,1417936277264,511,9,1,0,0,3,447,41307261026256] ++ [383,1557792546192,255,1595178311922])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511],21,511,-28031438004224,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3286679780416,0,25122735119645,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] [⟨1,3282627281495,0,25118682620724,[(0, 4052498921)],[1,3,5,7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3282627281495,0,25118682620724,[(0, 4052498921)],[2,3,7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] [⟨3,3278574782574,0,25110577622882,[(2, 8104997842),(1, 8104997842)],[3,7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3278574782574,0,25110577622882,[(1, 8104997842)],[5,7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3274522283653,0,25098420126119,[(5, 12157496763),(3, 12157496763)],[7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3270469784732,0,25082210130435,[(7, 16209995684)],[15,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3270469784732,0,26759871108475,[(7, 16209995684)],[23,31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4944078263851,0,35127913504070,[(23, -8368042395595),(15, -8368042395595)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3266417285811,0,25061947635830,[(15, 20262494605)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4940025764930,0,35103598510544,[(47, -10041650874714),(31, 24314993526)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,350330095346,0,2975728823456,[(63, 32127869687088)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,4770990203163,0,38341111161041,[(31, 1038528364128)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4766937704242,0,38312743668594,[(159, 28367492447),(63, 1211616424816)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,177242034658,0,1595178311922,[(191, 36717565356672),(127, 1384704485504)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4766836229193,0,38303725395311,[(31, 1063452207948)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4762783730272,0,38275357902864,[(287, 28367492447),(63, 1240694242606)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,173088060688,0,1557792546192,[(319, 36717565356672),(127, 1417936277264)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4593748168505,0,41339681017624,[(287, 1211616424816),(159, 1240694242606)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4589695669584,0,41307261026256,[(415, 32419991368),(319, 1384704485504),(191, 1417936277264)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 41307261026256),(383, 1557792546192),(255, 1595178311922)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(20, 90, 354238348193178),(19, 42, -1431926935106808),(18, 12, -408981717490320),(17, 24, -11850325424316),(16, 15, -532481312765697),(15, 6, -211773019215966),(14, 24, -12560654973186),(13, 15, -532892556188727),(12, 6, -211922562278886),(11, 9, -42893919504075),(10, 9, -332044746687867),(9, 3, -83911951561227),(8, 6, -218153732463654),(7, 3, -83972739045042),(6, 3, -83972739045042),(5, 3, -84021369032094),(4, 1, -28019280507461),(3, 2, -56038561014922),(2, 1, -28027385505303),(1, 1, -28027385505303),(0, 1, -28031438004224)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10462

namespace NOTTKernel.R10462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10462

namespace NOTTKernel.R10462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10462

namespace NOTTKernel.R10462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10462

namespace NOTTKernel.R10462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10462

namespace NOTTKernel.R10462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10462

namespace NOTTKernel.R10462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10462
