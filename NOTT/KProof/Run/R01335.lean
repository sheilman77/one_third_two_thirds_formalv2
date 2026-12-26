import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,7],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065187164817,[],[[47438497094080000,7,7,8],[49346618964400000,26,6,5000,37427],[250470859788500000000,26,8,20,177],[72430183130000000,1,0],[72430183130000000,1,1],[72430183130000000,1,2],[72430183130000000,1,3],[72430183130000000,1,4],[72430183130000000,1,5],[72430183130000000,1,6],[72430183130000000,1,7],[72430183130000000,1,8]]⟩
def wire : List Int := (([9,4,-43038127149218,28,0,0,0,5321337455408,0,0,1,1,1,5314094437095,0,1,0,7243018313,2,1,1,5314094437095,0,1,0,7243018313,3,2,1,5306851418782,0,2,2,14486036626,1,14486036626,5,2,1,5306851418782,0,1,1,14486036626,7,3,1,6478692245743] ++ ([0,2,5,-3515522480883,3,-3515522480883,9,2,1,5306851418782,0,1,1,14486036626,11,3,1,5299608400469,0,2,9,21729054939,3,21729054939,13,3,1,5299608400469,0,2,9,21729054939,5,21729054939,15,4,1,6471449227430,0,3,13,-4687363307844,11,-4687363307844,7,28972073252,23,4] ++ [1,6471449227430,0,1,7,28972073252,31,5,1,6464206209117,0,2,23,36215091565,15,36215091565,63,6,1,6456963190804,0,1,31,43458109878,87,5,1,6217473114295,0,1,23,1269880565675,95,6,1,6210230095982,0,2,87,43458109878,31,1523856678810,127,7,1,6202987077669,0,2])) ++ ([95,50701128191,63,1777832791945,191,7,1,526786617810,0,1,63,41511236010958,255,8,1,272810504675,0,2,191,2031808905080,127,47441412583952,263,4,1,6205881741068,0,1,7,1091242018700,271,5,1,6198638722755,0,2,263,36215091565,15,1364052523375,279,5,1,6198638722755,0,2,263,36215091565] ++ ([23,1364052523375,287,6,1,6191395704442,0,3,279,43458109878,271,43458109878,31,1636863028050,319,7,1,6184152686129,0,2,287,50701128191,63,1909673532725,343,6,1,5944662609620,0,2,279,1523856678810,87,1636863028050,351,7,1,5937419591307,0,3,343,50701128191,287,1777832791945,95,1909673532725,383,8] ++ [1,5930176572994,0,3,351,57944146504,319,2031808905080,127,2182484037400,447,8,1,253976113135,0,2,319,47441412583952,191,2182484037400,511,9,1,0,0,3,447,2285785018215,383,53371589156946,255,2455294542075])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511],28,511,-43038127149218,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5321337455408,0,41415273070050,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5314094437095,0,41408030051737,[(0, 7243018313)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] [⟨2,5314094437095,0,41408030051737,[(0, 7243018313)],[2,3,7,11,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5306851418782,0,41393544015111,[(2, 14486036626),(1, 14486036626)],[3,7,11,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5306851418782,0,41393544015111,[(1, 14486036626)],[5,7,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6478692245743,0,46088150341268,[(5, -3515522480883),(3, -3515522480883)],[7,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5306851418782,0,41393544015111,[(1, 14486036626)],[9,11,13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5299608400469,0,41371814960172,[(9, 21729054939),(3, 21729054939)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5299608400469,0,41371814960172,[(9, 21729054939),(5, 21729054939)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6471449227430,0,46059178268016,[(13, -4687363307844),(11, -4687363307844),(7, 28972073252)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6471449227430,0,46059178268016,[(7, 28972073252)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6464206209117,0,46022963176451,[(23, 36215091565),(15, 36215091565)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6456963190804,0,45979505066573,[(31, 43458109878)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6217473114295,0,49990866364096,[(23, 1269880565675)],[87,95,127,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6210230095982,0,49947408254218,[(87, 43458109878),(31, 1523856678810)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,6202987077669,0,49896707126027,[(95, 50701128191),(63, 1777832791945)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨16,526786617810,0,4468269055615,[(63, 41511236010958)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,272810504675,0,2455294542075,[(191, 2031808905080),(127, 47441412583952)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6205881741068,0,49857571931801,[(7, 1091242018700)],[263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6198638722755,0,49821356840236,[(263, 36215091565),(15, 1364052523375)],[271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,6198638722755,0,49821356840236,[(263, 36215091565),(23, 1364052523375)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6191395704442,0,49777898730358,[(279, 43458109878),(271, 43458109878),(31, 1636863028050)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,6184152686129,0,49727197602167,[(287, 50701128191),(63, 1909673532725)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,5944662609620,0,53480234431641,[(279, 1523856678810),(87, 1636863028050)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5937419591307,0,53429533303450,[(343, 50701128191),(287, 1777832791945),(95, 1909673532725)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5930176572994,0,53371589156946,[(351, 57944146504),(319, 2031808905080),(127, 2182484037400)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,253976113135,0,2285785018215,[(319, 47441412583952),(191, 2182484037400)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 2285785018215),(383, 53371589156946),(255, 2455294542075)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(27, 201, 1415882618399472),(26, 50, 47033895349049),(25, 115, -4987899881789764),(24, 51, -2225275649291314),(23, 9, -393275552981991),(22, 39, -1767260668425510),(21, 28, -1273135261343326),(20, 6, -271630078330296),(19, 11, -503219977449341),(18, 3, -136322035669386),(17, 36, 16335997365947),(16, 11, -59927851410969),(15, 25, -1132121363777764),(14, 14, -635835892752326),(13, 3, -135699203808705),(12, 11, -516551447531507),(11, 11, -517029486740165),(10, 3, -139508845505730),(9, 8, -377919007241650),(8, 2, -85989338078680),(7, 3, -128984007118020),(6, 1, -43016398094279),(5, 3, -139595761725486),(4, 1, -43016398094279),(3, 2, -86032796188558),(2, 1, -43030884130905),(1, 1, -43030884130905),(0, 1, -43038127149218)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01335

namespace NOTTKernel.R01335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01335

namespace NOTTKernel.R01335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01335

namespace NOTTKernel.R01335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01335

namespace NOTTKernel.R01335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01335

namespace NOTTKernel.R01335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01335

namespace NOTTKernel.R01335
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,7],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01335
