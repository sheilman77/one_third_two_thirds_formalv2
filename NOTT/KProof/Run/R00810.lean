import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020032742597,[],[[102026619060300000,4,1,2],[188205202165000000,4,4,5],[28120234414660000,7,5,6],[265296226844200000,6,6],[1632696077839000,13,1,3,6],[28618203710000000,1,0],[28618203710000000,1,1],[28618203710000000,1,2],[28618203710000000,1,3],[28618203710000000,1,4],[28618203710000000,1,5],[28618203710000000,1,6]]⟩
def wire : List Int := (([7,3,-18302551009410,30,0,0,0,2747270389710,0,0,1,1,1,3764337865357,0,1,0,-1017067475647,2,1,1,17170922222,0,1,0,2730099467488,3,2,1,1034238397869,0,2,2,-2034134951294,1,5460198934976,5,2,1,4844480244091,0,1,1,-2160284757468,7,3,1,2114380776603] ++ ([0,2,5,8190298402464,3,-3240427136202,9,2,1,5394172122825,0,1,1,-3259668514936,11,3,1,2664072655337,0,2,9,8190298402464,3,-4889502772404,13,3,1,6474314501559,0,2,9,-3240427136202,5,-4889502772404,15,4,1,3881228421248,0,3,13,10372344321244,11,-4868623063644,7,-7067390578580,21,3] ++ [1,2822553014894,0,1,5,6065781687591,23,4,1,92453547406,0,2,21,10920397869952,7,8087708916788,29,4,1,4452387272362,0,2,21,-6519337029872,13,8087708916788,31,5,1,1859301192051,0,3,29,12965430401555,23,-8834238223225,15,10109636145985,47,5,1,2112453367509,0,1,15,8843875268695,63,6])) ++ (([1,90526138312,0,2,47,12131563375182,31,10612650322434,65,2,1,3673811727045,0,1,1,181052276624,67,3,1,943712259557,0,2,65,8190298402464,3,271578414936,69,3,1,4753954105779,0,2,65,-3240427136202,5,271578414936,71,4,1,2023854638291,0,3,69,10920397869952,67,-4320569514936,7,362104553248] ++ [73,3,1,5303645984513,0,2,65,-4889502772404,9,271578414936,75,4,1,2573546517025,0,3,73,10920397869952,67,-6519337029872,11,362104553248,77,4,1,6383788363247,0,3,73,-4320569514936,69,-6519337029872,13,362104553248,79,5,1,3790702282936,0,4,77,12965430401555,75,-6085778829555,71,-8834238223225,15,452630691560]) ++ ([85,4,1,2732026876582,0,2,69,8087708916788,21,362104553248,87,5,1,1927409094,0,3,85,13650497337440,71,10109636145985,23,452630691560,93,5,1,4361861134050,0,3,85,-8149171287340,77,10109636145985,29,452630691560,95,6,1,1768775053739,0,4,93,15558516481866,87,-10601085867870,79,12131563375182,31,543156829872] ++ [111,6,1,2021927229197,0,2,79,10612650322434,47,543156829872,127,7,1,0,0,3,111,14153490604379,95,12381425376173,63,633682968184])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,65,67,69,71,73,75,77,79,85,87,93,95,111,127],30,127,-18302551009410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2747270389710,0,7776216496643,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,65,67,69,71,73,75,77,79,85,87,93,95,111,127]⟩] (HAppend.hAppend [⟨1,3764337865357,0,12540450915425,[(0, -1017067475647)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,65,67,69,71,73,75,77,79,85,87,93,95,111,127]⟩] [⟨2,17170922222,0,5046117029155,[(0, 2730099467488)],[2,3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1034238397869,0,7080251980449,[(2, -2034134951294),(1, 5460198934976)],[3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4844480244091,0,18510977519115,[(1, -2160284757468)],[5,7,13,15,21,23,29,31,47,63,69,71,77,79,85,87,93,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2114380776603,0,10320679116651,[(5, 8190298402464),(3, -3240427136202)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5394172122825,0,24677644775423,[(1, -3259668514936)],[9,11,13,15,29,31,47,63,73,75,77,79,93,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2664072655337,0,16487346372959,[(9, 8190298402464),(3, -4889502772404)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6474314501559,0,31728313757847,[(9, -3240427136202),(5, -4889502772404)],[13,15,29,31,47,63,77,79,93,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3881228421248,0,21355969436603,[(13, 10372344321244),(11, -4868623063644),(7, -7067390578580)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2822553014894,0,13153368069815,[(5, 6065781687591)],[21,23,29,31,63,85,87,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,92453547406,0,2232970199863,[(21, 10920397869952),(7, 8087708916788)],[23,31,63,87,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4452387272362,0,24211763692173,[(21, -6519337029872),(13, 8087708916788)],[29,31,63,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1859301192051,0,11246333290618,[(29, 12965430401555),(23, -8834238223225),(15, 10109636145985)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2112453367509,0,12765246343366,[(15, 8843875268695)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,90526138312,0,633682968184,[(47, 12131563375182),(31, 10612650322434)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3673811727045,0,15759704541816,[(1, 181052276624)],[65,67,69,71,73,75,77,79,85,87,93,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,943712259557,0,7569406139352,[(65, 8190298402464),(3, 271578414936)],[67,71,75,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,4753954105779,0,22810373524240,[(65, -3240427136202),(5, 271578414936)],[69,71,77,79,85,87,93,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2023854638291,0,11889975654288,[(69, 10920397869952),(67, -4320569514936),(7, 362104553248)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,5303645984513,0,29347607791752,[(65, -4889502772404),(9, 271578414936)],[73,75,77,79,93,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2573546517025,0,18427209921800,[(73, 10920397869952),(67, -6519337029872),(11, 362104553248)],[75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,6383788363247,0,37478419152910,[(73, -4320569514936),(69, -6519337029872),(13, 362104553248)],[77,79,93,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,3790702282936,0,24512988751355,[(77, 12965430401555),(75, -6085778829555),(71, -8834238223225),(15, 452630691560)],[79,95,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2732026876582,0,15430836845743,[(69, 8087708916788),(21, 362104553248)],[85,87,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,1927409094,0,1780339508303,[(85, 13650497337440),(71, 10109636145985),(23, 452630691560)],[87,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4361861134050,0,27939941858039,[(85, -8149171287340),(77, 10109636145985),(29, 452630691560)],[93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,1768775053739,0,12381425376173,[(93, 15558516481866),(87, -10601085867870),(79, 12131563375182),(31, 543156829872)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2021927229197,0,14153490604379,[(79, 10612650322434),(47, 543156829872)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(111, 14153490604379),(95, 12381425376173),(63, 633682968184)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,65,67,69,71,73,75,77,79,85,87,93,95,111]⟩
def initial : Sparse.Cells := [(29, 133, 270062627933914),(28, 38, -422985733398074),(27, 72, -724591209908131),(26, 12, -225910703026480),(25, 15, -77021374976814),(24, 3, -42463917340334),(23, 30, -642338562082926),(22, 6, -163067819872362),(21, 8, -140471796460890),(20, 2, -46335777565894),(19, 8, -126729499492540),(18, 2, -43587318172224),(17, 3, -41871117019394),(16, 1, -19138566208433),(15, 23, -26230407078971),(14, 8, -103371935627144),(13, 15, -179100733289793),(12, 3, -57947160902354),(11, 4, -31467062090380),(10, 1, -15414121554934),(9, 8, -174122937776704),(8, 2, -52189120151124),(7, 3, -55634000185634),(6, 1, -22579286999993),(5, 3, -51236465155762),(4, 1, -21479903242525),(3, 2, -31466006043297),(2, 1, -15572451541922),(1, 1, -19319618485057),(0, 1, -18302551009410)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩]
def batchB001 : List Choice := [⟨2,96,[74,79,80,85,86,87]⟩]
def batchB002 : List Choice := [⟨3,40,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,9,[5,6,7]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]
def batchB013 : List Choice := [⟨47,0,[]⟩,⟨63,5,[1,2,3,4]⟩,⟨65,6,[]⟩,⟨67,8,[]⟩,⟨69,4,[]⟩,⟨71,2,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB013))
end NOTTKernel.R00810

namespace NOTTKernel.R00810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00810
