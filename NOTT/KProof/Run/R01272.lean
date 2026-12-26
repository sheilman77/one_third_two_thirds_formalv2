import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004760271515,[],[[507129076569300000,0,1,2],[258951787032300000,0,3,4],[83258235125700000,4,1,2],[6740266614690000,7,5,6],[41629117562850000000,25,6,20,157],[6800387880000000,1,0],[6800387880000000,1,1],[6800387880000000,1,2],[6800387880000000,1,3],[6800387880000000,1,4],[6800387880000000,1,5],[6800387880000000,1,6]]⟩
def wire : List Int := (([7,4,-8428955352281,22,0,0,0,897954617942,0,0,1,1,1,957886574326,0,1,0,-59931956384,2,1,1,4080232726,0,1,0,893874385216,3,2,1,64012189110,0,2,2,-119863912768,1,1787748770432,5,2,1,1896706218333,0,1,1,3193651477679,7,3,1,1002831833117] ++ [0,2,5,2681623155648,3,-2816458932021,9,2,1,957206535538,0,1,1,1360077576,11,3,1,63332150322,0,2,9,2681623155648,3,2040116364,13,3,1,1896026179545,0,2,9,2254831833672,5,2040116364,15,4,1,1002151794329,0,3,13,3575497540864,11,-3755278576028,7,2720155152,23,4]) ++ ([1,1002151794329,0,1,7,2592238025475,31,5,1,1001471755541,0,2,23,3400193940,15,3400193940,55,5,1,159915767364,0,1,23,4211180134825,63,6,1,159235728576,0,2,55,4080232728,31,5053416161790,69,3,1,1737470489757,0,1,5,477707185728,71,4,1,843596104541,0,2] ++ ([69,3575497540864,7,636942914304,77,4,1,1736790450969,0,2,69,2720155152,13,636942914304,79,5,1,842916065753,0,3,77,4469371926080,71,3400193940,15,796178642880,87,5,1,842916065753,0,2,71,2592918064263,23,796178642880,95,6,1,842236026965,0,3,87,4080232728,79,4080232728,31,955414371456] ++ [119,6,1,680038788,0,2,87,5053416161790,55,955414371456,127,7,1,0,0,3,119,4760271516,95,5895652188755,63,1114650100032])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,69,71,77,79,87,95,119,127],22,127,-8428955352281,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,897954617942,0,3192238468546,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,69,71,77,79,87,95,119,127]⟩] [⟨1,957886574326,0,4205976766530,[(0, -59931956384)],[1,3,5,7,9,11,13,15,23,31,55,63,69,71,77,79,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,4080232726,0,2298364083330,[(0, 893874385216)],[2,3,7,11,15,23,31,55,63,71,79,87,95,119,127]⟩] (HAppend.hAppend [⟨3,64012189110,0,2418227996098,[(2, -119863912768),(1, 1787748770432)],[3,7,11,15,23,31,55,63,71,79,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1896706218333,0,8855809766562,[(1, 3193651477679)],[5,7,13,15,23,31,55,63,69,71,77,79,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1002831833117,0,6174186610914,[(5, 2681623155648),(3, -2816458932021)],[7,15,23,31,55,63,71,79,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,957206535538,0,5097811035382,[(1, 1360077576)],[9,11,13,15,31,63,77,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,63332150322,0,2416187879734,[(9, 2681623155648),(3, 2040116364)],[11,15,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1896026179545,0,9746963996626,[(9, 2254831833672),(5, 2040116364)],[13,15,31,63,77,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1002151794329,0,6171466455762,[(13, 3575497540864),(11, -3755278576028),(7, 2720155152)],[15,31,63,79,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1002151794329,0,5171354777797,[(7, 2592238025475)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1001471755541,0,6168066261822,[(23, 3400193940),(15, 3400193940)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,159915767364,0,960174642972,[(23, 4211180134825)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,159235728576,0,1114650100032,[(55, 4080232728),(31, 5053416161790)],[63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1737470489757,0,9478630156287,[(5, 477707185728)],[69,71,77,79,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,843596104541,0,5903132615423,[(69, 3575497540864),(7, 636942914304)],[71,79,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,1736790450969,0,10369104347563,[(69, 2720155152),(13, 636942914304)],[77,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,842916065753,0,5899732421483,[(77, 4469371926080),(71, 3400193940),(15, 796178642880)],[79,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,842916065753,0,5058176433306,[(71, 2592918064263),(23, 796178642880)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,842236026965,0,5895652188755,[(87, 4080232728),(79, 4080232728),(31, 955414371456)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,680038788,0,4760271516,[(87, 5053416161790),(55, 955414371456)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 4760271516),(95, 5895652188755),(63, 1114650100032)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,69,71,77,79,87,95,119]⟩
def initial : Sparse.Cells := [(21, 57, 40299031869442),(20, 10, 12048288756095),(19, 33, -162184351973659),(18, 7, -23999508014257),(17, 15, -75602576906589),(16, 3, -15066813773537),(15, 4, -21933816318928),(14, 1, -4817528645258),(13, 14, -19774131257517),(12, 3, -2192359476546),(11, 11, -73181590258845),(10, 3, -14825899881021),(9, 8, -58393092511164),(8, 2, -11525891112039),(7, 3, -20157907260779),(6, 1, -8487527231089),(5, 3, -22602613957446),(4, 1, -5295235830986),(3, 2, -14356083418066),(2, 1, -7535080967065),(1, 1, -8488887308665),(0, 1, -8428955352281)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,18,[]⟩,⟨2,72,[1,38,54,60,61,68,69]⟩]
def batchB002 : List Choice := [⟨3,20,[18]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,7,[6]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R01272

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01272

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01272

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01272

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01272

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01272

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R01272

namespace NOTTKernel.R01272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01272
