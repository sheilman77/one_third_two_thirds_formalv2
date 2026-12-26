import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010823544689,[],[[272609233690600000,4,1,2],[20036778676300000,3,3,4,3],[101918119792200000,2,5,6],[23090851435820000,7,6,7],[136304616845300000000,25,7,20,173],[13529430860000000,1,0],[13529430860000000,1,1],[13529430860000000,1,2],[13529430860000000,1,3],[13529430860000000,1,4],[13529430860000000,1,5],[13529430860000000,1,6],[13529430860000000,1,7]]⟩
def wire : List Int := (([8,4,-19890413254272,26,0,0,0,2935375403717,0,0,1,1,1,3151116186927,0,1,0,-215740783210,2,1,1,9470601599,0,1,0,2925904802118,3,2,1,225211384809,0,2,2,-431481566420,1,5851809604236,5,2,1,6251319171059,0,1,1,-6200405968264,7,3,1,3325414368941] ++ ([0,2,5,8777714406354,3,-9300608952396,9,2,1,2930761252910,0,1,1,440709868034,11,3,1,4856450792,0,2,9,8777714406354,3,661064802051,13,3,1,6030964237042,0,2,9,-9300608952396,5,661064802051,15,4,1,3105059434924,0,3,13,11703619208472,11,-12400811936528,7,881419736068,23,4] ++ [1,3524429212618,0,1,7,-796059374708,31,5,1,3304074278601,0,2,23,1101774670085,15,-995074218385,55,5,1,1484713873688,0,1,23,10198576694650,63,6,1,1264358939671,0,2,55,1322129604102,31,12238292033580,95,6,1,2458075475340,0,1,31,5075992819566,127,7,1,418360136410,0,2])) ++ ([95,14278007372510,63,5921991622827,133,3,1,5832959034649,0,1,5,1255080409230,135,4,1,2907054232531,0,2,133,11703619208472,7,1673440545640,141,4,1,5612604100632,0,2,133,881419736068,13,1673440545640,143,5,1,2686699298514,0,3,141,14629524010590,135,1101774670085,15,2091800682050,151,5,1,3106069076208] ++ ([0,2,135,-995074218385,23,2091800682050,159,6,1,2885714142191,0,3,151,1322129604102,143,-1194089062062,31,2510160818460,183,6,1,1066353737278,0,2,151,12238292033580,55,2510160818460,191,7,1,845998803261,0,3,183,1542484538119,159,14278007372510,63,2928520954870,223,7,1,2039715338930,0,2,159,5921991622827] ++ [95,2928520954870,255,8,1,0,0,3,223,16317722711440,191,6767990426088,127,3346881091280])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,133,135,141,143,151,159,183,191,223,255],26,255,-19890413254272,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2935375403717,0,11266766630523,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,133,135,141,143,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3151116186927,0,14624152999061,[(0, -215740783210)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,133,135,141,143,151,159,183,191,223,255]⟩] [⟨2,9470601599,0,8340861828405,[(0, 2925904802118)],[2,3,7,11,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,225211384809,0,8772343394825,[(2, -431481566420),(1, 5851809604236)],[3,7,11,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6251319171059,0,28771234044505,[(1, -6200405968264)],[5,7,13,15,23,31,55,63,95,127,133,135,141,143,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3325414368941,0,19993519638151,[(5, 8777714406354),(3, -9300608952396)],[7,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2930761252910,0,16888992999128,[(1, 440709868034)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4856450792,0,8111278592774,[(9, 8777714406354),(3, 661064802051)],[11,15,31,63,95,127,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6030964237042,0,32215709737774,[(9, -9300608952396),(5, 661064802051)],[13,15,31,63,95,127,141,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3105059434924,0,20512090529302,[(13, 11703619208472),(11, -12400811936528),(7, 881419736068)],[15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3524429212618,0,20789579012859,[(7, -796059374708)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3304074278601,0,21507164747687,[(23, 1101774670085),(15, -995074218385)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,1484713873688,0,10591002318209,[(23, 10198576694650)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1264358939671,0,9268872714107,[(55, 1322129604102),(31, 12238292033580)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2458075475340,0,17624888463790,[(31, 5075992819566)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,418360136410,0,3346881091280,[(95, 14278007372510),(63, 5921991622827)],[127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5832959034649,0,31257311987874,[(5, 1255080409230)],[133,135,141,143,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2907054232531,0,19553692779402,[(133, 11703619208472),(7, 1673440545640)],[135,143,151,159,183,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,5612604100632,0,34481432747126,[(133, 881419736068),(13, 1673440545640)],[141,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2686699298514,0,19851908736536,[(141, 14629524010590),(135, 1101774670085),(15, 2091800682050)],[143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,3106069076208,0,20548766997787,[(135, -995074218385),(23, 2091800682050)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2885714142191,0,21045997798598,[(151, 1322129604102),(143, -1194089062062),(31, 2510160818460)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,1066353737278,0,8310474964207,[(151, 12238292033580),(55, 2510160818460)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,845998803261,0,6767990426088,[(183, 1542484538119),(159, 14278007372510),(63, 2928520954870)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,2039715338930,0,16317722711440,[(159, 5921991622827),(95, 2928520954870)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 16317722711440),(191, 6767990426088),(127, 3346881091280)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,133,135,141,143,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(25, 126, 131885768859409),(24, 44, -601987428739319),(23, 57, -349205393504082),(22, 10, -90355726920384),(21, 33, -635880138917662),(20, 7, -143981407614646),(19, 15, -261271406710116),(18, 3, -75434727094707),(17, 4, -76107936707128),(16, 1, -25051479596516),(15, 25, -104348689769566),(14, 11, -193746743878518),(13, 14, -150567909708236),(12, 3, -39572845996178),(11, 11, -249582664893744),(10, 3, -70168576080128),(9, 8, -174758819076791),(8, 2, -54611548325539),(7, 3, -41215934610812),(6, 1, -19665444169448),(5, 3, -67780397956004),(4, 1, -26306560005746),(3, 2, -31650334451820),(2, 1, -16964508452154),(1, 1, -20106154037482),(0, 1, -19890413254272)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,21,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01297

namespace NOTTKernel.R01297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01297

namespace NOTTKernel.R01297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01297

namespace NOTTKernel.R01297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01297

namespace NOTTKernel.R01297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01297

namespace NOTTKernel.R01297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01297

namespace NOTTKernel.R01297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01297
