import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008577069858,[],[[242486859959500000,3,5,6,5],[33196667722000000,7,7,8],[4255464628205000000,27,9418],[9530077620000000,1,0],[9530077620000000,1,1],[9530077620000000,1,2],[9530077620000000,1,3],[9530077620000000,1,4],[9530077620000000,1,5],[9530077620000000,1,6],[9530077620000000,1,7],[9530077620000000,1,8]]⟩
def wire : List Int := (([9,6,-37264260495352,28,0,0,0,4264041698061,-25532787769230,0,1,1,0,4263088690299,-25532787769230,1,0,953007762,2,1,1,4263088690299,0,1,0,953007762,3,2,1,4262135682537,0,2,2,1906015524,1,1906015524,5,2,1,4262135682537,-25532787769230,1,1,1906015524,7,3,1,4486695454538] ++ ([0,2,5,-673679316003,3,-673679316003,9,2,1,4262135682537,-25532787769230,1,1,1906015524,11,3,1,4261182674775,0,2,9,2859023286,3,2859023286,13,3,1,4261182674775,-25532787769230,2,9,2859023286,5,2859023286,15,4,1,4485742446776,0,3,13,-898239088004,11,-898239088004,7,3812031048,23,4] ++ [1,5310845623007,0,1,7,-3296600673876,31,5,1,5309892615245,0,2,23,4765038810,15,-4120750842345,39,4,1,1835361067419,0,1,7,10605337548476,47,5,1,1834408059657,0,2,39,4765038810,15,13256671935595,55,5,1,2659511235888,0,2,39,-4120750842345,23,13256671935595,63,6,1,2658558228126])) ++ ([0,3,55,5718046572,47,-4944901010814,31,15908006322714,95,6,1,7733808207078,0,1,31,-14543493550998,127,7,1,5082473819959,0,2,95,18559340709833,63,-16967409142831,223,7,1,3588085250886,0,1,95,29020060693344,255,8,1,936750863767,0,2,223,21210675096952,127,33165783649536,279,5,1,4374094759240] ++ ([0,1,23,4683754318835,287,6,1,4373141751478,0,2,279,5718046572,31,5620505182602,311,6,1,1722760372121,0,2,279,15908006322714,55,5620505182602,319,7,1,1721807364359,0,3,311,6671054334,287,18559340709833,63,6557256046369,351,7,1,6797057343311,0,2,287,-16967409142831,95,6557256046369,383,8] ++ [1,4145722956192,0,3,351,21210675096952,319,-19391324734664,127,7494006910136,479,8,1,2651334387119,0,2,351,33165783649536,223,7494006910136,511,9,1,0,0,3,479,23862009484071,383,37311506605728,255,8430757773903])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479,511],28,511,-37264260495352,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4264041698061,-25532787769230,29361124521414,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩] (HAppend.hAppend [⟨1,4263088690299,-25532787769230,29360171513652,[(0, 953007762)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩] [⟨2,4263088690299,0,29360171513652,[(0, 953007762)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,4262135682537,0,29358265498128,[(2, 1906015524),(1, 1906015524)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4262135682537,-25532787769230,29358265498128,[(1, 1906015524)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4486695454538,0,30031944814131,[(5, -673679316003),(3, -673679316003)],[7,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4262135682537,-25532787769230,31893828777496,[(1, 1906015524)],[9,11,13,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4261182674775,0,31890969754210,[(9, 2859023286),(3, 2859023286)],[11,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4261182674775,-25532787769230,31890969754210,[(9, 2859023286),(5, 2859023286)],[13,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4485742446776,0,32789208842214,[(13, -898239088004),(11, -898239088004),(7, 3812031048)],[15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5310845623007,0,36804030043595,[(7, -3296600673876)],[23,31,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5309892615245,0,40385444240147,[(23, 4765038810),(15, -4120750842345)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1835361067419,0,19426607265655,[(7, 10605337548476)],[39,47,55,63,127,255,311,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1834408059657,0,19532536906619,[(39, 4765038810),(15, 13256671935595)],[47,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2659511235888,0,23547358108000,[(39, -4120750842345),(23, 13256671935595)],[55,63,127,255,311,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,2658558228126,0,24477437917433,[(55, 5718046572),(47, -4944901010814),(31, 15908006322714)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,7733808207078,0,58661493564199,[(31, -14543493550998)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5082473819959,0,41596541423439,[(95, 18559340709833),(63, -16967409142831)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨18,3588085250886,0,29641432870855,[(95, 29020060693344)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,936750863767,0,8430757773903,[(223, 21210675096952),(127, 33165783649536)],[255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,4374094759240,0,33834859248112,[(23, 4683754318835)],[279,287,311,319,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4373141751478,0,36479522580897,[(279, 5718046572),(31, 5620505182602)],[287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,1722760372121,0,17926852925398,[(279, 15908006322714),(55, 5620505182602)],[311,319,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1721807364359,0,17920181871064,[(311, 6671054334),(287, 18559340709833),(63, 6557256046369)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6797057343311,0,57027793133607,[(287, -16967409142831),(95, 6557256046369)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4145722956192,0,37311506605728,[(351, 21210675096952),(319, -19391324734664),(127, 7494006910136)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,2651334387119,0,23862009484071,[(351, 33165783649536),(223, 7494006910136)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 23862009484071),(383, 37311506605728),(255, 8430757773903)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,279,287,311,319,351,383,479]⟩
def initial : Sparse.Cells := [(27, 201, 193686186978774),(26, 36, -686045914905287),(25, 115, -4224952750531916),(24, 25, -1295642350757841),(23, 51, -1071376590859832),(22, 9, -206473242190440),(21, 14, -509025540244140),(20, 3, -109643781429330),(19, 50, -466708637364449),(18, 11, -301982231397342),(17, 39, -1691509394365483),(16, 11, -621202899024126),(15, 28, -799371787150252),(14, 6, -178276510824864),(13, 11, -280499273072572),(12, 3, -81989229718779),(11, 11, -461224469963148),(10, 3, -123695044385835),(9, 8, -304577713954983),(8, 2, -125582660436020),(7, 3, -111775627346340),(6, 1, -62794189241296),(5, 3, -113805242364207),(4, 1, -62794189241296),(3, 2, -74522802944132),(2, 1, -37263307487590),(1, 1, -62796095256820),(0, 1, -62797048264582)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,41,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,24,[]⟩,⟨11,5,[]⟩,⟨13,10,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨279,4,[]⟩,⟨287,2,[]⟩,⟨311,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06254

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06254

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06254

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06254

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06254

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06254

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06254

namespace NOTTKernel.R06254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06254
