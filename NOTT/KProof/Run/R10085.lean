import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008721662364,[],[[141183343828100000,2,1,2],[207903369002300000,4,4,5],[69586455860600000,4,6,7],[22591142303880000,7,7,8],[214232064442100000,6,8],[9690735960000000,1,0],[9690735960000000,1,1],[9690735960000000,1,2],[9690735960000000,1,3],[9690735960000000,1,4],[9690735960000000,1,5],[9690735960000000,1,6],[9690735960000000,1,7],[9690735960000000,1,8]]⟩
def wire : List Int := ((([9,7,-18796504494058,35,0,0,0,2151042306780,0,0,1,1,0,2150073233184,0,1,0,969073596,2,1,0,-673593643378,0,1,0,2824635950158,3,2,1,86175944921,0,2,2,-1519539176598,1,4127794576526,5,2,1,5124124688784,0,1,1,-5948102911200,7,3,1,3060227400521] ++ [0,2,5,6191691864789,3,-8922154366800,15,4,1,3261270919426,0,1,7,-804174075620,21,3,1,2892768272532,0,1,5,6694069248756,23,4,1,828870984269,0,2,21,8255589153052,7,8925425665008,31,5,1,1029914503174,0,2,23,-1005217594525,15,11156782081260,47,5,1,5238640823087,0,1]) ++ ([15,-9886849518305,63,6,1,3007284406835,0,2,47,13388138497512,31,-11864219421966,79,5,1,2513778347358,0,1,15,3737462860340,95,6,1,282421931106,0,2,79,13388138497512,31,4484955432408,111,6,1,4491148251019,0,2,79,-11864219421966,47,4484955432408,127,7,1,2259791834767,0,3,111,15619494913764] ++ [95,-13841589325627,63,5232448004476,175,6,1,3062260295880,0,1,47,13058283163242,191,7,1,830903879628,0,2,175,15619494913764,63,15234663690449,239,7,1,2314767723812,0,2,175,5232448004476,111,15234663690449,255,8,1,83411307560,0,3,239,17850851330016,191,5979940576544,127,17411044217656,259,3,1,2764637361])) ++ (([0,1,3,250233922680,263,4,1,2976816092961,0,2,259,-11896205822400,7,333645230240,271,5,1,3177859611866,0,2,263,-1005217594525,15,417056537800,279,5,1,745459676709,0,2,263,11156782081260,23,417056537800,287,6,1,946503195614,0,3,279,-1206261113430,271,13388138497512,31,500467845360,303,6] ++ [1,5155229515527,0,2,271,-11864219421966,47,500467845360,319,7,1,2923873099275,0,3,303,15619494913764,287,-13841589325627,63,583879152920,335,6,1,2430367039798,0,2,271,4484955432408,79,500467845360,351,7,1,199010623546,0,3,335,15619494913764,287,5232448004476,95,583879152920,367,7,1,4407736943459,0,3]) ++ ([335,-13841589325627,303,5232448004476,111,583879152920,383,8,1,2176380527207,0,4,367,17850851330016,351,-15818959229288,319,5979940576544,127,667290460480,431,7,1,2978848988320,0,2,303,15234663690449,175,583879152920,447,8,1,747492572068,0,3,431,17850851330016,319,17411044217656,191,667290460480,495,8,1,2231356416252,0,3] ++ [431,5979940576544,367,17411044217656,239,667290460480,511,9,1,0,0,4,495,20082207746268,447,6727433148612,383,19587424744863,255,750701768040])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511],35,511,-18796504494058,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2151042306780,0,8610559361721,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,2150073233184,0,11433257164687,[(0, 969073596)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,-673593643378,0,5785923411563,[(0, 2824635950158)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,86175944921,0,7305462588161,[(2, -1519539176598),(1, 4127794576526)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5124124688784,0,22749552899760,[(1, -5948102911200)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3060227400521,0,16725320162960,[(5, 6191691864789),(3, -8922154366800)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3261270919426,0,19961894173737,[(7, -804174075620)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,2892768272532,0,16055483651004,[(5, 6694069248756)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,828870984269,0,7799894497952,[(21, 8255589153052),(7, 8925425665008)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,1029914503174,0,8805112092477,[(23, -1005217594525),(15, 11156782081260)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5238640823087,0,35353444532545,[(15, -9886849518305)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3007284406835,0,21965306035033,[(47, 13388138497512),(31, -11864219421966)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2513778347358,0,17708295157581,[(15, 3737462860340)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,282421931106,0,4320156660069,[(79, 13388138497512),(31, 4484955432408)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4491148251019,0,33781240899460,[(79, -11864219421966),(47, 4484955432408)],[111,127,239,255,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2259791834767,0,18161745985696,[(111, 15619494913764),(95, -13841589325627),(63, 5232448004476)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,3062260295880,0,22350137258348,[(47, 13058283163242)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,830903879628,0,6730642344584,[(175, 15619494913764),(63, 15234663690449)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2314767723812,0,18601553098056,[(175, 5232448004476),(111, 15234663690449)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,83411307560,0,750701768040,[(239, 17850851330016),(191, 5979940576544),(127, 17411044217656)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,2764637361,0,7055228665481,[(3, 250233922680)],[259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,2976816092961,0,18951434487881,[(259, -11896205822400),(7, 333645230240)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,3177859611866,0,22389052017563,[(263, -1005217594525),(15, 417056537800)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,745459676709,0,7794652406621,[(263, 11156782081260),(23, 417056537800)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,946503195614,0,9000913520051,[(279, -1206261113430),(271, 13388138497512),(31, 500467845360)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,5155229515527,0,39757972280032,[(271, -11864219421966),(47, 500467845360)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,2923873099275,0,24138477366268,[(303, 15619494913764),(287, -13841589325627),(63, 583879152920)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,2430367039798,0,19387960429339,[(271, 4484955432408),(79, 500467845360)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,199010623546,0,3768465515575,[(335, 15619494913764),(287, 5232448004476),(95, 583879152920)],[351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,4407736943459,0,37438276074879,[(335, -13841589325627),(303, 5232448004476),(111, 583879152920)],[367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,2176380527207,0,19587424744863,[(367, 17850851330016),(351, -15818959229288),(319, 5979940576544),(127, 667290460480)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨31,2978848988320,0,24578284478628,[(303, 15234663690449),(175, 583879152920)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,747492572068,0,6727433148612,[(431, 17850851330016),(319, 17411044217656),(191, 667290460480)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨33,2231356416252,0,20082207746268,[(431, 5979940576544),(367, 17411044217656),(239, 667290460480)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,0,0,0,[(495, 20082207746268),(447, 6727433148612),(383, 19587424744863),(255, 750701768040)],[511]⟩])))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(34, 315, 465200512129908),(33, 51, -729177210616356),(32, 72, -431833639584550),(31, 14, -283909918178640),(30, 144, -2701550158401599),(29, 28, -885631209921083),(28, 45, -306393357552036),(27, 11, -220122895204456),(26, 45, -1091153750561988),(25, 11, -391789231175383),(24, 24, -308214459318429),(23, 9, -117126530580298),(22, 8, -197748404789053),(21, 5, -123005560438061),(20, 2, -31658680719074),(19, 48, -37429109153511),(18, 9, -136870102826937),(17, 13, -98853655244906),(16, 3, -61453625056956),(15, 26, -492789390205940),(14, 6, -182521803926103),(13, 10, -81287990717179),(12, 3, -59755537410747),(11, 10, -236605151833732),(10, 3, -100628474546682),(9, 7, -93091556825824),(8, 4, -51573106699737),(7, 1, -18049569082906),(6, 3, -70967925991767),(5, 3, -68555403764907),(4, 1, -24743638331662),(3, 2, -32159148564434),(2, 1, -15971868543900),(1, 1, -18795535420462),(0, 1, -18796504494058)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,66,[]⟩]
def batchB001 : List Choice := [⟨5,36,[]⟩,⟨7,29,[]⟩,⟨15,16,[]⟩]
def batchB004 : List Choice := [⟨21,39,[29,30]⟩,⟨23,43,[33,34]⟩]
def batchB006 : List Choice := [⟨31,14,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨259,15,[]⟩,⟨263,11,[]⟩,⟨271,6,[]⟩,⟨279,8,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def batchB030 : List Choice := [⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 (HAppend.hAppend batchB006 batchB030)))⟩
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB030 : batchB030.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 (Sparse.both passB006 passB030)))
end NOTTKernel.R10085

namespace NOTTKernel.R10085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10085
