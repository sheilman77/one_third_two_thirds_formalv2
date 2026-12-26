import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018543255994,[],[[41143257834870000,7,4,5],[5042645618300000,4,6,7],[1267897845904000000000,5,5,7],[23176689285280000,7,7,8],[224968098589900000,6,8],[20603617770000000,1,0],[20603617770000000,1,1],[20603617770000000,1,2],[20603617770000000,1,3],[20603617770000000,1,4],[20603617770000000,1,5],[20603617770000000,1,6],[20603617770000000,1,7],[20603617770000000,1,8]]⟩
def wire : List Int := (([9,7,-21552881231832,26,0,0,0,2268224241887,0,0,1,1,0,2266163880110,0,1,0,2060361777,2,1,0,2266163880110,0,1,0,2060361777,3,2,1,2264103518333,0,2,2,4120723554,1,4120723554,5,2,1,3049380462208,0,1,1,-1566433164196,7,3,1,3047320100431] ++ ([0,2,5,6181085331,3,-2349649746294,15,4,1,5335773258044,0,1,7,-9153812630452,31,5,1,200442485306,0,1,15,25676653863690,47,5,1,6915914033957,0,1,15,-7900703879565,63,6,1,1780583261219,0,2,47,30811984636428,31,-9480844655478,95,6,1,144284621336,0,1,31,336947183820] ++ [127,7,1,1724425397249,0,2,95,-11060985431391,63,393105047790,175,6,1,5334781387544,0,1,47,9486795878478,191,7,1,199450614806,0,2,175,35947315409166,63,11067928524891,255,8,1,143292750836,0,2,191,449262911760,127,12649061171304,261,3,1,2906087711372,0,1,5,429878252508,263,4])) ++ ([1,2904027349595,0,2,261,8241447108,7,573171003344,271,5,1,5192480507208,0,2,263,-11442265788065,15,716463754180,287,6,1,57149734470,0,2,271,30811984636428,31,859756505016,303,6,1,6772621283121,0,2,271,-9480844655478,47,859756505016,319,7,1,1637290510383,0,3,303,35947315409166,287,-11060985431391] ++ ([63,1003049255852,351,7,1,991870500,0,2,287,393105047790,95,1003049255852,383,8,1,1581132646413,0,3,351,-12641126207304,319,449262911760,127,1146342006688,431,7,1,5191488636708,0,2,303,11067928524891,175,1003049255852,447,8,1,56157863970,0,3,431,41082646181904,319,12649061171304,191,1146342006688,511,9] ++ [1,0,0,3,447,505420775730,383,14230193817717,255,1289634757524])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,261,263,271,287,303,319,351,383,431,447,511],26,511,-21552881231832,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2268224241887,0,17021301735494,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,261,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,2266163880110,0,17019241373717,[(0, 2060361777)],[1,3,5,7,15,31,47,63,95,127,175,191,255,261,263,271,287,303,319,351,383,431,447,511]⟩] [⟨2,2266163880110,0,17019241373717,[(0, 2060361777)],[2,3,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,2264103518333,0,17015120650163,[(2, 4120723554),(1, 4120723554)],[3,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3049380462208,0,19370951481788,[(1, -1566433164196)],[5,7,15,31,47,63,95,127,175,191,255,261,263,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3047320100431,0,19364770396457,[(5, 6181085331),(3, -2349649746294)],[7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5335773258044,0,28518583026909,[(7, -9153812630452)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,200442485306,0,2841929163219,[(15, 25676653863690)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6915914033957,0,43531675943737,[(15, -7900703879565)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,1780583261219,0,12719691307309,[(47, 30811984636428),(31, -9480844655478)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,144284621336,0,2592116866265,[(31, 336947183820)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1724425397249,0,13938695928828,[(95, -11060985431391),(63, 393105047790)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨12,5334781387544,0,37599078191584,[(47, 9486795878478)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,199450614806,0,1651762782418,[(175, 35947315409166),(63, 11067928524891)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,143292750836,0,1289634757524,[(191, 449262911760),(127, 12649061171304)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,2906087711372,0,21360132953674,[(5, 429878252508)],[261,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2904027349595,0,21351891506566,[(261, 8241447108),(7, 573171003344)],[263,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5192480507208,0,32794157294631,[(263, -11442265788065),(15, 716463754180)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,57149734470,0,1982172658203,[(271, 30811984636428),(31, 859756505016)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6772621283121,0,49101797356200,[(271, -9480844655478),(47, 859756505016)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1637290510383,0,13154481947034,[(303, 35947315409166),(287, -11060985431391),(63, 1003049255852)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,991870500,0,1589067610413,[(287, 393105047790),(95, 1003049255852)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1581132646413,0,14230193817717,[(351, -12641126207304),(319, 449262911760),(127, 1146342006688)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,5191488636708,0,41588066957634,[(303, 11067928524891),(175, 1003049255852)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,56157863970,0,505420775730,[(431, 41082646181904),(319, 12649061171304),(191, 1146342006688)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 505420775730),(383, 14230193817717),(255, 1289634757524)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,261,263,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(25, 114, 308463638312322),(24, 48, 193729595149185),(23, 13, -399620743525219),(22, 48, -604349346249261),(21, 13, -50304572877331),(20, 26, -281150161595654),(19, 10, -419702241912558),(18, 10, -36920363639451),(17, 7, -233848276574699),(16, 4, -91863394059113),(15, 1, -22687375781743),(14, 18, -11439536708490),(13, 9, 1233431391210),(12, 3, -93606934629127),(11, 9, -130557884847276),(10, 3, -20324407483336),(9, 6, -79409151356507),(8, 3, -122067322264561),(7, 3, -21335249034796),(6, 3, -98365210625866),(5, 3, -70903772734510),(4, 1, -23117254034251),(3, 2, -43093400293002),(2, 1, -21550820870055),(1, 1, -21550820870055),(0, 1, -21552881231832)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,23,[]⟩,⟨7,21,[]⟩,⟨15,20,[]⟩]
def batchB004 : List Choice := [⟨31,22,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,5,[]⟩,⟨263,4,[]⟩,⟨271,3,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10635

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10635

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10635

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10635

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10635

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10635

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10635

namespace NOTTKernel.R10635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10635
