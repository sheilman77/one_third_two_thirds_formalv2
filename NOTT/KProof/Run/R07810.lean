import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003456988443,[],[[264956876559600000,4,6,7],[32486096808640000,7,7,8],[205091077677000000000,26,8,20,177],[3841098270000000,1,0],[3841098270000000,1,1],[3841098270000000,1,2],[3841098270000000,1,3],[3841098270000000,1,4],[3841098270000000,1,5],[3841098270000000,1,6],[3841098270000000,1,7],[3841098270000000,1,8]]⟩
def wire : List Int := (([9,1,-34210415597210,20,0,0,0,4105278541981,0,0,1,1,1,4104894432154,0,1,0,384109827,2,1,1,4104894432154,0,1,0,384109827,3,2,1,4104510322327,0,2,2,768219654,1,768219654,5,2,1,4104510322327,0,1,1,768219654,7,3,1,4104126212500] ++ [0,2,5,1152329481,3,1152329481,15,4,1,4103742102673,0,1,7,1536439308,23,4,1,4103742102673,0,1,7,1536439308,31,5,1,4296246598982,0,2,23,-962522481545,15,-962522481545,47,5,1,4910799929025,0,1,15,-4035289131760,63,6,1,5296193031470,0,2,47,-2312358614670]) ++ ([31,-5999678594928,95,6,1,1453405117424,0,1,31,17057048889348,127,7,1,2453351549912,0,2,95,-6999625027416,63,19899890370906,191,7,1,3696437464061,0,1,63,11198288971863,255,8,1,853595982503,0,2,191,22742731852464,127,12798044539272,303,6,1,4057203946522,0,1,47,5121575895018,319,7] ++ [1,4442597048967,0,2,303,-2697751717115,63,5975171877521,383,8,1,1599755567409,0,2,319,22742731852464,127,6828767860024,447,8,1,2842841481558,0,2,319,12798044539272,191,6828767860024,511,9,1,0,0,3,447,25585573334022,383,14397800106681,255,7682363842527]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,303,319,383,447,511],20,511,-34210415597210,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4105278541981,0,29579150860456,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨1,4104894432154,0,29578766750629,[(0, 384109827)],[1,3,5,7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,4104894432154,0,29578766750629,[(0, 384109827)],[2,3,7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨3,4104510322327,0,29577998530975,[(2, 768219654),(1, 768219654)],[3,7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4104510322327,0,29577998530975,[(1, 768219654)],[5,7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4104126212500,0,29576846201494,[(5, 1152329481),(3, 1152329481)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4103742102673,0,29575309762186,[(7, 1536439308)],[15,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4103742102673,0,29575309762186,[(7, 1536439308)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4296246598982,0,30537832243731,[(23, -962522481545),(15, -962522481545)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4910799929025,0,38067940138035,[(15, -4035289131760)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5296193031470,0,40380298752705,[(47, -2312358614670),(31, -5999678594928)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1453405117424,0,13480783354383,[(31, 17057048889348)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2453351549912,0,20480408381799,[(95, -6999625027416),(63, 19899890370906)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,3696437464061,0,30425095694991,[(63, 11198288971863)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,853595982503,0,7682363842527,[(191, 22742731852464),(127, 12798044539272)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4057203946522,0,34442780242030,[(47, 5121575895018)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,4442597048967,0,37140531959145,[(303, -2697751717115),(63, 5975171877521)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1599755567409,0,14397800106681,[(319, 22742731852464),(127, 6828767860024)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,2842841481558,0,25585573334022,[(319, 12798044539272),(191, 6828767860024)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 25585573334022),(383, 14397800106681),(255, 7682363842527)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(19, 72, 36469461912435),(18, 21, -475208165879631),(17, 27, -387254937081114),(16, 12, -422352891649290),(15, 3, -99360863207046),(14, 24, -211481810242317),(13, 9, -267890719441821),(12, 15, -340246345561752),(11, 6, -108672288546822),(10, 9, -368675320188588),(9, 3, -114725590892100),(8, 6, -211014581882910),(7, 3, -102619723496820),(6, 3, -102619723496820),(5, 3, -102624332814744),(4, 1, -34209263267729),(3, 2, -68418526535458),(2, 1, -34210031487383),(1, 1, -34210031487383),(0, 1, -34210415597210)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,3,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07810

namespace NOTTKernel.R07810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07810

namespace NOTTKernel.R07810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07810

namespace NOTTKernel.R07810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07810

namespace NOTTKernel.R07810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07810

namespace NOTTKernel.R07810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07810

namespace NOTTKernel.R07810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07810
