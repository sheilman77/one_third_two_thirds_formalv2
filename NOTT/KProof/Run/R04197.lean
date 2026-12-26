import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015717283976,[],[[69299726619100000,3,3,4,3],[46535013669040000,7,4,5],[28776446799140000000,1,7],[1777821347488000000000,5,5,7],[19646604970000000,1,0],[19646604970000000,1,1],[19646604970000000,1,2],[19646604970000000,1,3],[19646604970000000,1,4],[19646604970000000,1,5],[19646604970000000,1,6]]⟩
def wire : List Int := (([8,2,-25152126702725,22,0,0,0,2891397303391,0,0,1,1,0,2953881388650,0,1,0,-62484085259,2,1,1,5823881755126,0,1,0,-2932484451735,3,2,1,5886365840385,0,2,2,-124968170518,1,-5864968903470,5,2,1,2951916728153,0,1,1,3929320994,7,3,1,5884401179888] ++ [0,2,5,-8797453355205,3,5893981491,9,2,1,2194470716207,0,1,1,1518821344886,11,3,1,5126955167942,0,2,9,-8797453355205,3,2278232017329,13,3,1,2192506055710,0,2,9,5893981491,5,2278232017329,15,4,1,5124990507445,0,3,13,-11729937806940,11,7858641988,7,3037642689772,23,4]) ++ ([1,765304653935,0,1,7,20476386103812,31,5,1,5893981492,0,2,23,3797053362215,15,25595482629765,34,2,1,6919775766557,0,1,2,-2191788022862,35,3,1,6982259851816,0,2,34,-187452255777,3,-3287682034293,39,4,1,6980295191319,0,2,35,7858641988,7,-4383576045724,43,4,1,6222849179373] ++ ([0,2,35,3037642689772,11,-4383576045724,47,5,1,6220884518876,0,3,43,9823302485,39,3797053362215,15,-5479470057155,55,5,1,1861198665366,0,2,39,25595482629765,23,-5479470057155,63,6,1,1101787992923,0,3,55,4556464034658,47,30714579155718,31,-6575364068586,95,6,1,3929320995,0,1,31,11787962982] ++ [127,7,1,1099823332426,0,2,95,-7671258080017,63,13752623479,255,8,1,0,0,1,127,8798586659408])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,255],22,255,-25152126702725,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2891397303391,0,16466892606316,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,255]⟩] [⟨1,2953881388650,0,16529376691575,[(0, -62484085259)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,5823881755126,0,25293481819373,[(0, -2932484451735)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,255]⟩] [⟨3,5886365840385,0,25418449989891,[(2, -124968170518),(1, -5864968903470)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2951916728153,0,16615102653195,[(1, 3929320994)],[5,7,13,15,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5884401179888,0,25412556008400,[(5, -8797453355205),(3, 5893981491)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2194470716207,0,15010555346689,[(1, 1518821344886)],[9,11,13,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5126955167942,0,26742457814126,[(9, -8797453355205),(3, 2278232017329)],[11,15,31,43,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2192506055710,0,15004661365198,[(9, 5893981491),(5, 2278232017329)],[13,15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5124990507445,0,26734599172138,[(13, -11729937806940),(11, 7858641988),(7, 3037642689772)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,765304653935,0,4936169904588,[(7, 20476386103812)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5893981492,0,1139116542373,[(23, 3797053362215),(15, 25595482629765)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨12,6919775766557,0,38784692333521,[(2, -2191788022862)],[34,35,39,43,47,55,63,127,255]⟩] (HAppend.hAppend [⟨13,6982259851816,0,38972144589298,[(34, -187452255777),(3, -3287682034293)],[35,39,43,47,55,63,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6980295191319,0,38964285947310,[(35, 7858641988),(7, -4383576045724)],[39,47,55,63,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6222849179373,0,39536741741090,[(35, 3037642689772),(11, -4383576045724)],[43,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6220884518876,0,39526918438605,[(43, 9823302485),(39, 3797053362215),(15, -5479470057155)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1861198665366,0,13368803317545,[(39, 25595482629765),(23, -5479470057155)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1101787992923,0,8812339282887,[(55, 4556464034658),(47, 30714579155718),(31, -6575364068586)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3929320995,0,1127328579391,[(31, 11787962982)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1099823332426,0,8798586659408,[(95, -7671258080017),(63, 13752623479)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 8798586659408)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(21, 51, 83429934515647),(20, 51, -365297985114161),(19, 11, -57028819032232),(18, 40, -224435432140902),(17, 9, -97462894562054),(16, 20, -652784805625650),(15, 6, -187592112366050),(14, 6, -202741032604970),(13, 3, -96328374518117),(12, 1, -30276399177322),(11, 11, -57158486625034),(10, 3, -31856347564209),(9, 8, -241457160185590),(8, 2, -46622344911268),(7, 3, -87225937780077),(6, 1, -23695789443098),(5, 3, -93285505875645),(4, 1, -25210681466990),(3, 2, -59289159016432),(2, 1, -28084611154460),(1, 1, -25214610787984),(0, 1, -25152126702725)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,12,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04197

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04197

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04197

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04197

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04197

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04197

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04197

namespace NOTTKernel.R04197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04197
