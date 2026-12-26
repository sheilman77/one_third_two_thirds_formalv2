import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06702
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038182139129,[],[[244917258648500000,4,2,3],[37754137067580000,7,3,4],[21900234603670000000,1,6],[1590844837695000000000,5,4,6],[54545913040000000,1,0],[54545913040000000,1,1],[54545913040000000,1,2],[54545913040000000,1,3],[54545913040000000,1,4],[54545913040000000,1,5]]⟩
def wire : List Int := (([7,3,-16257389725841,29,0,0,0,2222751008188,0,0,1,1,1,4924820095691,0,1,0,-2702069087503,2,1,1,2217296416884,0,1,0,5454591304,3,2,1,5097665268684,0,2,2,-5760737703600,1,-345690345986,5,2,1,2291893153606,0,1,1,5265853884170,7,3,1,2464738326599] ++ ([0,2,5,-518535518979,3,7898780826255,11,3,1,2649290715997,0,1,3,7345123658061,15,4,1,16363773912,0,2,11,10531707768340,7,9793498210748,17,2,1,5513089535755,0,1,1,-1176538880128,19,3,1,5685934708748,0,2,17,-518535518979,3,-1764808320192,21,3,1,2880162593670,0,2] ++ [17,7898780826255,5,-1764808320192,23,4,1,3053007766663,0,3,21,-691380691972,19,10531707768340,7,-2353077760256,27,4,1,3237560156061,0,2,19,9793498210748,11,-2353077760256,31,5,1,604633213976,0,3,27,13164634710425,23,12241872763435,15,-2941347200320,37,3,1,2286438562302,0,1,5,16363773912,39,4])) ++ (([1,2459283735295,0,2,37,-691380691972,7,21818365216,47,5,1,10909182608,0,2,39,12241872763435,15,27272956520,53,4,1,2874708002366,0,2,37,-2353077760256,21,21818365216,55,5,1,3047553175359,0,3,53,-864225864965,39,-2941347200320,23,27272956520,63,6,1,599178622672,0,3,55,14690247316122] ++ [47,-3529616640384,31,32727547824,81,3,1,4913910913083,0,1,17,1797535868016,83,4,1,5086756086076,0,2,81,-691380691972,19,2396714490688,85,4,1,2280983970998,0,2,81,10531707768340,21,2396714490688,87,5,1,2453829143991,0,3,85,-864225864965,83,13164634710425,23,2995893113360,91,5,1,2638381533389]) ++ ([0,2,83,12241872763435,27,2995893113360,95,6,1,5454591304,0,3,91,15797561652510,87,14690247316122,31,3595071736032,117,5,1,2275529379694,0,2,85,27272956520,53,2995893113360,119,6,1,2448374552687,0,3,117,-1037071037958,87,32727547824,55,3595071736032,127,7,1,0,0,3,119,17138621868809] ++ [95,38182139128,63,4194250358704])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,81,83,85,87,91,95,117,119,127],29,127,-16257389725841,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2222751008188,0,12530654163276,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,81,83,85,87,91,95,117,119,127]⟩] (HAppend.hAppend [⟨1,4924820095691,0,15232723250779,[(0, -2702069087503)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,81,83,85,87,91,95,117,119,127]⟩] [⟨2,2217296416884,0,12623448008243,[(0, 5454591304)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend [⟨3,5097665268684,0,18384185711843,[(2, -5760737703600),(1, -345690345986)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2291893153606,0,9966869366609,[(1, 5265853884170)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2464738326599,0,10485404885588,[(5, -518535518979),(3, 7898780826255)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2649290715997,0,11223614443180,[(3, 7345123658061)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,16363773912,0,691906674840,[(11, 10531707768340),(7, 9793498210748)],[15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5513089535755,0,23082526772878,[(1, -1176538880128)],[17,19,21,23,27,31,53,55,63,81,83,85,87,91,95,117,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5685934708748,0,26406834406935,[(17, -518535518979),(3, -1764808320192)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,2880162593670,0,15183745946623,[(17, 7898780826255),(5, -1764808320192)],[21,23,31,53,55,63,85,87,95,117,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,3053007766663,0,15875126638595,[(21, -691380691972),(19, 10531707768340),(7, -2353077760256)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,3237560156061,0,16797888585585,[(19, 9793498210748),(11, -2353077760256)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,604633213976,0,3633253875160,[(27, 13164634710425),(23, 12241872763435),(15, -2941347200320)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2286438562302,0,12215125789783,[(5, 16363773912)],[37,39,47,53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2459283735295,0,12906506481755,[(37, -691380691972),(7, 21818365216)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10909182608,0,664633718320,[(39, 12241872763435),(15, 27272956520)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,2874708002366,0,18020271809861,[(37, -2353077760256),(21, 21818365216)],[53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3047553175359,0,18884497674826,[(53, -864225864965),(39, -2941347200320),(23, 27272956520)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,599178622672,0,4194250358704,[(55, 14690247316122),(47, -3529616640384),(31, 32727547824)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 17 (default : Site)) [⟨20,4913910913083,0,24395911358625,[(17, 1797535868016)],[81,83,85,87,91,95,117,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5086756086076,0,27893064165675,[(81, -691380691972),(19, 2396714490688)],[83,87,91,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,2280983970998,0,13864203590285,[(81, 10531707768340),(21, 2396714490688)],[85,87,95,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2453829143991,0,14728429455250,[(85, -864225864965),(83, 13164634710425),(23, 2995893113360)],[87,95,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,2638381533389,0,15835743791638,[(83, 12241872763435),(27, 2995893113360)],[91,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5454591304,0,38182139128,[(91, 15797561652510),(87, 14690247316122),(31, 3595071736032)],[95,127]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨26,2275529379694,0,16101550830851,[(85, 27272956520),(53, 2995893113360)],[117,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,2448374552687,0,17138621868809,[(117, -1037071037958),(87, 32727547824),(55, 3595071736032)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(119, 17138621868809),(95, 38182139128),(63, 4194250358704)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,81,83,85,87,91,95,117,119]⟩
def initial : Sparse.Cells := [(28, 120, 473295243022710),(27, 36, -382556337018318),(26, 6, -65321769284352),(25, 42, 158501912926836),(24, 9, -80849921695041),(23, 15, -143794494053991),(22, 3, -30708955192323),(21, 4, -77341670895666),(20, 1, -18338461825456),(19, 42, -97402885071876),(18, 15, -221634636710067),(17, 3, -43682312301669),(16, 9, -20847777013887),(15, 4, -54035567544696),(14, 1, -13677241155262),(13, 18, -44096727187128),(12, 5, -67455207419915),(11, 8, -109776874119687),(10, 2, -27695630116583),(9, 3, -65501971850302),(8, 1, -20135997693472),(7, 5, -15916065305531),(6, 2, -26627574681345),(5, 3, -39732400793110),(4, 1, -13693604929174),(3, 2, -41317821997467),(2, 1, -16251935134537),(1, 1, -18959458813344),(0, 1, -16257389725841)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,2,[]⟩,⟨2,7,[]⟩,⟨3,4,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨81,0,[]⟩,⟨83,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06702

namespace NOTTKernel.R06702
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06702

namespace NOTTKernel.R06702
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06702

namespace NOTTKernel.R06702
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06702

namespace NOTTKernel.R06702
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06702

namespace NOTTKernel.R06702
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06702

namespace NOTTKernel.R06702
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06702
