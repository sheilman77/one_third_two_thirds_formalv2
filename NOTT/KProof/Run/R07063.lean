import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046668580389,[],[[47860639458490000,7,7,8],[41907824475800000,26,6,5000,37427],[250219846588600000000,26,8,20,177],[51853978210000000,1,0],[51853978210000000,1,1],[51853978210000000,1,2],[51853978210000000,1,3],[51853978210000000,1,4],[51853978210000000,1,5],[51853978210000000,1,6],[51853978210000000,1,7],[51853978210000000,1,8]]⟩
def wire : List Int := (([9,1,-43562794850679,28,0,0,0,5260604634539,0,0,1,1,1,5255419236718,0,1,0,5185397821,2,1,1,5255419236718,0,1,0,5185397821,3,2,1,5250233838897,0,2,2,10370795642,1,10370795642,5,2,1,5250233838897,0,1,1,10370795642,7,3,1,5245048441076] ++ ([0,2,5,15556193463,3,15556193463,11,3,1,6434624634817,0,1,3,-3553172387760,15,4,1,6429439236996,0,2,11,20741591284,7,-4737563183680,21,3,1,5245048441076,0,1,5,15556193463,23,4,1,5239863043255,0,2,21,20741591284,7,20741591284,31,5,1,6424253839175,0,2] ++ [23,-5921953979600,15,25926989105,43,4,1,6429439236996,0,1,11,20741591284,47,5,1,6424253839175,0,2,43,25926989105,15,25926989105,63,6,1,6419068441354,0,2,47,31112386926,31,31112386926,95,6,1,6209529318975,0,1,31,1288347121200,127,7,1,6204343921154,0,2,95,36297784747])) ++ ([63,1503071641400,191,7,1,438242903944,0,1,63,41865778761870,255,8,1,223518383744,0,2,191,1717796161600,127,47846604299280,267,4,1,6211106251073,0,1,11,894073534976,271,5,1,6205920853252,0,2,267,25926989105,15,1117591918720,287,6,1,6200735455431,0,2,271,31112386926,31,1341110302464] ++ ([299,5,1,6205920853252,0,2,267,25926989105,43,1117591918720,303,6,1,6200735455431,0,3,299,31112386926,271,31112386926,47,1341110302464,319,7,1,6195550057610,0,3,303,36297784747,287,36297784747,63,1564628686208,351,7,1,5986010935231,0,2,287,1503071641400,95,1564628686208,383,8,1,5980825537410] ++ [0,3,351,41483182568,319,1717796161600,127,1788147069952,447,8,1,214724520200,0,2,319,47846604299280,191,1788147069952,511,9,1,0,0,3,447,1932520681800,383,53827429836690,255,2011665453696])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511],28,511,-43562794850679,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5260604634539,0,39747458899158,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5255419236718,0,39742273501337,[(0, 5185397821)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511]⟩] [⟨2,5255419236718,0,39742273501337,[(0, 5185397821)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5250233838897,0,39731902705695,[(2, 10370795642),(1, 10370795642)],[3,7,11,15,23,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5250233838897,0,39731902705695,[(1, 10370795642)],[5,7,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5245048441076,0,39716346512232,[(5, 15556193463),(3, 15556193463)],[7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6434624634817,0,45664227480937,[(3, -3553172387760)],[11,15,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6429439236996,0,45643485889653,[(11, 20741591284),(7, -4737563183680)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5245048441076,0,39716346512232,[(5, 15556193463)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5239863043255,0,39695604920948,[(21, 20741591284),(7, 20741591284)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6424253839175,0,45617558900548,[(23, -5921953979600),(15, 25926989105)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6429439236996,0,45643485889653,[(11, 20741591284)],[43,47,63,127,191,255,299,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6424253839175,0,45617558900548,[(43, 25926989105),(15, 25926989105)],[47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6419068441354,0,45586446513622,[(47, 31112386926),(31, 31112386926)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6209529318975,0,49894567537723,[(31, 1288347121200)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,6204343921154,0,49858269752976,[(95, 36297784747),(63, 1503071641400)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨16,438242903944,0,3720667751752,[(63, 41865778761870)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,223518383744,0,2011665453696,[(191, 1717796161600),(127, 47846604299280)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,6211106251073,0,49872462141858,[(11, 894073534976)],[267,271,287,299,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6205920853252,0,49846535152753,[(267, 25926989105),(15, 1117591918720)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6200735455431,0,49815422765827,[(271, 31112386926),(31, 1341110302464)],[287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6205920853252,0,49846535152753,[(267, 25926989105),(43, 1117591918720)],[299,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,6200735455431,0,49815422765827,[(299, 31112386926),(271, 31112386926),(47, 1341110302464)],[303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6195550057610,0,49779124981080,[(303, 36297784747),(287, 36297784747),(63, 1564628686208)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5986010935231,0,53868913019258,[(287, 1503071641400),(95, 1564628686208)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5980825537410,0,53827429836690,[(351, 41483182568),(319, 1717796161600),(127, 1788147069952)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,214724520200,0,1932520681800,[(319, 47846604299280),(191, 1788147069952)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 1932520681800),(383, 53827429836690),(255, 2011665453696)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(27, 207, 1042550582930419),(26, 66, -4232093025176),(25, 100, -4500856896764850),(24, 25, -1136864269963011),(23, 50, -2326008973343378),(22, 18, -833239830869505),(21, 4, -184284976111734),(20, 16, -750021178179649),(19, 7, -325739937297873),(18, 2, -92412675020000),(17, 41, -45128059548891),(16, 16, -99163687765030),(15, 25, -1169614217851461),(14, 9, -424973896221634),(13, 16, -769016147954950),(12, 7, -332944925833332),(11, 2, -94159338907384),(10, 9, -436569020312434),(9, 4, -174043763489876),(8, 1, -43531682463753),(7, 5, -238967075849683),(6, 2, -94200822089952),(5, 3, -130595047391259),(4, 1, -43547238657216),(3, 2, -87094477314432),(2, 1, -43557609452858),(1, 1, -43557609452858),(0, 1, -43562794850679)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[1]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07063

namespace NOTTKernel.R07063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07063

namespace NOTTKernel.R07063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07063

namespace NOTTKernel.R07063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07063

namespace NOTTKernel.R07063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07063

namespace NOTTKernel.R07063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07063

namespace NOTTKernel.R07063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07063
