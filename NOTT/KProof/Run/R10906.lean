import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,15,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215702909430297278682801,[],[[503060681296964731002300000,0,2,3],[28304985065609611783771700000,0,4,5],[32629215178252635483187900000,4,2,3],[2398247315602242873046200000,3,4,5,4],[2500645349798590964580400000,7,5,6],[268616934538700000,24,6,1214711769170000,8602688867880647],[1415914657567540975430000000,1,0],[1415914657567540975430000000,1,1],[1415914657567540975430000000,1,2],[1415914657567540975430000000,1,3],[1415914657567540975430000000,1,4],[1415914657567540975430000000,1,5],[1415914657567540975430000000,1,6]]⟩
def wire : List Int := (([7,0,-18041137428376,19,0,0,1,2694328814036,0,0,1,1,1,2888716304002,0,1,0,-194387489966,3,2,1,3101465104529,0,1,1,-425497601054,5,2,1,5828191892,0,1,1,5765776224220,7,3,1,218576992419,0,2,5,-638246401581,3,8648664336330,11,3,1,6102588836832] ++ [0,1,3,-8961957201090,15,4,1,3219700724722,0,2,11,11531552448440,7,-12004494929212,19,3,1,2884504708704,0,1,3,650881187475,23,4,1,1616596594,0,2,19,11531552448440,7,867841583300,27,4,1,5885628441007,0,2,19,-11963080933393,11,867841583300,31,5,1,3002740328897,0,3]) ++ ([27,14414440560550,23,-15005618661515,15,1084801979125,47,5,1,845662695471,0,1,15,14200371328656,63,6,1,628702299646,0,2,47,1301762374950,31,14244228175506,75,4,1,5473886537186,0,1,11,2514809198584,79,5,1,2590998425076,0,2,75,14414440560550,15,3143511498230,91,5,1,5256926141361,0,2] ++ [75,1084801979125,27,3143511498230,95,6,1,2374038029251,0,3,91,17297328672660,79,1301762374950,31,3772213797876,111,6,1,216960395825,0,2,79,16574409357907,47,3772213797876,127,7,1,0,0,3,111,1518722770775,95,16618266204757,63,4400916097522]))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127],19,127,-18041137428376,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2694328814036,0,9440509527486,[],[0,1,3,5,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] [⟨1,2888716304002,0,9634897017452,[(0, -194387489966)],[1,3,5,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,3101465104529,0,13156031531143,[(1, -425497601054)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,5828191892,0,3869120793232,[(1, 5765776224220)],[5,7,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,218576992419,0,4507367194813,[(5, -638246401581),(3, 8648664336330)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6102588836832,0,31022860345747,[(3, -8961957201090)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3219700724722,0,19491307897307,[(11, 11531552448440),(7, -12004494929212)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2884504708704,0,15171078059953,[(3, 650881187475)],[19,23,27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,1616596594,0,3639525611513,[(19, 11531552448440),(7, 867841583300)],[23,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,5885628441007,0,33059584833578,[(19, -11963080933393),(11, 867841583300)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3002740328897,0,18645144273028,[(27, 14414440560550),(23, -15005618661515),(15, 1084801979125)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,845662695471,0,5290936568651,[(15, 14200371328656)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,628702299646,0,4400916097522,[(47, 1301762374950),(31, 14244228175506)],[63,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨13,5473886537186,0,32334469140257,[(11, 2514809198584)],[75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2590998425076,0,17920028579707,[(75, 14414440560550),(15, 3143511498230)],[79,95,111,127]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,5256926141361,0,33915594877417,[(75, 1084801979125),(27, 3143511498230)],[91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2374038029251,0,16618266204757,[(91, 17297328672660),(79, 1301762374950),(31, 3772213797876)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,216960395825,0,1518722770775,[(79, 16574409357907),(47, 3772213797876)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 1518722770775),(95, 16618266204757),(63, 4400916097522)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,47,63,75,79,91,95,111]⟩
def initial : Sparse.Cells := [(18, 33, 24901398780385),(17, 7, -7489343473916),(16, 15, -212417884657389),(15, 3, -74464705948817),(14, 4, -64483965875901),(13, 1, -25108170521902),(12, 11, -63506502627832),(11, 3, -20619656423271),(10, 8, -160745958733459),(9, 2, -56728360402500),(8, 3, -27863258995650),(7, 1, -18010141331921),(6, 3, -63220770409239),(5, 1, -27622979720486),(4, 2, -23120353278769),(3, 1, -12469748694122),(2, 1, -18661022519396),(1, 1, -18235524918342),(0, 1, -18041137428376)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,54,[]⟩,⟨1,36,[]⟩]
def batchB002 : List Choice := [⟨3,10,[]⟩,⟨5,28,[24,27]⟩,⟨7,9,[8]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[2]⟩,⟨63,2,[1]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10906

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10906

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10906

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10906

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10906

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10906

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10906

namespace NOTTKernel.R10906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,15,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10906
