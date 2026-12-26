import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,13,21],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001177668199,[],[[398278658567000000,0,1,2],[521112025058300000,0,2,3],[34521758922600000,0,5,6],[3404369480230000000,1,5],[1207751031270000000,1,6],[1682383140000000,1,0],[1682383140000000,1,1],[1682383140000000,1,2],[1682383140000000,1,3],[1682383140000000,1,4]]⟩
def wire : List Int := (([7,6,-6702169225620,24,0,0,0,462053242720,0,0,1,1,0,461885004406,0,1,0,168238314,2,1,1,461885004406,0,1,0,168238314,3,2,1,461716766092,0,2,2,336476628,1,336476628,5,2,1,461716766092,0,1,1,3983123062298,7,3,1,461548527778] ++ [0,2,5,504714942,3,504714942,9,2,1,461716766092,0,1,1,5211456727211,11,3,1,461548527778,0,2,9,504714942,3,5211624965525,13,3,1,461548527778,0,2,9,3983291300612,5,504714942,15,4,1,461380289464,0,3,13,672953256,11,672953256,7,672953256,21,3]) ++ ([1,461548527778,0,1,5,504714942,23,4,1,461380289464,0,2,21,672953256,7,672953256,29,4,1,461380289464,0,2,21,672953256,13,672953256,31,5,1,461212051150,0,3,29,841191570,23,841191570,15,841191570,45,4,1,121111579755,0,1,13,1361747792092,47,5] ++ ([1,120943341441,0,2,45,841191570,15,1702184740115,61,5,1,120943341441,0,2,45,841191570,29,1702184740115,63,6,1,120775103127,0,3,61,1009429884,47,1009429884,31,2042621688138,85,4,1,340773424651,0,1,21,828318001734,87,5,1,340605186337,0,2,85,841191570,23,949093104861] ++ [93,5,1,340605186337,0,2,85,841191570,29,949093104861,95,6,1,340436948023,0,3,93,1009429884,87,1009429884,31,1069868207988,125,6,1,168238314,0,2,93,2042621688138,61,724650618762,127,7,1,0,0,3,125,1177668198,95,2383058636161,63,845425721889])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,85,87,93,95,125,127],24,127,-6702169225620,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,462053242720,0,2550302275028,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,85,87,93,95,125,127]⟩] [⟨1,461885004406,0,2550134036714,[(0, 168238314)],[1,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,85,87,93,95,125,127]⟩]) (HAppend.hAppend [⟨2,461885004406,0,2550134036714,[(0, 168238314)],[2,3,7,11,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend [⟨3,461716766092,0,2549797560086,[(2, 336476628),(1, 336476628)],[3,7,11,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,461716766092,0,2088921985564,[(1, 3983123062298)],[5,7,13,15,21,23,29,31,45,47,61,63,85,87,93,95,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,461548527778,0,2549292845144,[(5, 504714942),(3, 504714942)],[7,15,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,461716766092,0,2549797560086,[(1, 5211456727211)],[9,11,13,15,29,31,45,47,61,63,93,95,125,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,461548527778,0,2549292845144,[(9, 504714942),(3, 5211624965525)],[11,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,461548527778,0,2088417270622,[(9, 3983291300612),(5, 504714942)],[13,15,29,31,45,47,61,63,93,95,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,461380289464,0,2548619891888,[(13, 672953256),(11, 672953256),(7, 672953256)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,461548527778,0,2428685980331,[(5, 504714942)],[21,23,29,31,61,63,85,87,93,95,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,461380289464,0,2888888601597,[(21, 672953256),(7, 672953256)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,461380289464,0,2428013027075,[(21, 672953256),(13, 672953256)],[29,31,61,63,93,95,125,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,461212051150,0,2888047410027,[(29, 841191570),(23, 841191570),(15, 841191570)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,121111579755,0,726669478530,[(13, 1361747792092)],[45,47,61,63,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,120943341441,0,846435151773,[(45, 841191570),(15, 1702184740115)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,120943341441,0,725828286960,[(45, 841191570),(29, 1702184740115)],[61,63,125,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,120775103127,0,845425721889,[(61, 1009429884),(47, 1009429884),(31, 2042621688138)],[63,127]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,340773424651,0,2044640547906,[(21, 828318001734)],[85,87,93,95,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,340605186337,0,2384068066045,[(85, 841191570),(23, 949093104861)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,340605186337,0,2043799356336,[(85, 841191570),(29, 949093104861)],[93,95,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,340436948023,0,2383058636161,[(93, 1009429884),(87, 1009429884),(31, 1069868207988)],[95,127]⟩] (List.replicate 29 (default : Site)))) (HAppend.hAppend [⟨22,168238314,0,1177668198,[(93, 2042621688138),(61, 724650618762)],[125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,0,0,0,[(125, 1177668198),(95, 2383058636161),(63, 845425721889)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,85,87,93,95,125]⟩
def initial : Sparse.Cells := [(23, 63, 39655691387827),(22, 9, 14473950122609),(21, 24, -45432813854523),(20, 4, -1983915222026),(19, 5, -16929215795898),(18, 1, -1890055208332),(17, 30, -11952222818575),(16, 5, 4664125498273),(15, 10, -4694024261803),(14, 2, 2497869414635),(13, 15, -42576790825375),(12, 3, -2941980519847),(11, 4, -18836374198580),(10, 1, -2718373210066),(9, 8, -20811053980498),(8, 2, -225626169549),(7, 3, -4470118635459),(6, 1, -1490544260095),(5, 3, -16120692801538),(4, 1, -2718877925008),(3, 2, -13403329021356),(2, 1, -6702000987306),(1, 1, -6702000987306),(0, 1, -6702169225620)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[45]⟩]
def batchB001 : List Choice := [⟨3,32,[]⟩,⟨5,6,[]⟩,⟨7,12,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R03567

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03567

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03567

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03567

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03567

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03567

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R03567

namespace NOTTKernel.R03567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,13,21],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03567
