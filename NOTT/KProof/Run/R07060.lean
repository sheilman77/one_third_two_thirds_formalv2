import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048059156305,[],[[19813357276700000,4,6,7],[47914008039340000,7,7,8],[50104656233000000000,25,8,100,943],[53399062560000000,1,0],[53399062560000000,1,1],[53399062560000000,1,2],[53399062560000000,1,3],[53399062560000000,1,4],[53399062560000000,1,5],[53399062560000000,1,6],[53399062560000000,1,7],[53399062560000000,1,8]]⟩
def wire : List Int := (([9,1,-43884940172662,31,0,0,0,5058524779602,0,0,1,1,1,5053184873346,0,1,0,5339906256,2,1,1,5053184873346,0,1,0,5339906256,3,2,1,6238747636908,0,2,2,-2371125527124,1,-2371125527124,5,2,1,5047844967090,0,1,1,10679812512,7,3,1,6233407730652] ++ ([0,2,5,-3556688290686,3,16019718768,11,3,1,6233407730652,0,1,3,16019718768,15,4,1,6228067824396,0,2,11,21359625024,7,21359625024,21,3,1,5042505060834,0,1,5,16019718768,23,4,1,6228067824396,0,2,21,-4742251054248,7,21359625024,31,5,1,6237152042238,0,2] ++ [23,-45421089210,15,-45421089210,43,4,1,6228067824396,0,1,11,21359625024,47,5,1,6222727918140,0,2,43,26699531280,15,26699531280,63,6,1,6246236260080,0,2,47,-141050051640,31,-54505307052,95,6,1,6019254439118,0,1,31,1307385618720,127,7,1,6028338656960,0,2,95,-63589524894])) ++ (([63,1525283221840,191,7,1,442302328742,0,1,63,40627537519366,255,8,1,224404725622,0,2,191,1743180824960,127,46431471450704,259,3,1,6014342911286,0,1,3,673214176866,263,4,1,6009003005030,0,2,259,21359625024,7,897618902488,267,4,1,6009003005030,0,2,259,21359625024,11,897618902488] ++ [271,5,1,6003663098774,0,3,267,26699531280,263,26699531280,15,1122023628110,279,5,1,6003663098774,0,2,263,26699531280,23,1122023628110,287,6,1,6012747316616,0,3,279,-54505307052,271,-54505307052,31,1346428353732,299,5,1,6003663098774,0,2,267,26699531280,43,1122023628110,303,6,1,5998323192518]) ++ ([0,3,299,32039437536,271,32039437536,47,1346428353732,319,7,1,6021831534458,0,3,303,-164558393580,287,-63589524894,63,1570833079354,351,7,1,5794849713496,0,2,287,1525283221840,95,1570833079354,383,8,1,5803933931338,0,3,351,-72673742736,319,1743180824960,127,1795237804976,447,8,1,217897603120,0,2] ++ [319,46431471450704,191,1795237804976,511,9,1,0,0,3,447,1961078428080,383,52235405382042,255,2019642530598])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447,511],31,511,-43884940172662,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5058524779602,0,39573715739448,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5053184873346,0,39568375833192,[(0, 5339906256)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩] [⟨2,5053184873346,0,41935757048730,[(0, 5339906256)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6238747636908,0,44306882575854,[(2, -2371125527124),(1, -2371125527124)],[3,7,11,15,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5047844967090,0,39557696020680,[(1, 10679812512)],[5,7,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6233407730652,0,44290862857086,[(5, -3556688290686),(3, 16019718768)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6233407730652,0,44290862857086,[(3, 16019718768)],[11,15,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6228067824396,0,44269503232062,[(11, 21359625024),(7, 21359625024)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5042505060834,0,39541676301912,[(5, 16019718768)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6228067824396,0,44283927356160,[(21, -4742251054248),(7, 21359625024)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6237152042238,0,44329348445370,[(23, -45421089210),(15, -45421089210)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,6228067824396,0,44269503232062,[(11, 21359625024)],[43,47,63,127,191,255,299,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6222727918140,0,44242803700782,[(43, 26699531280),(15, 26699531280)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6246236260080,0,44383853752422,[(47, -141050051640),(31, -54505307052)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6019254439118,0,48387524456408,[(31, 1307385618720)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,6028338656960,0,48451113981302,[(95, -63589524894),(63, 1525283221840)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,442302328742,0,3756316233056,[(63, 40627537519366)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,224404725622,0,2019642530598,[(191, 1743180824960),(127, 46431471450704)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,6014342911286,0,48308090079044,[(3, 673214176866)],[259,263,267,271,279,287,299,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6009003005030,0,48286730454020,[(259, 21359625024),(7, 897618902488)],[263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,6009003005030,0,48286730454020,[(259, 21359625024),(11, 897618902488)],[267,271,287,299,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6003663098774,0,48260030922740,[(267, 26699531280),(263, 26699531280),(15, 1122023628110)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,6003663098774,0,48274455046838,[(263, 26699531280),(23, 1122023628110)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6012747316616,0,48328960353890,[(279, -54505307052),(271, -54505307052),(31, 1346428353732)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨24,6003663098774,0,48260030922740,[(267, 26699531280),(43, 1122023628110)],[299,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,5998323192518,0,48227991485204,[(299, 32039437536),(271, 32039437536),(47, 1346428353732)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,6021831534458,0,48392549878784,[(303, -164558393580),(287, -63589524894),(63, 1570833079354)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,5794849713496,0,52162731639306,[(287, 1525283221840),(95, 1570833079354)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,5803933931338,0,52235405382042,[(351, -72673742736),(319, 1743180824960),(127, 1795237804976)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,217897603120,0,1961078428080,[(319, 46431471450704),(191, 1795237804976)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 1961078428080),(383, 52235405382042),(255, 2019642530598)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(30, 273, 1414304582080138),(29, 91, 3986896406702),(28, 141, -6175226716037618),(27, 41, -1805234909860342),(26, 75, -3410070019831794),(25, 27, -1222802137212330),(24, 6, -271862325845964),(23, 32, -1458855422712084),(22, 9, -412118969809486),(21, 14, -636508167494186),(20, 4, -181786478327828),(19, 5, -228314468169920),(18, 2, -91155023233328),(17, 41, -40911237866666),(16, 16, -97027247443920),(15, 25, -1132561669889706),(14, 9, -409326047961324),(13, 16, -747067847753776),(12, 7, -324497431099024),(11, 2, -92426692899476),(10, 9, -421092518529804),(9, 4, -188426093808406),(8, 1, -43852900735126),(7, 5, -232257634918508),(6, 2, -92469412149524),(5, 3, -139895020894104),(4, 1, -43868920453894),(3, 2, -92501451587060),(2, 1, -43879600266406),(1, 1, -43879600266406),(0, 1, -43884940172662)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07060

namespace NOTTKernel.R07060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07060

namespace NOTTKernel.R07060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07060

namespace NOTTKernel.R07060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07060

namespace NOTTKernel.R07060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07060

namespace NOTTKernel.R07060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07060

namespace NOTTKernel.R07060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07060
