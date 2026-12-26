import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01340
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035335092772,[],[[140450037923100000,3,6,7,6],[42977498103850000,7,7,8],[214887490519250000000,26,8,20,177],[39261214190000000,1,0],[39261214190000000,1,1],[39261214190000000,1,2],[39261214190000000,1,3],[39261214190000000,1,4],[39261214190000000,1,5],[39261214190000000,1,6],[39261214190000000,1,7],[39261214190000000,1,8]]⟩
def wire : List Int := (([9,4,-35312573019665,26,0,0,0,4333084903154,0,0,1,1,1,4329158781735,0,1,0,3926121419,2,1,1,4329158781735,0,1,0,3926121419,3,2,1,4325232660316,0,2,2,7852242838,1,7852242838,5,2,1,4325232660316,0,1,1,7852242838,7,3,1,4321306538897] ++ ([0,2,5,11778364257,3,11778364257,9,2,1,4325232660316,0,1,1,7852242838,11,3,1,4321306538897,0,2,9,11778364257,3,11778364257,13,3,1,4321306538897,0,2,9,11778364257,5,11778364257,15,4,1,4317380417478,0,3,13,15704485676,11,15704485676,7,15704485676,23,4] ++ [1,5516204668119,0,1,7,-4779592516888,31,5,1,5512278546700,0,2,23,19630607095,15,-5974490646110,63,6,1,5508352425281,0,1,31,23556728514,87,5,1,3977159632201,0,1,23,7695225179590,95,6,1,3973233510782,0,2,87,23556728514,31,9234270215508,127,7,1,3969307389363,0,2])) ++ ([95,27482849933,63,10773315251426,191,7,1,1542971157337,0,1,63,27757668875608,255,8,1,3926121419,0,2,191,12312360287344,127,31723050143552,279,5,1,5512278546700,0,1,23,19630607095,287,6,1,5508352425281,0,2,279,23556728514,31,23556728514,319,7,1,5504426303862,0,2,287,27482849933] ++ ([63,27482849933,343,6,1,3973233510782,0,2,279,9234270215508,87,23556728514,351,7,1,3969307389363,0,3,343,27482849933,287,10773315251426,95,27482849933,383,8,1,3965381267944,0,3,351,31408971352,319,12312360287344,127,31408971352,447,8,1,1539045035918,0,2,319,31723050143552,191,31408971352,511,9] ++ [1,0,0,3,447,13851405323262,383,35688431411496,255,35335092771])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511],26,511,-35312573019665,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4333084903154,0,34193691552317,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4329158781735,0,34189765430898,[(0, 3926121419)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] [⟨2,4329158781735,0,34189765430898,[(0, 3926121419)],[2,3,7,11,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4325232660316,0,34181913188060,[(2, 7852242838),(1, 7852242838)],[3,7,11,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4325232660316,0,34181913188060,[(1, 7852242838)],[5,7,13,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4321306538897,0,34170134823803,[(5, 11778364257),(3, 11778364257)],[7,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4325232660316,0,34181913188060,[(1, 7852242838)],[9,11,13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4321306538897,0,34170134823803,[(9, 11778364257),(3, 11778364257)],[11,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4321306538897,0,34170134823803,[(9, 11778364257),(5, 11778364257)],[13,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4317380417478,0,34154430338127,[(13, 15704485676),(11, 15704485676),(7, 15704485676)],[15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5516204668119,0,39504649994360,[(7, -4779592516888)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5512278546700,0,40128920984237,[(23, 19630607095),(15, -5974490646110)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,5508352425281,0,40105364255723,[(31, 23556728514)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,3977159632201,0,31809424814770,[(23, 7695225179590)],[87,95,127,255,343,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3973233510782,0,31785868086256,[(87, 23556728514),(31, 9234270215508)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,3969307389363,0,31758385236323,[(95, 27482849933),(63, 10773315251426)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1542971157337,0,12347695380115,[(63, 27757668875608)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,3926121419,0,35335092771,[(191, 12312360287344),(127, 31723050143552)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,5512278546700,0,44981593448289,[(23, 19630607095)],[279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5508352425281,0,45601938316747,[(279, 23556728514),(31, 23556728514)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5504426303862,0,45574455466814,[(287, 27482849933),(63, 27482849933)],[319,383,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨21,3973233510782,0,35747323232781,[(279, 9234270215508),(87, 23556728514)],[343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3969307389363,0,35719840382848,[(343, 27482849933),(287, 10773315251426),(95, 27482849933)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3965381267944,0,35688431411496,[(351, 31408971352),(319, 12312360287344),(127, 31408971352)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,1539045035918,0,13851405323262,[(319, 31723050143552),(191, 31408971352)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 13851405323262),(383, 35688431411496),(255, 35335092771)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(25, 156, 595188325308730),(24, 36, -370243773869179),(23, 84, -2539714273462518),(22, 34, -1053665891301366),(21, 6, -189493604656113),(20, 25, -1019129653572681),(19, 14, -569946494619148),(18, 3, -120146934602832),(17, 36, 7395479097575),(16, 11, -144535872570170),(15, 25, -776580865081839),(14, 14, -445601862544729),(13, 3, -97120150885347),(12, 11, -449870230201858),(11, 11, -450129354215512),(10, 3, -120205826424117),(9, 8, -282186494443800),(8, 2, -70578032582302),(7, 3, -105867048873453),(6, 1, -35300794655408),(5, 3, -105867048873453),(4, 1, -35300794655408),(3, 2, -70601589310816),(2, 1, -35308646898246),(1, 1, -35308646898246),(0, 1, -35312573019665)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01340

namespace NOTTKernel.R01340
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01340

namespace NOTTKernel.R01340
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01340

namespace NOTTKernel.R01340
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01340

namespace NOTTKernel.R01340
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01340

namespace NOTTKernel.R01340
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01340

namespace NOTTKernel.R01340
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01340
