import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10088610175191,[],[[36341976582970000,7,4,5],[30770177543920000,7,5,6],[15495851490950000000,1,7],[1538508877196000000000,5,6,7],[211766832918000,13,3,5,6],[110762718990000000,1,0],[110762718990000000,1,1],[110762718990000000,1,2],[110762718990000000,1,3],[110762718990000000,1,4],[110762718990000000,1,5],[110762718990000000,1,6]]⟩
def wire : List Int := (([8,2,-12394880292332,30,0,0,0,1627119052386,0,0,1,1,0,1616042780487,0,1,0,11076271899,2,1,1,1616042780487,0,1,0,11076271899,3,2,1,3908268148639,0,2,2,-4584450736304,1,-4584450736304,5,2,1,1604966508588,0,1,1,22152543798,7,3,1,4800471704710] ++ ([0,2,5,-9586515588366,3,-2676610668213,9,2,1,1393199675670,0,1,1,445686209634,11,3,1,3685425043822,0,2,9,-6876676104456,3,668529314451,13,3,1,1382123403771,0,2,9,33228815697,5,668529314451,15,4,1,4577628599893,0,3,13,-12782020784488,11,-3568814224284,7,891372419268,23,4] ++ [1,251917946545,0,1,7,18194215032660,31,5,1,29074841728,0,2,23,1114215524085,15,22742768790825,39,4,1,4793549406780,0,1,7,27689191720,47,5,1,4570706301963,0,2,39,1114215524085,15,34611489650,55,5,1,244995648615,0,2,39,22742768790825,23,34611489650,63,6,1,22152543798])) ++ (([0,3,55,1337058628902,47,27291322548990,31,41533787580,67,3,1,3897191876740,0,1,3,33228815697,71,4,1,4789395432811,0,2,67,-3568814224284,7,44305087596,75,4,1,3674348771923,0,2,67,891372419268,11,44305087596,79,5,1,4566552327994,0,3,75,-4461017780355,71,1114215524085,15,55381359495] ++ [87,5,1,240841674646,0,2,71,22742768790825,23,55381359495,95,6,1,17998569829,0,3,87,1337058628902,79,27291322548990,31,66457631394,103,5,1,4782473134881,0,2,71,34611489650,39,55381359495,111,6,1,4559630030064,0,3,103,1337058628902,79,41533787580,47,66457631394,119,6,1,233919376716]) ++ ([0,3,103,27291322548990,87,41533787580,55,66457631394,127,7,1,11076271899,0,4,119,1559901733719,111,31839876307155,95,48456085510,63,77533903293,231,6,1,4771396862982,0,1,103,66457631394,239,7,1,4548553758165,0,2,231,1559901733719,111,77533903293,247,7,1,222843104817,0,2,231,31839876307155] ++ [119,77533903293,255,8,1,0,0,3,247,1782744838536,239,36388430065320,127,88610175192])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255],30,255,-12394880292332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1627119052386,0,9958667676172,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1616042780487,0,9947591404273,[(0, 11076271899)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1616042780487,0,12250893044324,[(0, 11076271899)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3908268148639,0,16835343780628,[(2, -4584450736304),(1, -4584450736304)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1604966508588,0,9925438860475,[(1, 22152543798)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4800471704710,0,19511954448841,[(5, -9586515588366),(3, -2676610668213)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1393199675670,0,10197500714130,[(1, 445686209634)],[9,11,13,15,31,47,63,75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3685425043822,0,19377478458637,[(9, -6876676104456),(3, 668529314451)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1382123403771,0,10164271898433,[(9, 33228815697),(5, 668529314451)],[13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4577628599893,0,22946292682921,[(13, -12782020784488),(11, -3568814224284),(7, 891372419268)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,251917946545,0,1317739416181,[(7, 18194215032660)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,29074841728,0,203523892096,[(23, 1114215524085),(15, 22742768790825)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4793549406780,0,24245971498212,[(7, 27689191720)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4570706301963,0,27457466627475,[(39, 1114215524085),(15, 34611489650)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,244995648615,0,1503202707387,[(39, 22742768790825),(23, 34611489650)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,22152543798,0,166144078485,[(55, 1337058628902),(47, 27291322548990),(31, 41533787580)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3897191876740,0,20648079456145,[(3, 33228815697)],[67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4789395432811,0,24216893680429,[(67, -3568814224284),(7, 44305087596)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,3674348771923,0,22967371029337,[(67, 891372419268),(11, 44305087596)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4566552327994,0,27428388809692,[(75, -4461017780355),(71, 1114215524085),(15, 55381359495)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,240841674646,0,1474124889604,[(71, 22742768790825),(23, 55381359495)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,17998569829,0,137066260702,[(87, 1337058628902),(79, 27291322548990),(31, 66457631394)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4782473134881,0,28939834457901,[(71, 34611489650),(39, 55381359495)],[103,111,119,127,231,239,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4559630030064,0,31928486482347,[(103, 1337058628902),(79, 41533787580),(47, 66457631394)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,233919376716,0,1648511908911,[(103, 27291322548990),(87, 41533787580),(55, 66457631394)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,11076271899,0,88610175192,[(119, 1559901733719),(111, 31839876307155),(95, 48456085510),(63, 77533903293)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4771396862982,0,33622621145691,[(103, 66457631394)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4548553758165,0,36388430065320,[(231, 1559901733719),(111, 77533903293)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,222843104817,0,1782744838536,[(231, 31839876307155),(119, 77533903293)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 1782744838536),(239, 36388430065320),(127, 88610175192)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(29, 199, 1724867892944353),(28, 30, 155795560187919),(27, 45, -896802436626895),(26, 8, -162396630744615),(25, 124, 763925409564041),(24, 22, 61767434602848),(23, 37, -749753774173873),(22, 8, -162928291795767),(21, 37, 144947623492422),(20, 8, 5112072232928),(19, 18, -371618780824772),(18, 5, -83368636580583),(17, 5, -102112662982761),(16, 2, -33870051882080),(15, 28, 90607039680017),(14, 6, 522057684763),(13, 11, -227381812706324),(12, 3, -61154830339741),(11, 11, 8783023225896),(10, 3, -6655252816921),(9, 8, -169846520856038),(8, 2, -23598011157286),(7, 3, -51414244799827),(6, 1, -11938117810799),(5, 3, -61237897914901),(4, 1, -12361651476635),(3, 2, -33936509513474),(2, 1, -12383804020433),(1, 1, -12383804020433),(0, 1, -12394880292332)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05618

namespace NOTTKernel.R05618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05618

namespace NOTTKernel.R05618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05618

namespace NOTTKernel.R05618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05618

namespace NOTTKernel.R05618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05618

namespace NOTTKernel.R05618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05618

namespace NOTTKernel.R05618
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05618
