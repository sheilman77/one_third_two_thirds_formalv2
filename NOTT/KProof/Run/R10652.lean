import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004067599995,[],[[743318687214500000,0,4,5],[8986094115360000,7,4,5],[7695943047830000,7,7,8],[4493047057680000000,32,8,200,1849,9245,3],[4519555550000000,1,0],[4519555550000000,1,1],[4519555550000000,1,2],[4519555550000000,1,3],[4519555550000000,1,4],[4519555550000000,1,5],[4519555550000000,1,6],[4519555550000000,1,7],[4519555550000000,1,8]]⟩
def wire : List Int := (([9,7,-10258206346766,18,0,0,0,902677011529,0,0,1,1,0,902225055974,0,1,0,451955555,2,1,0,902225055974,0,1,0,451955555,3,2,1,901773100419,0,2,2,903911110,1,903911110,5,2,1,901773100419,0,1,1,903911110,7,3,1,901321144864] ++ [0,2,5,1355866665,3,1355866665,15,4,1,1124218558547,0,1,7,-891589654732,31,5,1,1807822219,0,1,15,5612053681640,47,5,1,2022376014528,0,1,15,2942399592240,63,6,1,1091247942654,0,2,47,5586768431244,31,-6536640722610,95,6,1,1355866664,0,1,31,2711733330]) ++ ([127,7,1,1090795987099,0,2,95,-7626080843045,63,3163688885,191,7,1,129919017863,0,1,63,6729302473537,255,8,1,129467062308,0,2,191,3615644440,127,7690631398328,319,7,1,961780880346,0,1,63,906269436156,383,8,1,961328924791,0,2,319,3615644440,127,1035736498464,447,8] ++ [1,451955555,0,2,319,7690631398328,191,1035736498464,511,9,1,0,0,3,447,4067599995,383,8651960323119,255,1165203560772]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,319,383,447,511],18,511,-10258206346766,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,902677011529,0,5955641609623,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨1,902225055974,0,5955189654068,[(0, 451955555)],[1,3,5,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,902225055974,0,5955189654068,[(0, 451955555)],[2,3,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨3,901773100419,0,5954285742958,[(2, 903911110),(1, 903911110)],[3,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,901773100419,0,5954285742958,[(1, 903911110)],[5,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,901321144864,0,5952929876293,[(5, 1355866665),(3, 1355866665)],[7,15,31,47,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1124218558547,0,6844519531025,[(7, -891589654732)],[15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1807822219,0,1232465849385,[(15, 5612053681640)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,2022376014528,0,13355875003240,[(15, 2942399592240)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1091247942654,0,7769106571996,[(47, 5586768431244),(31, -6536640722610)],[63,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1355866664,0,1229754116055,[(31, 2711733330)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1090795987099,0,8855834959100,[(95, -7626080843045),(63, 3163688885)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,129919017863,0,1039804098459,[(63, 6729302473537)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,129467062308,0,1165203560772,[(191, 3615644440),(127, 7690631398328)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,961780880346,0,7694698998323,[(63, 906269436156)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,961328924791,0,8651960323119,[(319, 3615644440),(127, 1035736498464)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,451955555,0,4067599995,[(319, 7690631398328),(191, 1035736498464)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 4067599995),(383, 8651960323119),(255, 1165203560772)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(17, 42, 26547028680147),(16, 12, 10034113515978),(15, 15, -112812803308599),(14, 6, -38631146044530),(13, 15, -17980550985537),(12, 6, -3692947820244),(11, 9, -83524979616885),(10, 3, -16596956559594),(9, 6, -44068762661466),(8, 3, -24614054027784),(7, 3, -16605091759584),(6, 3, -33441252804504),(5, 3, -30766483840308),(4, 1, -10256850480101),(3, 2, -20513700960202),(2, 1, -10257754391211),(1, 1, -10257754391211),(0, 1, -10258206346766)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,50,[]⟩]
def batchB001 : List Choice := [⟨5,48,[]⟩,⟨7,28,[]⟩,⟨15,14,[]⟩]
def batchB004 : List Choice := [⟨31,29,[1,2,9,15,18,21,24,28]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,8,[1,4,7]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10652

namespace NOTTKernel.R10652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10652
