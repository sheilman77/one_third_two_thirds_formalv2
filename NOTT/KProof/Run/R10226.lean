import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005825365335,[],[[220851841429800000,0,6,7],[6522081966180000,7,3,4],[16450419103900000,7,5,6],[150507036632200000,3,6,7,6],[18318825494320000,7,7,8],[10786392814700000000,32,8,200,1849,9245,3],[6472628150000000,1,0],[6472628150000000,1,1],[6472628150000000,1,2],[6472628150000000,1,3],[6472628150000000,1,4],[6472628150000000,1,5],[6472628150000000,1,6],[6472628150000000,1,7],[6472628150000000,1,8]]⟩
def wire : List Int := (([9,7,-18335150394573,27,0,0,0,2163103928271,0,0,1,1,0,2162456665456,0,1,0,647262815,2,1,0,2162456665456,0,1,0,647262815,3,2,1,2161809402641,0,2,2,1294525630,1,1294525630,5,2,1,2161809402641,0,1,1,1294525630,7,3,1,2872115197992] ++ ([0,2,5,-2130917386053,3,-2130917386053,15,4,1,2057153391290,0,1,7,3259847226808,23,4,1,3978990539457,0,1,7,-4427501365860,31,5,1,3164028732755,0,2,23,4074809033510,15,-5534376707325,47,5,1,2589051258,0,1,15,10272821700160,63,6,1,1109464392723,0,2,47,-6641252048790] ++ [31,12327386040192,71,4,1,2871467935178,0,1,7,2589051256,79,5,1,2056506128476,0,2,71,4074809033510,15,3236314070,87,5,1,3978343276643,0,2,71,-5534376707325,23,3236314070,95,6,1,3163381469941,0,3,87,4889770840212,79,-6641252048790,31,3883576884,111,6,1,1941788444,0,2])) ++ ([79,12327386040192,47,3883576884,127,7,1,1108817129909,0,3,111,-7748127390255,95,14381950380224,63,4530839698,191,7,1,326690539137,0,1,63,7687935389400,255,8,1,326043276323,0,2,191,5178102512,127,6262190828688,279,5,1,3652947263134,0,1,23,1630216381615,287,6,1,2837985456432,0,2] ++ ([279,4889770840212,31,1956259657938,319,7,1,783421116400,0,2,287,14381950380224,63,2282302934261,343,6,1,3652300000320,0,2,279,3883576884,87,1956259657938,351,7,1,2837338193618,0,3,343,5704732646914,287,4530839698,95,2282302934261,383,8,1,782773853586,0,3,351,16436514720256,319,5178102512,127,2608346210584] ++ [447,8,1,647262814,0,2,319,8470709242986,191,2608346210584,511,9,1,0,0,3,447,5825365326,383,7044964682274,255,2934389486907])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447,511],27,511,-18335150394573,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2163103928271,0,12856029831584,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,2162456665456,0,12855382568769,[(0, 647262815)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447,511]⟩] [⟨2,2162456665456,0,12855382568769,[(0, 647262815)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,2161809402641,0,12854088043139,[(2, 1294525630),(1, 1294525630)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2161809402641,0,12854088043139,[(1, 1294525630)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2872115197992,0,14985005429192,[(5, -2130917386053),(3, -2130917386053)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,2057153391290,0,11725158202384,[(7, 3259847226808)],[15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3978990539457,0,25603306228995,[(7, -4427501365860)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3164028732755,0,21528497195485,[(23, 4074809033510),(15, -5534376707325)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,2589051258,0,1452336502224,[(15, 10272821700160)],[47,63,111,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1109464392723,0,9201111155293,[(47, -6641252048790),(31, 12327386040192)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,2871467935178,0,17850647999042,[(7, 2589051256)],[71,79,87,95,111,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2056506128476,0,13775838965532,[(71, 4074809033510),(15, 3236314070)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3978343276643,0,28468301536031,[(71, -5534376707325),(23, 3236314070)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3163381469941,0,23578530695819,[(87, 4889770840212),(79, -6641252048790),(31, 3883576884)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1941788444,0,1448452925340,[(79, 12327386040192),(47, 3883576884)],[111,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1108817129909,0,9196580315595,[(111, -7748127390255),(95, 14381950380224),(63, 4530839698)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,326690539137,0,2614171575910,[(63, 7687935389400)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,326043276323,0,2934389486907,[(191, 5178102512),(127, 6262190828688)],[255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,3652947263134,0,26321864005222,[(23, 1630216381615)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2837985456432,0,21432093165010,[(279, 4889770840212),(31, 1956259657938)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,783421116400,0,7050142784786,[(287, 14381950380224),(63, 2282302934261)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,3652300000320,0,29186212049444,[(279, 3883576884),(87, 1956259657938)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2837338193618,0,23481479402530,[(343, 5704732646914),(287, 4530839698),(95, 2282302934261)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,782773853586,0,7044964682274,[(351, 16436514720256),(319, 5178102512),(127, 2608346210584)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,647262814,0,5825365326,[(319, 8470709242986),(191, 2608346210584)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 5825365326),(383, 7044964682274),(255, 2934389486907)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(26, 162, 166354071758277),(25, 27, 26233331766180),(24, 90, -473000109716430),(23, 36, -686835130318824),(22, 9, -210687938327661),(21, 18, -121485736514880),(20, 9, -174043783852701),(19, 3, -69784232929278),(18, 45, -153130783470750),(17, 9, -28228813987944),(16, 36, -350387442238182),(15, 9, -47581715299989),(14, 18, -394568232334668),(13, 6, -152652914076663),(12, 6, -100763311076154),(11, 3, -61384610822775),(10, 9, -97420232492544),(9, 3, -20794371195639),(8, 6, -130666421391687),(7, 3, -74674882074123),(6, 3, -51612836296119),(5, 3, -61392377976543),(4, 1, -18333208606128),(3, 2, -36666417212256),(2, 1, -18334503131758),(1, 1, -18334503131758),(0, 1, -18335150394573)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,26,[]⟩,⟨7,19,[]⟩,⟨15,14,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB006 : List Choice := [⟨47,13,[12]⟩,⟨63,1,[]⟩,⟨71,3,[]⟩,⟨79,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,3,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R10226

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10226

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10226

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10226

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10226

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10226

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R10226

namespace NOTTKernel.R10226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10226
