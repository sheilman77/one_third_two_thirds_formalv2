import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018776762865,[],[[241312741312750000,2,6,7],[25868725868725000000,32,8,200,1849,9245,3],[20863069850000000,1,0],[20863069850000000,1,1],[20863069850000000,1,2],[20863069850000000,1,3],[20863069850000000,1,4],[20863069850000000,1,5],[20863069850000000,1,6],[20863069850000000,1,7],[20863069850000000,1,8]]⟩
def wire : List Int := (([9,7,-44742924082843,19,0,0,0,5192521936610,0,0,1,1,0,5190435629625,0,1,0,2086306985,2,1,0,5190435629625,0,1,0,2086306985,3,2,1,5188349322640,0,2,2,4172613970,1,4172613970,5,2,1,5188349322640,0,1,1,4172613970,7,3,1,5186263015655] ++ [0,2,5,6258920955,3,6258920955,15,4,1,5184176708670,0,1,7,8345227940,23,4,1,5184176708670,0,1,7,8345227940,31,5,1,5182090401685,0,2,23,10431534925,15,10431534925,47,5,1,5182090401685,0,1,15,10431534925,63,6,1,5180004094700,0,2,47,12517841910]) ++ ([31,12517841910,95,6,1,353749268445,0,1,31,28970046799440,127,7,1,351662961460,0,2,95,14604148895,63,33798387932680,175,6,1,10006258920955,0,1,47,-28945011115620,191,7,1,10004172613970,0,2,175,14604148895,63,-33769179634890,255,8,1,5175831480730,0,2,191,38626729065920,127,-38593348154160] ++ [431,7,1,4830427440225,0,1,175,36230820365110,447,8,1,4828341133240,0,2,431,16690455880,191,41406651845840,511,9,1,0,0,2,447,43455070199160,255,46582483326570]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,431,447,511],19,511,-44742924082843,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5192521936610,0,37005080725520,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨1,5190435629625,0,37002994418535,[(0, 2086306985)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,5190435629625,0,37002994418535,[(0, 2086306985)],[2,3,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨3,5188349322640,0,36998821804565,[(2, 4172613970),(1, 4172613970)],[3,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5188349322640,0,36998821804565,[(1, 4172613970)],[5,7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5186263015655,0,36992562883610,[(5, 6258920955),(3, 6258920955)],[7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5184176708670,0,36984217655670,[(7, 8345227940)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5184176708670,0,36984217655670,[(7, 8345227940)],[23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5182090401685,0,36973786120745,[(23, 10431534925),(15, 10431534925)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5182090401685,0,41800040947000,[(15, 10431534925)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5180004094700,0,41787523105090,[(47, 12517841910),(31, 12517841910)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,353749268445,0,8003739321305,[(31, 28970046799440)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,351662961460,0,7989135172410,[(95, 14604148895),(63, 33798387932680)],[127,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,10006258920955,0,79702581020150,[(47, -28945011115620)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,10004172613970,0,84861722045000,[(175, 14604148895),(63, -33769179634890)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,5175831480730,0,46582483326570,[(191, 38626729065920),(127, -38593348154160)],[255,511]⟩] (List.replicate 175 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4830427440225,0,43471760655040,[(175, 36230820365110)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,4828341133240,0,43455070199160,[(431, 16690455880),(191, 41406651845840)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 43455070199160),(255, 46582483326570)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(18, 42, 132076216058094),(17, 15, -542488297941825),(16, 3, -112277460685734),(15, 27, -1234988588804871),(14, 12, -927140730773811),(13, 3, -220969921781064),(12, 15, -192468384509700),(11, 6, -94449496071768),(10, 9, -402292004725422),(9, 3, -134134888434204),(8, 6, -268269776868408),(7, 3, -134166183038979),(6, 3, -134166183038979),(5, 3, -134191218722799),(4, 1, -44736665161888),(3, 2, -89473330323776),(2, 1, -44740837775858),(1, 1, -44740837775858),(0, 1, -44742924082843)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10389

namespace NOTTKernel.R10389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10389

namespace NOTTKernel.R10389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10389

namespace NOTTKernel.R10389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10389

namespace NOTTKernel.R10389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10389

namespace NOTTKernel.R10389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10389

namespace NOTTKernel.R10389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10389
