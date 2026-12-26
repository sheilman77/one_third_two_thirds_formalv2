import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30096768547440,[],[[645958581282900000,3,1,2,1],[88969884870600000,7,5,6],[64716818812590000000,1,7],[2437402674231000000000,5,6,7],[191547907101700000,16],[120960684300000000,1,0],[120960684300000000,1,1],[120960684300000000,1,2],[120960684300000000,1,3],[120960684300000000,1,4],[120960684300000000,1,5],[120960684300000000,1,6]]⟩
def wire : List Int := (([8,7,-22881946645874,22,0,0,0,4301177684636,0,0,1,1,0,4297145661826,0,1,0,4032022810,2,1,0,28224159669,0,1,0,4272953524967,3,2,1,24192136859,0,2,2,8064045620,1,8545907049934,5,2,1,6446308909959,0,1,1,-4298326496266,7,3,1,2173355384992] ++ [0,2,5,12818860574901,3,-6447489744399,13,3,1,7991859941379,0,1,5,-4636653094260,15,4,1,3718906416412,0,2,13,17091814099868,7,-6182204125680,19,3,1,20160114049,0,1,3,12096068430,23,4,1,2169323362182,0,2,19,-8596652992532,7,16128091240,31,5,1,3714874393602,0,2]) ++ ([23,-7727755157100,15,20160114050,45,4,1,4285049593397,0,1,13,14827241391928,47,5,1,12096068430,0,2,45,21364767624835,15,18534051739910,63,6,1,8064045620,0,2,47,24192136860,31,22240862087892,77,4,1,9328555631435,0,1,13,-5346782760224,79,5,1,5055602106468,0,2,77,21364767624835] ++ ([15,-6683478450280,95,6,1,5051570083658,0,2,79,24192136860,31,-8020174140336,109,5,1,5621745283453,0,2,77,18534051739910,45,-6683478450280,111,6,1,1348791758486,0,3,109,25637721149802,79,22240862087892,47,-8020174140336,127,7,1,1344759735676,0,3,111,28224159670,95,25947672435874,63,-9356869830392,223,7] ++ [1,3706810347982,0,1,95,9413318149732,255,8,1,0,0,2,223,29654482783856,127,10758077885408])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,223,255],22,255,-22881946645874,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4301177684636,0,11610775632293,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,223,255]⟩] [⟨1,4297145661826,0,15875665111640,[(0, 4032022810)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,28224159669,0,7337822107326,[(0, 4272953524967)],[2,3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,24192136859,0,7329758061706,[(2, 8064045620),(1, 8545907049934)],[3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6446308909959,0,26596108381007,[(1, -4298326496266)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2173355384992,0,13777247806106,[(5, 12818860574901),(3, -6447489744399)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,7991859941379,0,37051266031654,[(5, -4636653094260)],[13,15,31,45,47,63,77,79,95,109,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3718906416412,0,19959451931786,[(13, 17091814099868),(7, -6182204125680)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,20160114049,0,7317661993276,[(3, 12096068430)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2169323362182,0,15914314985808,[(19, -8596652992532),(7, 16128091240)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3714874393602,0,23642070142908,[(23, -7727755157100),(15, 20160114050)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,4285049593397,0,22790167816711,[(13, 14827241391928)],[45,47,63,109,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,12096068430,0,1425400191876,[(45, 21364767624835),(15, 18534051739910)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,8064045620,0,1401208055016,[(47, 24192136860),(31, 22240862087892)],[63,127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,9328555631435,0,54391931757805,[(13, -5346782760224)],[77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,5055602106468,0,33027164132970,[(77, 21364767624835),(15, -6683478450280)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5051570083658,0,36705750321282,[(79, 24192136860),(31, -8020174140336)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨17,5621745283453,0,36424023194880,[(77, 18534051739910),(45, -6683478450280)],[109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,1348791758486,0,10786302045078,[(109, 25637721149802),(79, 22240862087892),(47, -8020174140336)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1344759735676,0,10758077885408,[(111, 28224159670),(95, 25947672435874),(63, -9356869830392)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,3706810347982,0,29654482783856,[(95, 9413318149732)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 29654482783856),(127, 10758077885408)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,223]⟩
def initial : Sparse.Cells := [(21, 54, 181562852723304),(20, 14, -318506052211232),(19, 40, -345416969455768),(18, 12, -70835354200560),(17, 2, -42294756505846),(16, 14, -450292506307480),(15, 5, -135981812322505),(14, 1, -37159676973814),(13, 14, -56899035340516),(12, 5, -14937667409593),(11, 1, -16985652821662),(10, 9, -242250087406251),(9, 5, -110238962904545),(8, 2, -32908744511557),(7, 4, -93452989172406),(6, 1, -31812894213590),(5, 3, -60185296681644),(4, 1, -27176241119330),(3, 2, -32932936648417),(2, 1, -18608993120907),(1, 1, -22877914623064),(0, 1, -22881946645874)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩,⟨5,3,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,6,[]⟩,⟨19,8,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,3,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09830

namespace NOTTKernel.R09830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09830

namespace NOTTKernel.R09830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09830

namespace NOTTKernel.R09830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09830

namespace NOTTKernel.R09830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09830

namespace NOTTKernel.R09830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09830

namespace NOTTKernel.R09830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09830
