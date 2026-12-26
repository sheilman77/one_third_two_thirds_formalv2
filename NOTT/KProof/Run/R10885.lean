import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,11,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025335440150,[],[[244144911593400000,4,2,3],[81620472844900000,4,4,5],[33551455561960000,7,5,6],[338720059942000000,6,6],[36193485930000000,1,0],[36193485930000000,1,1],[36193485930000000,1,2],[36193485930000000,1,3],[36193485930000000,1,4],[36193485930000000,1,5],[36193485930000000,1,6]]⟩
def wire : List Int := (([7,3,-25862909014908,30,0,0,0,4561467123305,0,0,1,1,1,4735585270352,0,1,0,-174118147047,3,2,1,4969123121631,0,1,1,-467075702558,5,2,1,2112779310186,0,1,1,5245611920332,7,3,1,2346317161465,0,2,5,-700613553837,3,7868417880498,11,3,1,7288635097565] ++ ([0,1,3,-6958535927802,15,4,1,4665829137399,0,2,11,10491223840664,7,-9278047903736,19,3,1,4089879340358,0,1,3,2637731343819,23,4,1,1467073380192,0,2,19,10491223840664,7,3516975125092,27,4,1,6409391316292,0,2,19,-9278047903736,11,3516975125092,31,5,1,3786585356126,0,3] ++ [27,13114029800830,23,-11597559879670,15,4396218906365,43,4,1,3852733789002,0,1,11,13743605234252,47,5,1,1229927828836,0,2,43,13114029800830,15,17179506542815,59,5,1,2973490007729,0,2,43,4396218906365,27,17179506542815,63,6,1,350684047563,0,3,59,15736835760996,47,5275462687638,31,20615407851378,64,1])) ++ (([1,4210783075742,0,1,0,350684047563,65,2,1,4384901222789,0,2,64,-348236294094,1,701368095126,67,3,1,4618439074068,0,2,65,-700613553837,3,1052052142689,69,3,1,1762095262623,0,2,65,7868417880498,5,1052052142689,71,4,1,1995633113902,0,3,69,-934151405116,67,10491223840664,7,1402736190252] ++ [75,4,1,6937951050002,0,2,67,-9278047903736,11,1402736190252,79,5,1,4315145089836,0,3,75,13114029800830,71,-11597559879670,15,1753420237815,83,4,1,3739195292795,0,2,67,3516975125092,19,1402736190252,87,5,1,1116389332629,0,3,83,13114029800830,71,4396218906365,23,1753420237815,91,5,1,6058707268729]) ++ ([0,3,83,-11597559879670,75,4396218906365,27,1753420237815,95,6,1,3435901308563,0,4,91,15736835760996,87,-13917071855604,79,5275462687638,31,2104104285378,107,5,1,3502049741439,0,2,75,17179506542815,43,1753420237815,111,6,1,879243781273,0,3,107,15736835760996,79,20615407851378,47,2104104285378,123,6,1,2622805960166] ++ [0,3,107,5275462687638,91,20615407851378,59,2104104285378,127,7,1,0,0,4,123,18359641721162,111,6154706468911,95,24051309159941,63,2454788332941])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,64,65,67,69,71,75,79,83,87,91,95,107,111,123,127],30,127,-25862909014908,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4561467123305,0,19360491649189,[],[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,64,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,4735585270352,0,19534609796236,[(0, -174118147047)],[1,3,5,7,11,15,19,23,27,31,43,47,59,63,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,4969123121631,0,22858029310239,[(1, -467075702558)],[3,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨3,2112779310186,0,14288997875904,[(1, 5245611920332)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2346317161465,0,14989611429741,[(5, -700613553837),(3, 7868417880498)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,7288635097565,0,34587886055661,[(3, -6958535927802)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4665829137399,0,24909757563394,[(11, 10491223840664),(7, -9278047903736)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4089879340358,0,21963860145313,[(3, 2637731343819)],[19,23,27,31,59,63,83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,1467073380192,0,11472636304649,[(19, 10491223840664),(7, 3516975125092)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨9,6409391316292,0,35371130636752,[(19, -9278047903736),(11, 3516975125092)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,3786585356126,0,23070196184319,[(27, 13114029800830),(23, -11597559879670),(15, 4396218906365)],[31,63,95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3852733789002,0,20844280821409,[(11, 13743605234252)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1229927828836,0,7730251020579,[(43, 13114029800830),(15, 17179506542815)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,2973490007729,0,18191624093937,[(43, 4396218906365),(27, 17179506542815)],[59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,350684047563,0,2454788332941,[(59, 15736835760996),(47, 5275462687638),(31, 20615407851378)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4210783075742,0,21116486391990,[(0, 350684047563)],[64,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨16,4384901222789,0,21464722686084,[(64, -348236294094),(1, 701368095126)],[65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4618439074068,0,25021680051366,[(65, -700613553837),(3, 1052052142689)],[67,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,1762095262623,0,13596304805586,[(65, 7868417880498),(5, 1052052142689)],[69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1995633113902,0,14530456210702,[(69, -934151405116),(67, 10491223840664),(7, 1402736190252)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6937951050002,0,39071048772722,[(67, -9278047903736),(11, 1402736190252)],[75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4315145089836,0,26770114320289,[(75, 13114029800830),(71, -11597559879670),(15, 1753420237815)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,3739195292795,0,23248267105167,[(67, 3516975125092),(19, 1402736190252)],[83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1116389332629,0,10134237304337,[(83, 13114029800830),(71, 4396218906365),(23, 1753420237815)],[87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6058707268729,0,38975049572540,[(83, -11597559879670),(75, 4396218906365),(27, 1753420237815)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,3435901308563,0,24051309159941,[(91, 15736835760996),(87, -13917071855604),(79, 5275462687638),(31, 2104104285378)],[95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3502049741439,0,21891542229907,[(75, 17179506542815),(43, 1753420237815)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,879243781273,0,6154706468911,[(107, 15736835760996),(79, 20615407851378),(47, 2104104285378)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨28,2622805960166,0,18359641721162,[(107, 5275462687638),(91, 20615407851378),(59, 2104104285378)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 18359641721162),(111, 6154706468911),(95, 24051309159941),(63, 2454788332941)],[127]⟩]))))))).toArray,[1,3,5,7,11,15,19,23,27,31,43,47,59,63,64,65,67,69,71,75,79,83,87,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(29, 105, 262189698093120),(28, 18, -208695370562854),(27, 24, -124142864616778),(26, 5, -87191031620025),(25, 48, -1040313082994941),(24, 10, -316294159093212),(23, 15, -185443958070867),(22, 4, -89962108112932),(21, 15, -396561838046529),(20, 4, -137943444471037),(19, 8, -141899069916299),(18, 3, -55198647666206),(17, 3, -78049398157766),(16, 2, -51196120328268),(15, 1, -25512224967345),(14, 15, -34130154638370),(13, 3, -44053884657721),(12, 4, -36721708667386),(11, 1, -19719033558063),(10, 8, -186590182157827),(9, 2, -63090083091653),(8, 3, -46468911209321),(7, 1, -23866371520694),(6, 3, -81655224538598),(5, 1, -33462638792315),(4, 2, -40127713779475),(3, 1, -20791415241623),(2, 1, -26504102864513),(1, 1, -26037027161955),(0, 1, -25862909014908)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨3,4,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨64,3,[]⟩,⟨65,4,[]⟩,⟨67,0,[]⟩,⟨69,3,[]⟩,⟨71,2,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10885

namespace NOTTKernel.R10885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10885

namespace NOTTKernel.R10885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10885

namespace NOTTKernel.R10885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10885

namespace NOTTKernel.R10885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10885

namespace NOTTKernel.R10885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10885

namespace NOTTKernel.R10885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,11,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10885
