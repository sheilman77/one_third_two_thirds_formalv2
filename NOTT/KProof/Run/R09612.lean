import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027986271508,[],[[231783083583900000,4,4,5],[141547461237550000,2,6,7],[25333891035720000,7,7,8],[231783083583900000,6,8],[31095857230000000,1,0],[31095857230000000,1,1],[31095857230000000,1,2],[31095857230000000,1,3],[31095857230000000,1,4],[31095857230000000,1,5],[31095857230000000,1,6],[31095857230000000,1,7],[31095857230000000,1,8]]⟩
def wire : List Int := (([9,7,-20802593600146,29,0,0,0,2345817107343,0,0,1,1,0,2342707521620,0,1,0,3109585723,2,1,0,2342707521620,0,1,0,3109585723,3,2,1,3184830065323,0,2,2,-1684245087406,1,-1684245087406,5,2,1,2508336020747,0,1,1,-331256998254,7,3,1,3350458564450] ++ ([0,2,5,-2526367631109,3,-496885497381,11,3,1,3181720479600,0,1,3,9328757169,15,4,1,3516087063577,0,2,11,-1337466335908,7,-662513996508,21,3,1,18657514336,0,1,5,7469035519233,23,4,1,860780058039,0,2,21,-3368490174812,7,9958714025644,31,5,1,1026408557166,0,2] ++ [23,-828142495635,15,12448392532055,47,5,1,5662070228844,0,1,15,-10729915826335,63,6,1,3172391722433,0,2,47,14938071038466,31,-12875898991602,111,6,1,2828011418370,0,1,47,17004352862844,127,7,1,338332911959,0,2,111,17427749544877,63,19838411673318,191,7,1,2837168396197,0,1,63,2346563283652])) ++ ([255,8,1,3109585723,0,2,191,22672470483792,127,2681786609888,259,3,1,3181720479600,0,1,3,9328757169,263,4,1,3347348978727,0,2,259,-662513996508,7,12438342892,267,4,1,3178610893877,0,2,259,12438342892,11,12438342892,271,5,1,3512977477854,0,3,267,-1671832919885,263,-828142495635] ++ ([15,15547928615,279,5,1,857670472316,0,2,263,12448392532055,23,15547928615,287,6,1,1023298971443,0,3,279,-993770994762,271,14938071038466,31,18657514338,303,6,1,5658960643121,0,2,271,-12875898991602,47,18657514338,319,7,1,3169282136710,0,3,303,17427749544877,287,-15021882156869,63,21767100061,367,7] ++ [1,2824901832647,0,2,303,19838411673318,111,21767100061,383,8,1,335223326236,0,3,367,19917428051288,319,22672470483792,127,24876685784,447,8,1,2834058810474,0,2,319,2681786609888,191,24876685784,511,9,1,0,0,3,447,25506529294266,383,3017009936124,255,27986271507])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,259,263,267,271,279,287,303,319,367,383,447,511],29,511,-20802593600146,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2345817107343,0,12616540999366,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,259,263,267,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2342707521620,0,12613431413643,[(0, 3109585723)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,259,263,267,271,279,287,303,319,367,383,447,511]⟩] [⟨2,2342707521620,0,16621726508333,[(0, 3109585723)],[2,3,7,11,15,23,31,47,63,111,127,191,255,259,263,267,271,279,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,3184830065323,0,18305971595739,[(2, -1684245087406),(1, -1684245087406)],[3,7,11,15,23,31,47,63,111,127,191,255,259,263,267,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2508336020747,0,12944688411897,[(1, -331256998254)],[5,7,15,21,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3350458564450,0,18802857093120,[(5, -2526367631109),(3, -496885497381)],[7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3181720479600,0,20783211759258,[(3, 9328757169)],[11,15,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3516087063577,0,22120678095166,[(11, -1337466335908),(7, -662513996508)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,18657514336,0,5475652892664,[(5, 7469035519233)],[21,23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,860780058039,0,8844143067476,[(21, -3368490174812),(7, 9958714025644)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1026408557166,0,9672285563111,[(23, -828142495635),(15, 12448392532055)],[31,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5662070228844,0,37141875289116,[(15, -10729915826335)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,3172391722433,0,22548184554713,[(47, 14938071038466),(31, -12875898991602)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2828011418370,0,20137522426272,[(47, 17004352862844)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,338332911959,0,2709772881395,[(111, 17427749544877),(63, 19838411673318)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2837168396197,0,22700456755299,[(63, 2346563283652)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,3109585723,0,27986271507,[(191, 22672470483792),(127, 2681786609888)],[255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3181720479600,0,21459705803832,[(3, 9328757169)],[259,263,267,271,279,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3347348978727,0,22122219800340,[(259, -662513996508),(7, 12438342892)],[263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3178610893877,0,23933836381628,[(259, 12438342892),(11, 12438342892)],[267,271,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3512977477854,0,25605669301513,[(267, -1671832919885),(263, -828142495635),(15, 15547928615)],[271,287,303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,857670472316,0,9673827268285,[(263, 12448392532055),(23, 15547928615)],[279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1023298971443,0,10667598263047,[(279, -993770994762),(271, 14938071038466),(31, 18657514338)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5658960643121,0,42772849660730,[(271, -12875898991602),(47, 18657514338)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,3169282136710,0,25689480419916,[(303, 17427749544877),(287, -15021882156869),(63, 21767100061)],[319,383,447,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2824901832647,0,22934437987412,[(303, 19838411673318),(111, 21767100061)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,335223326236,0,3017009936124,[(367, 19917428051288),(319, 22672470483792),(127, 24876685784)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,2834058810474,0,25506529294266,[(319, 2681786609888),(191, 24876685784)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 25506529294266),(383, 3017009936124),(255, 27986271507)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,259,263,267,271,279,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(28, 220, 668894300026788),(27, 79, -1655493491406828),(26, 108, -33339064336545),(25, 24, -399549878562697),(24, 65, -1531865240616362),(23, 19, -688731107845723),(22, 32, -362721344499058),(21, 9, -110323088554661),(20, 14, -335682617210444),(19, 4, -89847848007072),(18, 5, -115854851495866),(17, 2, -44948800689320),(16, 33, 15950421462024),(15, 14, -298292654034162),(14, 19, -54125456864774),(13, 5, -87857428010321),(12, 14, -331144540005290),(11, 5, -172879192324541),(10, 9, -117072611948661),(9, 4, -56772391433530),(8, 1, -13661705493444),(7, 5, -119229613192866),(6, 2, -44948800689320),(5, 3, -69618337842206),(4, 1, -21130741012677),(3, 2, -44967458203658),(2, 1, -20799484014423),(1, 1, -20799484014423),(0, 1, -20802593600146)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,16,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,16,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,2,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,2,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09612

namespace NOTTKernel.R09612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09612

namespace NOTTKernel.R09612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09612

namespace NOTTKernel.R09612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09612

namespace NOTTKernel.R09612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09612

namespace NOTTKernel.R09612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09612

namespace NOTTKernel.R09612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09612
