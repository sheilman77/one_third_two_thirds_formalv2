import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006130293862,[],[[159896736083100000,0,2,3],[389247361307800000,0,3,4],[421303231876000000,0,4,5],[14776335366550000000,25,6,20,157],[8757562660000000,1,0],[8757562660000000,1,1],[8757562660000000,1,2],[8757562660000000,1,3],[8757562660000000,1,4],[8757562660000000,1,5],[8757562660000000,1,6]]⟩
def wire : List Int := (([7,4,-5591125775419,25,0,0,0,301657001193,0,0,1,1,1,300781244927,0,1,0,875756266,2,1,1,300781244927,0,1,0,875756266,3,2,1,299905488661,0,2,2,1751512532,1,1751512532,5,2,1,299905488661,0,1,1,1751512532,7,3,1,299029732395] ++ ([0,2,5,2627268798,3,2627268798,9,2,1,299905488661,0,1,1,1600718873363,11,3,1,299029732395,0,2,9,2627268798,3,1601594629629,13,3,1,299029732395,0,2,9,2627268798,5,2627268798,15,4,1,298153976129,0,3,13,3503025064,11,3503025064,7,3503025064,18,2] ++ [1,299905488661,0,1,2,3894225125610,19,3,1,299029732395,0,2,18,2627268798,3,3895100881876,23,4,1,298153976129,0,2,19,3503025064,7,3895976638142,27,4,1,298153976129,0,2,19,1602470385895,11,3503025064,31,5,1,297278219863,0,3,27,4378781330,23,4378781330,15,4378781330])) ++ ([37,3,1,299029732395,0,1,5,4215659587558,39,4,1,298153976129,0,2,37,3503025064,7,4216535343824,45,4,1,298153976129,0,2,37,3503025064,13,4216535343824,47,5,1,297278219863,0,3,45,4378781330,39,4378781330,15,4217411100090,55,5,1,297278219863,0,2,39,3896852394408] ++ ([23,4378781330,63,6,1,296402463597,0,3,55,5254537596,47,5254537596,31,5254537596,103,5,1,1751512532,0,1,39,1482012317985,111,6,1,875756266,0,2,103,5254537596,47,1778414781582,119,6,1,875756266,0,2,103,3897728150674,55,1778414781582,127,7,1,0,0,3] ++ [119,6130293862,111,6130293862,63,2074817245179])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,103,111,119,127],25,127,-5591125775419,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,301657001193,0,2093208126765,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩] [⟨1,300781244927,0,2092332370499,[(0, 875756266)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,300781244927,0,2092332370499,[(0, 875756266)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,299905488661,0,2090580857967,[(2, 1751512532),(1, 1751512532)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,299905488661,0,2090580857967,[(1, 1751512532)],[5,7,13,15,23,31,37,39,45,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,299029732395,0,2087953589169,[(5, 2627268798),(3, 2627268798)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,299905488661,0,2090580857967,[(1, 1600718873363)],[9,11,13,15,27,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,299029732395,0,2087953589169,[(9, 2627268798),(3, 1601594629629)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,299029732395,0,2087953589169,[(9, 2627268798),(5, 2627268798)],[13,15,31,45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,298153976129,0,2084450564105,[(13, 3503025064),(11, 3503025064),(7, 3503025064)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,299905488661,0,1795054150636,[(2, 3894225125610)],[18,19,23,27,31,55,63,119,127]⟩] [⟨11,299029732395,0,1792426881838,[(18, 2627268798),(3, 3895100881876)],[19,23,27,31,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,298153976129,0,1788923856774,[(19, 3503025064),(7, 3895976638142)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,298153976129,0,2084450564105,[(19, 1602470385895),(11, 3503025064)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,297278219863,0,2080071782775,[(27, 4378781330),(23, 4378781330),(15, 4378781330)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,299029732395,0,1496900174507,[(5, 4215659587558)],[37,39,45,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,298153976129,0,1493397149443,[(37, 3503025064),(7, 4216535343824)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨17,298153976129,0,1788923856774,[(37, 3503025064),(13, 4216535343824)],[45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,297278219863,0,1784545075444,[(45, 4378781330),(39, 4378781330),(15, 4217411100090)],[47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,297278219863,0,1784545075444,[(39, 3896852394408),(23, 4378781330)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,296402463597,0,2074817245179,[(55, 5254537596),(47, 5254537596),(31, 5254537596)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,1751512532,0,11384831458,[(39, 1482012317985)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,875756266,0,6130293862,[(103, 5254537596),(47, 1778414781582)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,875756266,0,6130293862,[(103, 3897728150674),(55, 1778414781582)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 6130293862),(111, 6130293862),(63, 2074817245179)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(24, 78, 69276291515571),(23, 14, 33822737205990),(22, 19, 14668425684178),(21, 4, 450705695944),(20, 45, -72783947105098),(19, 10, -3028908470),(18, 15, -12479519885880),(17, 3, -2509040321166),(16, 4, -5477343575996),(15, 1, -1372838919063),(14, 20, -60537852502568),(13, 6, -12222984272334),(12, 6, -10139367598086),(11, 3, -5080192874235),(10, 1, -1696024893543),(9, 8, -38263076258748),(8, 2, -9572775114815),(7, 3, -11960711630976),(6, 1, -3989531145790),(5, 3, -16757613713469),(4, 1, -5588498506621),(3, 2, -11176997013242),(2, 1, -5590250019153),(1, 1, -5590250019153),(0, 1, -5591125775419)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,95,[]⟩]
def batchB001 : List Choice := [⟨2,46,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,10,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩]
def batchB015 : List Choice := [⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB015))⟩
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB015))
end NOTTKernel.R00487

namespace NOTTKernel.R00487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00487
