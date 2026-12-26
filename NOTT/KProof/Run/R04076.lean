import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,223],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007059074804,[],[[58713728487100000,3,5,6,5],[47064313575640000,7,6,7],[30909804561470000000,1,8],[1616235243062000000000,5,7,8],[7843416450000000,1,0],[7843416450000000,1,1],[7843416450000000,1,2],[7843416450000000,1,3],[7843416450000000,1,4],[7843416450000000,1,5],[7843416450000000,1,6],[7843416450000000,1,7]]⟩
def wire : List Int := (([9,2,-30232100040237,29,0,0,0,3097255189305,0,0,1,1,0,3096470847660,0,1,0,784341645,2,1,1,3151074615154,0,1,0,-53819425849,3,2,1,3150290273509,0,2,2,1568683290,1,-107638851698,5,2,1,3095686506015,0,1,1,1568683290,7,3,1,3149505931864] ++ ([0,2,5,-161458277547,3,2353024935,9,2,1,3095686506015,0,1,1,1568683290,11,3,1,3149505931864,0,2,9,-161458277547,3,2353024935,13,3,1,3094902164370,0,2,9,2353024935,5,2353024935,15,4,1,3148721590219,0,3,13,-215277703396,11,3137366580,7,3137366580,23,4] ++ [1,5934740347204,0,1,7,-11140937661360,31,5,1,5933956005559,0,2,23,3921708225,15,-13926172076700,34,2,1,2508549221145,0,1,2,1285050788018,35,3,1,2507764879500,0,2,34,2353024935,3,1927576182027,39,4,1,2506980537855,0,2,35,3137366580,7,2570101576036,43,4,1,2506980537855])) ++ ([0,2,35,3137366580,11,2570101576036,47,5,1,2506196196210,0,3,43,3921708225,39,3921708225,15,3212626970045,55,5,1,5292214953195,0,2,39,-13926172076700,23,3212626970045,63,6,1,5291430611550,0,3,55,4706049870,47,-16711406492040,31,3855152364054,95,6,1,644094077299,0,1,31,31739171569560] ++ ([127,7,1,1568683290,0,2,95,4497677758063,63,37029033497820,151,5,1,7407916876999,0,1,23,-7365882648975,159,6,1,7407132535354,0,2,151,4706049870,31,-8839059178770,183,6,1,6765391482990,0,2,151,3855152364054,55,-8839059178770,191,7,1,6764607141345,0,3,183,5490391515,159,4497677758063] ++ [63,-10312235708565,223,7,1,2117270607094,0,2,159,37029033497820,95,-10312235708565,255,8,1,1474745213085,0,3,223,5140203152072,191,42318895426080,127,-11785412238360,479,8,1,642525394009,0,1,223,11797961704680,511,9,1,0,0,2,479,5782728546081,255,13272706917765])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511],29,511,-30232100040237,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3097255189305,0,23045565147094,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,3096470847660,0,23586615935157,[(0, 784341645)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] [⟨2,3151074615154,0,23099384572943,[(0, -53819425849)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,3150290273509,0,23739556942017,[(2, 1568683290),(1, -107638851698)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3095686506015,0,23585047251867,[(1, 1568683290)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3149505931864,0,23801109296908,[(5, -161458277547),(3, 2353024935)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3095686506015,0,23585047251867,[(1, 1568683290)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3149505931864,0,23801109296908,[(9, -161458277547),(3, 2353024935)],[11,15,31,43,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3094902164370,0,23582694226932,[(9, 2353024935),(5, 2353024935)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3148721590219,0,23797971930328,[(13, -215277703396),(11, 3137366580),(7, 3137366580)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5934740347204,0,37728065715253,[(7, -11140937661360)],[23,31,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5933956005559,0,37724144007028,[(23, 3921708225),(15, -13926172076700)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2508549221145,0,21814333784925,[(2, 1285050788018)],[34,35,39,43,47,55,63,127,183,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,2507764879500,0,21811980759990,[(34, 2353024935),(3, 1927576182027)],[35,39,43,47,55,63,127,183,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2506980537855,0,21808843393410,[(35, 3137366580),(7, 2570101576036)],[39,47,55,63,127,183,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2506980537855,0,21808843393410,[(35, 3137366580),(11, 2570101576036)],[43,47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2506196196210,0,21804921685185,[(43, 3921708225),(39, 3921708225),(15, 3212626970045)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5292214953195,0,38521034227095,[(39, -13926172076700),(23, 3212626970045)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5291430611550,0,38516328177225,[(55, 4706049870),(47, -16711406492040),(31, 3855152364054)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,644094077299,0,5984972437468,[(31, 31739171569560)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1568683290,0,1487294679405,[(95, 4497677758063),(63, 37029033497820)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,7407916876999,0,54614429798451,[(23, -7365882648975)],[151,159,183,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,7407132535354,0,54609723748581,[(151, 4706049870),(31, -8839059178770)],[159,191,223,255,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6765391482990,0,55597092735360,[(151, 3855152364054),(55, -8839059178770)],[183,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6764607141345,0,55591602343845,[(183, 5490391515),(159, 4497677758063),(63, -10312235708565)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2117270607094,0,17580690250761,[(159, 37029033497820),(95, -10312235708565)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1474745213085,0,13272706917765,[(223, 5140203152072),(191, 42318895426080),(127, -11785412238360)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨27,642525394009,0,5782728546081,[(223, 11797961704680)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 5782728546081),(255, 13272706917765)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479]⟩
def initial : Sparse.Cells := [(28, 167, 111482445754456),(27, 25, -152126707044997),(26, 142, -1765683443175202),(25, 25, -447075749661997),(24, 66, -3346998624328238),(23, 12, -581924866504430),(22, 14, -722462155713176),(21, 3, -146530265507070),(20, 51, -292105221951687),(19, 11, -129585470124086),(18, 40, -1693155547079094),(17, 9, -367408525480592),(16, 20, -555251564821880),(15, 6, -169056756370382),(14, 6, -169056756370382),(13, 3, -85766668622165),(12, 1, -29000868678068),(11, 11, -478716357389246),(10, 3, -124432617560145),(9, 8, -242886128340176),(8, 2, -60454787980734),(7, 3, -91009804576065),(6, 1, -30229747015302),(5, 3, -91009804576065),(4, 1, -30229747015302),(3, 2, -60623305333086),(2, 1, -30285919466086),(1, 1, -30231315698592),(0, 1, -30232100040237)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨34,8,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R04076

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04076

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04076

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04076

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04076

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04076

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R04076

namespace NOTTKernel.R04076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,223],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04076
