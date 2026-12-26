import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,13,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081847603710,[],[[50000000000000000,7,6,7],[26890641249070000000,1,8],[2320030053283000000000,5,7,8],[90941781900000000,1,0],[90941781900000000,1,1],[90941781900000000,1,2],[90941781900000000,1,3],[90941781900000000,1,4],[90941781900000000,1,5],[90941781900000000,1,6],[90941781900000000,1,7]]⟩
def wire : List Int := (([9,2,-26619289417666,29,0,0,0,2761817550427,0,0,1,1,0,2752723372237,0,1,0,9094178190,2,1,1,2752723372237,0,1,0,9094178190,3,2,1,2743629194047,0,2,2,18188356380,1,18188356380,5,2,1,2743629194047,0,1,1,18188356380,7,3,1,2734535015857] ++ ([0,2,5,27282534570,3,27282534570,9,2,1,2743629194047,0,1,1,18188356380,11,3,1,2734535015857,0,2,9,27282534570,3,27282534570,13,3,1,6297315069140,0,2,9,-10661057625279,5,-10661057625279,15,4,1,6288220890950,0,3,13,36376712760,11,-14214743500372,7,-14214743500372,23,4] ++ [1,2725440837667,0,1,7,36376712760,31,5,1,6279126712760,0,2,23,-17768429375465,15,45470890950,35,3,1,2734535015857,0,1,3,27282534570,39,4,1,2725440837667,0,2,35,36376712760,7,36376712760,43,4,1,2725440837667,0,2,35,36376712760,11,36376712760,47,5,1,6279126712760])) ++ ([0,3,43,-17768429375465,39,-17768429375465,15,45470890950,55,5,1,2716346659477,0,2,39,45470890950,23,45470890950,63,6,1,6270032534570,0,3,55,-21322115250558,47,54565069140,31,54565069140,95,6,1,27282534570,0,1,31,37511065069140,127,7,1,18188356380,0,2,95,63659247330,63,43762909247330] ++ ([141,4,1,6648160784384,0,1,13,-1403382860976,143,5,1,6639066606194,0,2,141,45470890950,15,-1754228576220,159,6,1,6629972428004,0,2,143,54565069140,31,-2105074291464,175,6,1,6629972428004,0,2,143,54565069140,47,-2105074291464,191,7,1,6620878249814,0,3,175,63659247330,159,63659247330] ++ [63,-2455920006708,223,7,1,378128249814,0,2,159,43762909247330,95,-2455920006708,255,8,1,369034071624,0,3,223,72753425520,191,50014753425520,127,-2806765721952,447,8,1,6251844178190,0,1,191,2952272572992,511,9,1,0,0,2,447,56266597603710,255,3321306644616])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447,511],29,511,-26619289417666,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2761817550427,0,20411777645569,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2752723372237,0,20402683467379,[(0, 9094178190)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩] [⟨2,2752723372237,0,20402683467379,[(0, 9094178190)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2743629194047,0,20384495110999,[(2, 18188356380),(1, 18188356380)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2743629194047,0,20384495110999,[(1, 18188356380)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2734535015857,0,20357212576429,[(5, 27282534570),(3, 27282534570)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2743629194047,0,23947275164282,[(1, 18188356380)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2734535015857,0,23919992629712,[(9, 27282534570),(3, 27282534570)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6297315069140,0,38171112842844,[(9, -10661057625279),(5, -10661057625279)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6288220890950,0,38134736130084,[(13, 36376712760),(11, -14214743500372),(7, -14214743500372)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2725440837667,0,20320835863669,[(7, 36376712760)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6279126712760,0,38089265239134,[(23, -17768429375465),(15, 45470890950)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2734535015857,0,23037182523146,[(3, 27282534570)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2725440837667,0,23000805810386,[(35, 36376712760),(7, 36376712760)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2725440837667,0,26563585863669,[(35, 36376712760),(11, 36376712760)],[43,47,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6279126712760,0,44332015239134,[(43, -17768429375465),(39, -17768429375465),(15, 45470890950)],[47,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2716346659477,0,22955334919436,[(39, 45470890950),(23, 45470890950)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6270032534570,0,44277450169994,[(55, -21322115250558),(47, 54565069140),(31, 54565069140)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,27282534570,0,578200169994,[(31, 37511065069140)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,18188356380,0,514540922664,[(95, 63659247330),(63, 43762909247330)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,6648160784384,0,47257005277556,[(13, -1403382860976)],[141,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6639066606194,0,47211534386606,[(141, 45470890950),(15, -1754228576220)],[143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6629972428004,0,47156969317466,[(143, 54565069140),(31, -2105074291464)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6629972428004,0,53399719317466,[(143, 54565069140),(47, -2105074291464)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6620878249814,0,53336060070136,[(175, 63659247330),(159, 63659247330),(63, -2455920006708)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,378128249814,0,3394060070136,[(159, 43762909247330),(95, -2455920006708)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,369034071624,0,3321306644616,[(223, 72753425520),(191, 50014753425520),(127, -2806765721952)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨27,6251844178190,0,56266597603710,[(191, 2952272572992)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 56266597603710),(255, 3321306644616)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(28, 252, 2216120471159262),(27, 86, -3522101490901740),(26, 166, 347957665135686),(25, 32, -31621934066624),(24, 86, -3775996932179052),(23, 28, -1209425836475460),(22, 21, -884612877356595),(21, 10, -410365964251180),(20, 2, -77312894738702),(19, 48, -13295618176302),(18, 11, -39015030830171),(17, 37, -1594208481217971),(16, 8, -211863013958528),(15, 18, -761714185669328),(14, 5, -132641738178830),(13, 5, -132641738178830),(12, 2, -53129448697052),(11, 11, -451636746590711),(10, 3, -79585042907298),(9, 8, -319110182684618),(8, 2, -74506129016750),(7, 3, -79694173045578),(6, 1, -26592006883096),(5, 3, -79694173045578),(4, 1, -26592006883096),(3, 2, -53184013766192),(2, 1, -26610195239476),(1, 1, -26610195239476),(0, 1, -26619289417666)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04960

namespace NOTTKernel.R04960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04960

namespace NOTTKernel.R04960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04960

namespace NOTTKernel.R04960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04960

namespace NOTTKernel.R04960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04960

namespace NOTTKernel.R04960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04960

namespace NOTTKernel.R04960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,13,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04960
