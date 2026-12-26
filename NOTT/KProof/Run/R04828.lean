import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,31,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011665194630,[],[[123237244776900000,3,3,4,3],[39385776853500000,4,5,6],[297419919967400000,4,6,7],[26997852920110000,7,7,8],[16273967357670000000,1,9],[1073555075707000000000,5,8,9],[11665194630000000,1,0],[11665194630000000,1,1],[11665194630000000,1,2],[11665194630000000,1,3],[11665194630000000,1,4],[11665194630000000,1,5],[11665194630000000,1,6],[11665194630000000,1,7],[11665194630000000,1,8]]⟩
def wire : List Int := ((([10,2,-15800512004483,36,0,0,0,1637895410929,0,0,1,1,0,1751339529109,0,1,0,-113444118180,2,1,1,1636728891466,0,1,0,1166519463,3,2,1,1778845855196,0,2,2,-284233927460,1,-55012652174,5,2,1,1750173009646,0,1,1,2333038926,7,3,1,1777679335733] ++ [0,2,5,-82518978261,3,3499558389,9,2,1,403189924235,0,1,1,2696299209748,11,3,1,430696250322,0,2,9,-82518978261,3,4044448814622,13,3,1,402023404772,0,2,9,3499558389,5,4044448814622,15,4,1,429529730859,0,3,13,-110025304348,11,4666077852,7,5392598419496,23,4]) ++ ([1,3254079811325,0,1,7,-5905601902368,31,5,1,3867038618225,0,2,23,-3064794034500,15,-17187544436830,35,3,1,1355148721649,0,1,3,1271091400641,39,4,1,1353982202186,0,2,35,4666077852,7,1694788534188,43,4,1,6999116775,0,2,35,5392598419496,11,1694788534188,47,5,1,5832597312] ++ [0,3,43,5832597315,39,6740748024370,15,2118485667735,55,5,1,2830382677778,0,2,39,-7382002377960,23,2118485667735,63,6,1,3443341484678,0,3,55,-3677752841400,47,-20625053324196,31,2542182801282,87,5,1,427377313438,0,1,23,14133512489435,95,6,1,1040336120338,0,2,87,-3677752841400,31,16960214987322])) ++ (([119,6,1,3680179891,0,2,87,2542182801282,55,16960214987322,127,7,1,616638986791,0,3,119,-4290711648300,95,2965879934829,63,19786917485209,159,6,1,3252732670360,0,1,31,3685835687190,191,7,1,2829035536813,0,2,159,2965879934829,63,4300141635055,223,7,1,426030172473,0,2,159,19786917485209] ++ [95,4300141635055,255,8,1,2333038926,0,3,223,3389577068376,191,22613619983096,127,4914447582920,287,6,1,4418547239359,0,1,31,-3309051726804,319,7,1,3994850105812,0,2,287,2965879934829,63,-3860560347938,351,7,1,1591844741472,0,2,287,19786917485209,95,-3860560347938,383,8,1,1168147607925,0,3]) ++ ([351,3389577068376,319,22613619983096,127,-4412068969072,415,7,1,3804241291494,0,2,287,4300141635055,159,-3860560347938,447,8,1,3380544157947,0,3,415,3389577068376,319,4914447582920,191,-4412068969072,479,8,1,977538793607,0,3,415,22613619983096,351,4914447582920,223,-4412068969072,511,9,1,553841660060,0,4,479,3813274201923] ++ [447,25440322480983,383,5528753530785,255,-4963577590206,991,9,1,423697133547,0,1,479,4984574940540,1023,10,1,0,0,2,991,4236971335470,511,5538416600600])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023],36,1023,-15800512004483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1637895410929,0,8852107999137,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,1751339529109,0,8965552117317,[(0, -113444118180)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,1636728891466,0,10111986772992,[(0, 1166519463)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,1778845855196,0,10396220700452,[(2, -284233927460),(1, -55012652174)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1750173009646,0,10704059932336,[(1, 2333038926)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1777679335733,0,11968668333363,[(5, -82518978261),(3, 3499558389)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,403189924235,0,6269252907569,[(1, 2696299209748)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,430696250322,0,6351771885830,[(9, -82518978261),(3, 4044448814622)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,402023404772,0,6659611117714,[(9, 3499558389),(5, 4044448814622)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,429529730859,0,6769636422062,[(13, -110025304348),(11, 4666077852),(7, 5392598419496)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3254079811325,0,17874270235731,[(7, -5905601902368)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3867038618225,0,25224772701147,[(23, -3064794034500),(15, -17187544436830)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1355148721649,0,10049581771138,[(3, 1271091400641)],[35,39,43,47,55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,1353982202186,0,10776787554376,[(35, 4666077852),(7, 1694788534188)],[39,47,55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6999116775,0,4656983351642,[(35, 5392598419496),(11, 1694788534188)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,5832597312,0,4651150754327,[(43, 5832597315),(39, 6740748024370),(15, 2118485667735)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2830382677778,0,18158789932336,[(39, -7382002377960),(23, 2118485667735)],[55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,3443341484678,0,25276204078523,[(55, -3677752841400),(47, -20625053324196),(31, 2542182801282)],[63,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,427377313438,0,3740757746296,[(23, 14133512489435)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1040336120338,0,8264557713825,[(87, -3677752841400),(31, 16960214987322)],[95,127,223,255,351,383,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,3680179891,0,1198574945014,[(87, 2542182801282),(55, 16960214987322)],[119,127,255,383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,616638986791,0,5489286593314,[(119, -4290711648300),(95, 2965879934829),(63, 19786917485209)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3252732670360,0,23751333563979,[(31, 3685835687190)],[159,191,223,255,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,2829035536813,0,23188458993490,[(159, 2965879934829),(63, 4300141635055)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,426030172473,0,3964416078770,[(159, 19786917485209),(95, 4300141635055)],[223,255,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2333038926,0,574839010394,[(223, 3389577068376),(191, 22613619983096),(127, 4914447582920)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,4418547239359,0,33922911344139,[(31, -3309051726804)],[287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,3994850105812,0,33680790114481,[(287, 2965879934829),(63, -3860560347938)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,1591844741472,0,14135993858930,[(287, 19786917485209),(95, -3860560347938)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,1168147607925,0,11067170131385,[(351, 3389577068376),(319, 22613619983096),(127, -4412068969072)],[383,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,3804241291494,0,31835166259106,[(287, 4300141635055),(159, -3860560347938)],[415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,3380544157947,0,30978739081583,[(415, 3389577068376),(319, 4914447582920),(191, -4412068969072)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,977538793607,0,9221546276010,[(415, 22613619983096),(351, 4914447582920),(223, -4412068969072)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,553841660060,0,5538416600600,[(479, 3813274201923),(447, 25440322480983),(383, 5528753530785),(255, -4963577590206)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨34,423697133547,0,4236971335470,[(479, 4984574940540)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,0,0,0,[(991, 4236971335470),(511, 5538416600600)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(35, 532, 705149807685784),(34, 72, -213300285954941),(33, 460, -1934283478789115),(32, 72, -572189681673821),(31, 118, -3065002044643782),(30, 22, -604748663797187),(29, 135, -1399115825104071),(28, 25, -334346856083391),(27, 48, -1468913992370123),(26, 11, -343263909754704),(25, 135, -250788474640056),(24, 25, -143153266767555),(23, 48, -1090024257445448),(22, 11, -266320148200770),(21, 62, -492499886466101),(20, 11, -48815101555454),(19, 14, -154691193794854),(18, 3, -23355959371336),(17, 37, -1015434029024832),(16, 8, -168767410486540),(15, 18, -167093306025806),(14, 5, -50904629393728),(13, 5, -72456358760304),(12, 2, -29510365386035),(11, 11, -306864340759860),(10, 3, -65756496839641),(9, 8, -94413106322079),(8, 2, -25081331623641),(7, 3, -37263826449249),(6, 1, -13217656912915),(5, 3, -48039691132537),(4, 1, -15911623083737),(3, 2, -32052548187317),(2, 1, -15799345485020),(1, 1, -15913956122663),(0, 1, -15800512004483)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,93,[]⟩]
def batchB001 : List Choice := [⟨3,73,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,25,[]⟩]
def batchB004 : List Choice := [⟨9,92,[]⟩]
def batchB005 : List Choice := [⟨11,34,[]⟩,⟨13,25,[]⟩,⟨15,16,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨35,25,[]⟩,⟨39,15,[]⟩,⟨43,10,[]⟩,⟨47,7,[]⟩,⟨55,7,[]⟩,⟨63,4,[]⟩]
def batchB016 : List Choice := [⟨87,26,[]⟩,⟨95,12,[]⟩,⟨119,8,[]⟩,⟨127,4,[]⟩,⟨159,2,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB010 batchB016)))⟩
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB010 passB016)))
end NOTTKernel.R04828

namespace NOTTKernel.R04828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,31,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04828
