import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018680689152,[],[[50000000000000000,7,4,5],[1900952400996000000000,5,5,8],[154952379950200000000,26,8,20,177],[20756321280000000,1,0],[20756321280000000,1,1],[20756321280000000,1,2],[20756321280000000,1,3],[20756321280000000,1,4],[20756321280000000,1,5],[20756321280000000,1,6],[20756321280000000,1,7],[20756321280000000,1,8]]⟩
def wire : List Int := (([9,4,-25879630444211,26,0,0,0,3117728288156,0,0,1,1,1,3115652656028,0,1,0,2075632128,2,1,1,3115652656028,0,1,0,2075632128,3,2,1,6257279424896,0,2,2,-6283253537736,1,-6283253537736,5,2,1,3113577023900,0,1,1,4151264256,7,3,1,6255203792768] ++ ([0,2,5,-9424880306604,3,6226896384,9,2,1,3113577023900,0,1,1,4151264256,11,3,1,6255203792768,0,2,9,-9424880306604,3,6226896384,13,3,1,3111501391772,0,2,9,6226896384,5,6226896384,15,4,1,6253128160640,0,3,13,-12566507075472,11,8302528512,7,8302528512,23,4] ++ [1,10378160640,0,1,7,24979302528512,31,5,1,8302528512,0,2,23,10378160640,15,31224128160640,35,3,1,7453298990776,0,1,3,-3588058697640,39,4,1,7451223358648,0,2,35,8302528512,7,-4784078263520,43,4,1,7451223358648,0,2,35,8302528512,11,-4784078263520,47,5,1,7449147726520])) ++ ([0,3,43,10378160640,39,10378160640,15,-5980097829400,55,5,1,1206397726520,0,2,39,31224128160640,23,-5980097829400,63,6,1,1204322094392,0,3,55,12453792768,47,37468953792768,31,-7176117395280,95,6,1,6226896384,0,1,31,12453792768,127,7,1,1202246462264,0,2,95,-8372136961160,63,14529424896] ++ ([159,6,1,6226896384,0,1,31,12453792768,191,7,1,1202246462264,0,2,159,-8372136961160,63,14529424896,223,7,1,4151264256,0,2,159,14529424896,95,14529424896,255,8,1,1200170830136,0,3,223,-9568156527040,191,16605057024,127,16605057024,383,8,1,2075632128,0,1,127,9601366641088] ++ [511,9,1,0,0,2,383,18680689152,255,10801537471224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511],26,511,-25879630444211,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3117728288156,0,16831391440780,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend [⟨1,3115652656028,0,16829315808652,[(0, 2075632128)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511]⟩] [⟨2,3115652656028,0,19973018209648,[(0, 2075632128)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend [⟨3,6257279424896,0,26256271747384,[(2, -6283253537736),(1, -6283253537736)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3113577023900,0,16825164544396,[(1, 4151264256)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6255203792768,0,26250044851000,[(5, -9424880306604),(3, 6226896384)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3113577023900,0,19924212143400,[(1, 4151264256)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6255203792768,0,32492794851000,[(9, -9424880306604),(3, 6226896384)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3111501391772,0,19917985247016,[(9, 6226896384),(5, 6226896384)],[13,15,31,47,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6253128160640,0,32484492322488,[(13, -12566507075472),(11, 8302528512),(7, 8302528512)],[15,31,47,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,10378160640,0,1270742322488,[(7, 24979302528512)],[23,31,55,63,95,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,8302528512,0,1260364161848,[(23, 10378160640),(15, 31224128160640)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,7453298990776,0,40879461237056,[(3, -3588058697640)],[35,39,43,47,55,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7451223358648,0,40871158708544,[(35, 8302528512),(7, -4784078263520)],[39,47,55,63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,7451223358648,0,47113908708544,[(35, 8302528512),(11, -4784078263520)],[43,47,63,127,191,255,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,7449147726520,0,47103530547904,[(43, 10378160640),(39, 10378160640),(15, -5980097829400)],[47,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1206397726520,0,9647030547904,[(39, 31224128160640),(23, -5980097829400)],[55,63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1204322094392,0,9634576755136,[(55, 12453792768),(47, 37468953792768),(31, -7176117395280)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,6226896384,0,1247910369080,[(31, 12453792768)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1202246462264,0,9620047330240,[(95, -8372136961160),(63, 14529424896)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,6226896384,0,1247910369080,[(31, 12453792768)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1202246462264,0,10818142528248,[(159, -8372136961160),(63, 14529424896)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4151264256,0,1233380944184,[(159, 14529424896),(95, 14529424896)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1200170830136,0,10801537471224,[(223, -9568156527040),(191, 16605057024),(127, 16605057024)],[255,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨24,2075632128,0,18680689152,[(127, 9601366641088)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 18680689152),(255, 10801537471224)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(25, 166, 333819896416918),(24, 48, 96713459012592),(23, 118, -1038371657279402),(22, 22, -101162019639562),(21, 48, -364152139759632),(20, 11, -50740833493637),(19, 48, -364152139759632),(18, 11, -50740833493637),(17, 37, -221855388414387),(16, 8, -71930002450520),(15, 18, -694651068013670),(14, 5, -185440810589755),(13, 5, -185440810589755),(12, 2, -71497734094918),(11, 11, -50877825214085),(10, 3, -24669539175765),(9, 8, -276032445805360),(8, 2, -51734353302886),(7, 3, -99607446761301),(6, 1, -25873403547827),(5, 3, -99607446761301),(4, 1, -25873403547827),(3, 2, -64321616699638),(2, 1, -25877554812083),(1, 1, -25877554812083),(0, 1, -25879630444211)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,42,[]⟩,⟨3,45,[]⟩]
def batchB003 : List Choice := [⟨5,64,[]⟩]
def batchB004 : List Choice := [⟨7,62,[]⟩,⟨9,16,[]⟩,⟨11,14,[]⟩]
def batchB007 : List Choice := [⟨13,22,[]⟩,⟨15,21,[]⟩]
def batchB009 : List Choice := [⟨23,61,[]⟩,⟨31,20,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩]
def batchB019 : List Choice := [⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB007) (HAppend.hAppend batchB009 batchB019)))⟩
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB003)) (Sparse.both (Sparse.both passB004 passB007) (Sparse.both passB009 passB019)))
end NOTTKernel.R00958

namespace NOTTKernel.R00958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00958
