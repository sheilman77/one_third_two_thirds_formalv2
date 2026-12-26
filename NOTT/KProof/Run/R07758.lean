import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055111154760,[],[[22689071114700000,3,6,7,6],[49821068077770000,7,7,8],[479100248107600000,6,8],[61234616400000000,1,0],[61234616400000000,1,1],[61234616400000000,1,2],[61234616400000000,1,3],[61234616400000000,1,4],[61234616400000000,1,5],[61234616400000000,1,6],[61234616400000000,1,7],[61234616400000000,1,8]]⟩
def wire : List Int := (([9,3,-46749513230416,32,0,0,0,4846113635833,0,0,1,1,1,6523856052007,0,1,0,-1677742416174,2,1,1,4839990174193,0,1,0,6123461640,3,2,1,6517732590367,0,2,2,-3355484832348,1,12246923280,5,2,1,6517732590367,0,1,1,12246923280,7,3,1,6511609128727] ++ ([0,2,5,18370384920,3,18370384920,15,4,1,6526586503224,0,1,7,-59909497988,23,4,1,6505485667087,0,1,7,24493846560,31,5,1,6520463041584,0,2,23,-74886872485,15,30617308200,47,5,1,6520463041584,0,1,15,30617308200,63,6,1,6514339579944,0,2,47,36740769840] ++ [31,36740769840,79,5,1,6272471494301,0,1,15,1270575044615,95,6,1,6266348032661,0,2,79,36740769840,31,1524690053538,111,6,1,6266348032661,0,2,79,36740769840,47,1524690053538,127,7,1,6260224571021,0,3,111,42864231480,95,42864231480,63,1778805062461,191,7,1,514697374602,0,1])) ++ (([63,41997495437394,255,8,1,260582365679,0,2,191,2032920071384,127,47997137642736,257,2,1,6263273686328,0,1,1,521164731358,259,3,1,6257150224688,0,2,257,18370384920,3,781747097037,261,3,1,6257150224688,0,2,257,18370384920,5,781747097037,263,4,1,6251026763048,0,3,261,24493846560] ++ [259,24493846560,7,1042329462716,271,5,1,6266004137545,0,2,263,-74886872485,15,1302911828395,279,5,1,6244903301408,0,2,263,30617308200,23,1302911828395,287,6,1,6259880675905,0,3,279,-89864246982,271,36740769840,31,1563494194074,303,6,1,6259880675905,0,2,271,36740769840,47,1563494194074,319,7]) ++ ([1,6253757214265,0,3,303,42864231480,287,42864231480,63,1824076559753,335,6,1,6011889128622,0,2,271,1524690053538,79,1563494194074,351,7,1,6005765666982,0,3,335,42864231480,287,1778805062461,95,1824076559753,367,7,1,6005765666982,0,3,335,42864231480,303,1778805062461,111,1824076559753,383,8,1,5999642205342] ++ [0,4,367,48987693120,351,48987693120,319,2032920071384,127,2084658925432,447,8,1,254115008923,0,2,319,47997137642736,191,2084658925432,511,9,1,0,0,3,447,2287035080307,383,53996779848078,255,2345241291111])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,257,259,261,263,271,279,287,303,319,335,351,367,383,447,511],32,511,-46749513230416,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4846113635833,0,43024546201260,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,257,259,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,6523856052007,0,46386154495248,[(0, -1677742416174)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,257,259,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,4839990174193,0,43018422739620,[(0, 6123461640)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6517732590367,0,46373907571968,[(2, -3355484832348),(1, 12246923280)],[3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6517732590367,0,46373907571968,[(1, 12246923280)],[5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6511609128727,0,46355537187048,[(5, 18370384920),(3, 18370384920)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,6526586503224,0,46436547521173,[(7, -59909497988)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6505485667087,0,46331043340488,[(7, 24493846560)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,6520463041584,0,46405930212973,[(23, -74886872485),(15, 30617308200)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6520463041584,0,46405930212973,[(15, 30617308200)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6514339579944,0,46369189443133,[(47, 36740769840),(31, 36740769840)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6272471494301,0,50421983935167,[(15, 1270575044615)],[79,95,111,127,255,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6266348032661,0,50385243165327,[(79, 36740769840),(31, 1524690053538)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6266348032661,0,50385243165327,[(79, 36740769840),(47, 1524690053538)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6260224571021,0,50342378933847,[(111, 42864231480),(95, 42864231480),(63, 1778805062461)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,514697374602,0,4371694005739,[(63, 41997495437394)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,260582365679,0,2345241291111,[(191, 2032920071384),(127, 47997137642736)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6263273686328,0,50310654247221,[(1, 521164731358)],[257,259,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,6257150224688,0,50292283862301,[(257, 18370384920),(3, 781747097037)],[259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,6257150224688,0,50292283862301,[(257, 18370384920),(5, 781747097037)],[261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6251026763048,0,50267790015741,[(261, 24493846560),(259, 24493846560),(7, 1042329462716)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,6266004137545,0,50363777724363,[(263, -74886872485),(15, 1302911828395)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6244903301408,0,50237172707541,[(263, 30617308200),(23, 1302911828395)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,6259880675905,0,50327036954523,[(279, -89864246982),(271, 36740769840),(31, 1563494194074)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6259880675905,0,50327036954523,[(271, 36740769840),(47, 1563494194074)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,6253757214265,0,50284172723043,[(303, 42864231480),(287, 42864231480),(63, 1824076559753)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,6011889128622,0,54088631772678,[(271, 1524690053538),(79, 1563494194074)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6005765666982,0,54045767541198,[(335, 42864231480),(287, 1778805062461),(95, 1824076559753)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6005765666982,0,54045767541198,[(335, 42864231480),(303, 1778805062461),(111, 1824076559753)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5999642205342,0,53996779848078,[(367, 48987693120),(351, 48987693120),(319, 2032920071384),(127, 2084658925432)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,254115008923,0,2287035080307,[(319, 47997137642736),(191, 2084658925432)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 2287035080307),(383, 53996779848078),(255, 2345241291111)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,257,259,261,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(31, 253, 1467170399125130),(30, 60, -27566465491678),(29, 160, -7329495826305201),(28, 34, -1568172625207346),(27, 51, -2350201039060929),(26, 14, -649506995052899),(25, 51, -2431542266569753),(24, 14, -669594310382822),(23, 28, -1339547334979973),(22, 11, -526630040491812),(21, 11, -527727283970936),(20, 8, -383983415089293),(19, 2, -95520982156585),(18, 3, -144838109660672),(17, 1, -47906090915232),(16, 33, -29867152195554),(15, 9, -62640149030349),(14, 24, -1137454587233325),(13, 6, -285519149245317),(12, 9, -427970039055462),(11, 3, -143241784253103),(10, 9, -440617607966895),(9, 3, -146961657462348),(8, 6, -293986617433107),(7, 3, -146800299353304),(6, 3, -147053509386948),(5, 3, -146873780892984),(4, 1, -48415008723310),(3, 2, -98513883324434),(2, 1, -46743389768776),(1, 1, -48427255646590),(0, 1, -46749513230416)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07758

namespace NOTTKernel.R07758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07758

namespace NOTTKernel.R07758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07758

namespace NOTTKernel.R07758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07758

namespace NOTTKernel.R07758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07758

namespace NOTTKernel.R07758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07758

namespace NOTTKernel.R07758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07758
