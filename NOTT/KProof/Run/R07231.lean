import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040004544546,[],[[500000000000000000,4,6,7],[250000000000000000000,26,8,20,177],[44449493940000000,1,0],[44449493940000000,1,1],[44449493940000000,1,2],[44449493940000000,1,3],[44449493940000000,1,4],[44449493940000000,1,5],[44449493940000000,1,6],[44449493940000000,1,7],[44449493940000000,1,8]]⟩
def wire : List Int := (([9,1,-42559928913353,21,0,0,0,5040004544546,0,0,1,1,1,5035559595152,0,1,0,4444949394,2,1,1,5035559595152,0,1,0,4444949394,3,2,1,5031114645758,0,2,2,8889898788,1,8889898788,5,2,1,5031114645758,0,1,1,8889898788,7,3,1,5026669696364] ++ [0,2,5,13334848182,3,13334848182,11,3,1,5026669696364,0,1,3,13334848182,15,4,1,5022224746970,0,2,11,17779797576,7,17779797576,21,3,1,5026669696364,0,1,5,13334848182,23,4,1,5386224746970,0,2,21,-1438220202424,7,-1438220202424,31,5,1,5381779797576,0,2]) ++ ([23,22224746970,15,-1797775253030,47,5,1,5381779797576,0,1,15,-1797775253030,63,6,1,5741334848182,0,2,47,-2157330303636,31,-2157330303636,87,5,1,17779797576,0,1,23,26842224746970,95,6,1,13334848182,0,2,87,26669696364,31,32210669696364,127,7,1,372889898788,0,2,95,-2516885354242] ++ [63,37579114645758,175,6,1,10013334848182,0,1,47,-27789330303636,191,7,1,10372889898788,0,2,175,-2516885354242,63,-32420885354242,255,8,1,5004444949394,0,2,191,42947559595152,127,-37052440404848,447,8,1,5368444949394,0,1,191,40035559595152,511,9,1,0,0,2,447,48316004544546,255,45040004544546]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,447,511],21,511,-42559928913353,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5040004544546,0,30928022722730,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,447,511]⟩] [⟨1,5035559595152,0,30923577773336,[(0, 4444949394)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5035559595152,0,30923577773336,[(0, 4444949394)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] [⟨3,5031114645758,0,30914687874548,[(2, 8889898788),(1, 8889898788)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5031114645758,0,30914687874548,[(1, 8889898788)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5026669696364,0,30901353026366,[(5, 13334848182),(3, 13334848182)],[7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5026669696364,0,35901353026366,[(3, 13334848182)],[11,15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5022224746970,0,35883573228790,[(11, 17779797576),(7, 17779797576)],[15,31,47,63,95,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5026669696364,0,30901353026366,[(5, 13334848182)],[21,23,31,63,87,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5386224746970,0,32339573228790,[(21, -1438220202424),(7, -1438220202424)],[23,31,63,87,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5381779797576,0,37681348481820,[(23, 22224746970),(15, -1797775253030)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5381779797576,0,43409348481820,[(15, -1797775253030)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5741334848182,0,45566678785456,[(47, -2157330303636),(31, -2157330303636)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,17779797576,0,5497348481820,[(23, 26842224746970)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,13334848182,0,5470678785456,[(87, 26669696364),(31, 32210669696364)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,372889898788,0,7987564139698,[(95, -2516885354242),(63, 37579114645758)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,10013334848182,0,85470678785456,[(47, -27789330303636)],[175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,10372889898788,0,87987564139698,[(175, -2516885354242),(63, -32420885354242)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5004444949394,0,45040004544546,[(191, 42947559595152),(127, -37052440404848)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,5368444949394,0,48316004544546,[(191, 40035559595152)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 48316004544546),(255, 45040004544546)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(20, 65, 282242097609505),(19, 19, -715446303968211),(18, 46, -1992155893817774),(17, 19, -1476121936276099),(16, 5, -360512924880395),(15, 27, -331621698918667),(14, 13, -175877604689027),(13, 4, -68517018689772),(12, 14, -649132189665106),(11, 5, -221566273362215),(10, 9, -397363292051987),(9, 4, -175885917677652),(8, 1, -42533259216989),(7, 5, -212577397097065),(6, 2, -85066518433978),(5, 3, -127599777650967),(4, 1, -42546594065171),(3, 2, -85093188130342),(2, 1, -42555483963959),(1, 1, -42555483963959),(0, 1, -42559928913353)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,44,[]⟩,⟨3,36,[]⟩]
def batchB003 : List Choice := [⟨5,42,[]⟩,⟨7,28,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩]
def batchB007 : List Choice := [⟨21,26,[]⟩,⟨23,20,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨87,13,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R07231

namespace NOTTKernel.R07231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07231
