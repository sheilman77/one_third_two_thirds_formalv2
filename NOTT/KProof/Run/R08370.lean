import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,11,139],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081301760982,[],[[18263195672600000,3,5,6,5],[49086840216370000,7,6,7],[28738006219420000000,1,8],[2043916928693000000000,5,7,8],[90335289980000000,1,0],[90335289980000000,1,1],[90335289980000000,1,2],[90335289980000000,1,3],[90335289980000000,1,4],[90335289980000000,1,5],[90335289980000000,1,6],[90335289980000000,1,7]]⟩
def wire : List Int := (([9,7,-28480087938929,33,0,0,0,2946068853924,0,0,1,1,0,2937035324926,0,1,0,9033528998,2,1,0,2937035324926,0,1,0,9033528998,3,2,1,2928001795928,0,2,2,18067057996,1,18067057996,5,2,1,2944986567904,0,1,1,-15902485956,7,3,1,2935953038906] ++ ([0,2,5,27100586994,3,-23853728934,11,3,1,6182938609201,0,1,3,-9764810439819,15,4,1,6190889852179,0,2,11,-31804971912,7,-13019747253092,21,3,1,2935953038906,0,1,5,27100586994,23,4,1,2926919509908,0,2,21,36134115992,7,36134115992,31,5,1,6181856323181,0,2] ++ [23,-16274684066365,15,45167644990,37,3,1,2736336310205,0,1,5,625950773097,39,4,1,2727302781207,0,2,37,36134115992,7,834601030796,47,5,1,5982239594480,0,2,39,-16274684066365,15,1043251288495,53,4,1,2727302781207,0,2,37,36134115992,21,834601030796,55,5,1,2718269252209,0,3])) ++ (([53,45167644990,39,45167644990,23,1043251288495,63,6,1,5973206065482,0,3,55,-19529620879638,47,54201173988,31,1251901546194,95,6,1,226717315695,0,1,31,35730834044916,127,7,1,18067057996,0,2,95,1460551803893,63,41685973052402,139,4,1,6994755244454,0,1,11,-3247266541012,143,5,1,7002706487432] ++ [0,2,139,-39756214890,15,-4059083176265,159,6,1,6993672958434,0,2,143,54201173988,31,-4870899811518,175,6,1,6794056229733,0,2,143,1251901546194,47,-4870899811518,191,7,1,6785022700735,0,3,175,63234702986,159,1460551803893,63,-5682716446771,223,7,1,1038533950948,0,2,159,41685973052402,95,-5682716446771]) ++ ([255,8,1,829883693249,0,3,223,1669202061592,191,47641112059888,127,-6494533082024,395,5,1,6164871551205,0,1,139,4149418466245,399,6,1,6172822794183,0,2,395,-47707457868,143,4979302159494,415,7,1,6163789265185,0,2,399,63234702986,159,5809185852743,431,7,1,5964172536484,0,2,399,1460551803893] ++ [175,5809185852743,447,8,1,5955139007486,0,3,431,72268231984,415,1669202061592,191,6639069545992,479,8,1,208650257699,0,2,415,47641112059888,223,6639069545992,511,9,1,0,0,3,479,1877852319291,447,53596251067374,255,7468953239241])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511],33,511,-28480087938929,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2946068853924,0,21930502913713,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2937035324926,0,21921469384715,[(0, 9033528998)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨2,2937035324926,0,21921469384715,[(0, 9033528998)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2928001795928,0,21903402326719,[(2, 18067057996),(1, 18067057996)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2944986567904,0,21954356642647,[(1, -15902485956)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2935953038906,0,21927256055653,[(5, 27100586994),(3, -23853728934)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,6182938609201,0,38179168679104,[(3, -9764810439819)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6190889852179,0,38210973651016,[(11, -31804971912),(7, -13019747253092)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2935953038906,0,21927256055653,[(5, 27100586994)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2926919509908,0,21891121939661,[(21, 36134115992),(7, 36134115992)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6181856323181,0,38165806006026,[(23, -16274684066365),(15, 45167644990)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,2736336310205,0,23212074090963,[(5, 625950773097)],[37,39,47,53,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,2727302781207,0,23175939974971,[(37, 36134115992),(7, 834601030796)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5982239594480,0,42714594383607,[(39, -16274684066365),(15, 1043251288495)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2727302781207,0,23175939974971,[(37, 36134115992),(21, 834601030796)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2718269252209,0,23130772329981,[(53, 45167644990),(39, 45167644990),(23, 1043251288495)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,5973206065482,0,42660393209619,[(55, -19529620879638),(47, 54201173988),(31, 1251901546194)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,226717315695,0,2434971961110,[(31, 35730834044916)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,18067057996,0,974420157217,[(95, 1460551803893),(63, 41685973052402)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,6994755244454,0,50217339876783,[(11, -3247266541012)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,7002706487432,0,50257096091673,[(139, -39756214890),(15, -4059083176265)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6993672958434,0,50202894917685,[(143, 54201173988),(31, -4870899811518)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6794056229733,0,55173300002115,[(143, 1251901546194),(47, -4870899811518)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,6785022700735,0,55110065299129,[(175, 63234702986),(159, 1460551803893),(63, -5682716446771)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1038533950948,0,8516921865283,[(159, 41685973052402),(95, -5682716446771)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,829883693249,0,7468953239241,[(223, 1669202061592),(191, 47641112059888),(127, -6494533082024)],[255,511]⟩]) (HAppend.hAppend (List.replicate 139 (default : Site)) [⟨26,6164871551205,0,49534491624297,[(139, 4149418466245)],[395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6172822794183,0,49582199082165,[(395, -47707457868),(143, 4979302159494)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6163789265185,0,49518964379179,[(399, 63234702986),(159, 5809185852743)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5964172536484,0,53668519299358,[(399, 1460551803893),(175, 5809185852743)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,5955139007486,0,53596251067374,[(431, 72268231984),(415, 1669202061592),(191, 6639069545992)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,208650257699,0,1877852319291,[(415, 47641112059888),(223, 6639069545992)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 1877852319291),(447, 53596251067374),(255, 7468953239241)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(32, 282, 2461509449139564),(31, 50, 209587927094144),(30, 110, -4268218226562937),(29, 25, -948997597566716),(28, 25, -977942023228361),(27, 9, -344148634266196),(26, 2, -74631291733042),(25, 122, -380552779954735),(24, 25, -169474589824495),(23, 60, -2783159535866780),(22, 16, -710940903179445),(21, 16, -727309474932927),(20, 7, -304277042733876),(19, 2, -82930128665532),(18, 37, -87817705361652),(17, 9, -57996235709061),(16, 28, -1210173681354884),(15, 10, -275469581961572),(14, 2, -55450127284895),(13, 9, -371589072965265),(12, 4, -110734607385041),(11, 1, -27861006122790),(10, 9, -379573742113305),(9, 4, -113728858315556),(8, 1, -28459856308893),(7, 5, -200971985757239),(6, 2, -76435595583508),(5, 3, -85413538470631),(4, 1, -28486956895887),(3, 2, -56905974703870),(2, 1, -28471054409931),(1, 1, -28471054409931),(0, 1, -28480087938929)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08370

namespace NOTTKernel.R08370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08370

namespace NOTTKernel.R08370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08370

namespace NOTTKernel.R08370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08370

namespace NOTTKernel.R08370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08370

namespace NOTTKernel.R08370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08370

namespace NOTTKernel.R08370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,11,139],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08370
