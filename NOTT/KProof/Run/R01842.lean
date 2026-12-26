import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,15],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001988601700,[],[[538123023048200000,0,0,1],[208670260752000000,0,4,5],[228724780457600000,0,5,6],[372798965530000000,1,5],[2081076327840000000,1,6],[2840859570000000,1,0],[2840859570000000,1,1],[2840859570000000,1,2],[2840859570000000,1,3],[2840859570000000,1,4]]⟩
def wire : List Int := (([7,2,-5275656712998,29,0,0,0,246807959122,0,0,1,1,0,246523873165,0,1,0,284085957,2,1,1,246523873165,0,1,0,5381514316439,3,2,1,246239787208,0,2,2,568171914,1,568171914,5,2,1,246239787208,0,1,1,568171914,7,3,1,245955701251] ++ ([0,2,5,852257871,3,852257871,9,2,1,246239787208,0,1,1,568171914,11,3,1,245955701251,0,2,9,852257871,3,852257871,13,3,1,245955701251,0,2,9,852257871,5,852257871,15,4,1,245671615294,0,3,13,1136343828,11,1136343828,7,1136343828,18,2] ++ [1,246239787208,0,1,2,568171914,19,3,1,245955701251,0,2,18,852257871,3,852257871,23,4,1,245671615294,0,2,19,1136343828,7,1136343828,27,4,1,245671615294,0,2,19,1136343828,11,1136343828,31,5,1,245387529337,0,3,27,1420429785,23,1420429785,15,1420429785])) ++ (([34,2,1,209243976612,0,1,2,2161262400626,35,3,1,208959890655,0,2,34,852257871,3,2198542297179,39,4,1,208675804698,0,2,35,1136343828,7,2235822193732,43,4,1,208675804698,0,2,35,1136343828,11,2235822193732,47,5,1,208391718741,0,3,43,1420429785,39,1420429785] ++ [15,2273102090285,50,3,1,208959890655,0,2,34,852257871,18,111839689659,51,4,1,208675804698,0,3,50,1136343828,35,1136343828,19,149119586212,55,5,1,208391718741,0,3,51,1420429785,39,1420429785,23,186399482765,59,5,1,208391718741,0,3,51,1420429785,43,1420429785,27,186399482765]) ++ ([63,6,1,208107632784,0,4,59,1704515742,55,1704515742,47,1704515742,31,223679379318,79,5,1,37563982510,0,1,15,3327785968496,95,6,1,37279896553,0,2,79,1704515742,31,3535893601280,111,6,1,284085957,0,2,79,2310381986838,47,1248645796704,127,7,1,0,0,3] ++ [111,1988601699,95,260959275871,63,1456753429488])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,79,95,111,127],29,127,-5275656712998,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,246807959122,0,1610702476969,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,246523873165,0,1610418391012,[(0, 284085957)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,79,95,111,127]⟩] [⟨2,246523873165,0,1573422580416,[(0, 5381514316439)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,79,95,111,127]⟩])) (HAppend.hAppend [⟨3,246239787208,0,1609850219098,[(2, 568171914),(1, 568171914)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,246239787208,0,1646846029694,[(1, 568171914)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,245955701251,0,1645993771823,[(5, 852257871),(3, 852257871)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,246239787208,0,1646846029694,[(1, 568171914)],[9,11,13,15,27,31,43,47,59,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,245955701251,0,1645993771823,[(9, 852257871),(3, 852257871)],[11,15,27,31,43,47,59,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,245955701251,0,1682989582419,[(9, 852257871),(5, 852257871)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,245671615294,0,1681853238591,[(13, 1136343828),(11, 1136343828),(7, 1136343828)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,246239787208,0,1572854408502,[(2, 568171914)],[18,19,23,27,31,50,51,55,59,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,245955701251,0,1608997961227,[(18, 852257871),(3, 852257871)],[19,23,27,31,51,55,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,245671615294,0,1644857427995,[(19, 1136343828),(7, 1136343828)],[23,31,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,245671615294,0,1644857427995,[(19, 1136343828),(11, 1136343828)],[27,31,59,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,245387529337,0,1680432808806,[(27, 1420429785),(23, 1420429785),(15, 1420429785)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,209243976612,0,1254043429887,[(2, 2161262400626)],[34,35,39,43,47,50,51,55,59,63,111,127]⟩] [⟨16,208959890655,0,1253191172016,[(34, 852257871),(3, 2198542297179)],[35,39,43,47,51,55,59,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,208675804698,0,1252054828188,[(35, 1136343828),(7, 2235822193732)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,208675804698,0,1252054828188,[(35, 1136343828),(11, 2235822193732)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,208391718741,0,1250634398403,[(43, 1420429785),(39, 1420429785),(15, 2273102090285)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,208959890655,0,1461014718843,[(34, 852257871),(18, 111839689659)],[50,51,55,59,63,127]⟩]) (HAppend.hAppend [⟨21,208675804698,0,1459878375015,[(50, 1136343828),(35, 1136343828),(19, 149119586212)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,208391718741,0,1458457945230,[(51, 1420429785),(39, 1420429785),(23, 186399482765)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,208391718741,0,1458457945230,[(51, 1420429785),(43, 1420429785),(27, 186399482765)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,208107632784,0,1456753429488,[(59, 1704515742),(55, 1704515742),(47, 1704515742),(31, 223679379318)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,37563982510,0,262663791613,[(15, 3327785968496)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,37279896553,0,260959275871,[(79, 1704515742),(31, 3535893601280)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,284085957,0,1988601699,[(79, 2310381986838),(47, 1248645796704)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(111, 1988601699),(95, 260959275871),(63, 1456753429488)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,79,95,111]⟩
def initial : Sparse.Cells := [(28, 136, 38522896011008),(27, 28, 20973843579368),(26, 28, 3555662904040),(25, 8, -4797778618492),(24, 80, -109909425403400),(23, 20, -17211433837176),(22, 20, -17211433837176),(21, 8, -623439749552),(20, 2, 2486237726952),(19, 20, -17684349630924),(18, 6, -2233072572082),(17, 6, -2233072572082),(16, 3, 1496678176524),(15, 1, 2267120004067),(14, 20, -62378066629004),(13, 6, -15493204429122),(12, 6, -15493204429122),(11, 3, -5059396130804),(10, 1, 106425775355),(9, 8, -31420066366460),(8, 2, -10547904394512),(7, 3, -10440626361286),(6, 1, -5274804455127),(5, 3, -10440626361286),(4, 1, -5274804455127),(3, 2, -5168378679772),(2, 1, 105857603441),(1, 1, -5275372627041),(0, 1, -5275656712998)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,96,[54,72,87,94,95]⟩]
def batchB003 : List Choice := [⟨7,13,[]⟩]
def batchB004 : List Choice := [⟨9,96,[54,72,87,94,95]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,34,[1,19,27,32,33]⟩,⟨15,9,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,2,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[1]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB005)))⟩
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB004 passB005)))
end NOTTKernel.R01842

namespace NOTTKernel.R01842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,15],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01842
