import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002611032273,[],[[796048626975500000,0,3,4],[130965318902000000,0,7,8],[36493027061250000000,26,8,20,177],[2901146970000000,1,0],[2901146970000000,1,1],[2901146970000000,1,2],[2901146970000000,1,3],[2901146970000000,1,4],[2901146970000000,1,5],[2901146970000000,1,6],[2901146970000000,1,7],[2901146970000000,1,8]]⟩
def wire : List Int := (([9,1,-9569317502494,21,0,0,0,732471573498,0,0,1,1,1,732181458801,0,1,0,290114697,2,1,1,732181458801,0,1,0,290114697,3,2,1,731891344104,0,2,2,580229394,1,580229394,5,2,1,731891344104,0,1,1,580229394,7,3,1,731601229407] ++ [0,2,5,870344091,3,870344091,11,3,1,731601229407,0,1,3,870344091,15,4,1,731311114710,0,2,11,1160458788,7,1160458788,21,3,1,731601229407,0,1,5,7961356613846,23,4,1,731311114710,0,2,21,1160458788,7,7961646728543,31,5,1,731021000013,0,2]) ++ ([23,1450573485,15,1450573485,47,5,1,731021000013,0,1,15,1450573485,63,6,1,730730885316,0,2,47,1740688182,31,1740688182,87,5,1,731021000013,0,1,23,1450573485,95,6,1,730730885316,0,2,87,1740688182,31,1740688182,127,7,1,730440770619,0,2,95,2030802879] ++ [63,2030802879,175,6,1,730730885316,0,1,47,1740688182,191,7,1,730440770619,0,2,175,2030802879,63,2030802879,255,8,1,730150655922,0,2,191,2320917576,127,2320917576,383,8,1,290114697,0,1,127,7150858436396,511,9,1,0,0,2,383,2611032273,255,6571355903298]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,383,511],21,511,-9569317502494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,732471573498,0,6581800032390,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,383,511]⟩] [⟨1,732181458801,0,6581509917693,[(0, 290114697)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,732181458801,0,6581509917693,[(0, 290114697)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩] [⟨3,731891344104,0,6580929688299,[(2, 580229394),(1, 580229394)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,731891344104,0,6580929688299,[(1, 580229394)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,731601229407,0,6580059344208,[(5, 870344091),(3, 870344091)],[7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,731601229407,0,6580059344208,[(3, 870344091)],[11,15,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,731311114710,0,6578898885420,[(11, 1160458788),(7, 1160458788)],[15,31,47,63,95,127,175,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,731601229407,0,6580059344208,[(5, 7961356613846)],[21,23,31,63,87,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,731311114710,0,6578898885420,[(21, 1160458788),(7, 7961646728543)],[23,31,63,87,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,731021000013,0,6577448311935,[(23, 1450573485),(15, 1450573485)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,731021000013,0,6577448311935,[(15, 1450573485)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,730730885316,0,6575707623753,[(47, 1740688182),(31, 1740688182)],[63,127,191,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,731021000013,0,6577448311935,[(23, 1450573485)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,730730885316,0,6575707623753,[(87, 1740688182),(31, 1740688182)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,730440770619,0,6573676820874,[(95, 2030802879),(63, 2030802879)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,730730885316,0,6575707623753,[(47, 1740688182)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,730440770619,0,6573676820874,[(175, 2030802879),(63, 2030802879)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,730150655922,0,6571355903298,[(191, 2320917576),(127, 2320917576)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,290114697,0,2611032273,[(127, 7150858436396)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 2611032273),(255, 6571355903298)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,383]⟩
def initial : Sparse.Cells := [(20, 73, 20459241726013),(19, 27, 30446767163346),(18, 46, -312340394860412),(17, 19, -149820746449562),(16, 5, -47816125469285),(15, 27, -162626410619346),(14, 13, -60638036062101),(13, 4, -6417918049136),(12, 14, -102043206234978),(11, 5, -47824828910195),(10, 9, -54242746959331),(9, 4, -6423720343076),(8, 1, -1607090544557),(7, 5, -47832081777620),(6, 2, -19135153628624),(5, 3, -28702730442936),(4, 1, -9568447158403),(3, 2, -19136894316806),(2, 1, -9569027387797),(1, 1, -9569027387797),(0, 1, -9569317502494)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩,⟨2,40,[]⟩]
def batchB002 : List Choice := [⟨3,32,[]⟩,⟨5,24,[]⟩,⟨7,17,[]⟩]
def batchB005 : List Choice := [⟨11,27,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R07229

namespace NOTTKernel.R07229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07229
