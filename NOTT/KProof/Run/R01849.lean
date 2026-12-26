import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062985436941,[],[[101852709163200000,4,3,4],[38673564617480000,7,4,5],[22742849960670000000,1,6],[1602069385244000000000,5,5,6],[1246759984872000,13,2,4,5],[89979195630000000,1,0],[89979195630000000,1,1],[89979195630000000,1,2],[89979195630000000,1,3],[89979195630000000,1,4],[89979195630000000,1,5]]⟩
def wire : List Int := ((([7,2,-15889558245117,33,0,0,0,2328272513443,0,0,1,1,0,2393423366151,0,1,0,-65150852708,2,1,1,4956724199963,0,1,0,-2628451686520,3,2,1,5021875052671,0,2,2,-130301705416,1,-5256903373040,5,2,1,1137665461716,0,1,1,2511515808870,7,3,1,3766117148236] ++ [0,2,5,-7885355059560,3,3767273713305,9,2,1,1291749582686,0,1,1,2203347566930,11,3,1,3920201269206,0,2,9,-7885355059560,3,3305021350395,13,3,1,35991678251,0,2,9,3767273713305,5,3305021350395,15,4,1,2664443364771,0,3,13,-10513806746080,11,5023031617740,7,4406695133860,18,2]) ++ ([1,2310276674318,0,1,2,5292895051290,19,3,1,2375427527026,0,2,18,-195452558124,3,7939342576935,23,4,1,1119669622591,0,2,19,5023031617740,7,10585790102580,27,4,1,1273753743561,0,2,19,4406695133860,11,10585790102580,31,5,1,17995839126,0,3,27,6278789522175,23,5508368917325,15,13232237628225] ++ [34,2,1,5610943971660,0,1,2,-1308439543394,35,3,1,5676094824368,0,2,34,-195452558124,3,-1962659315091,39,4,1,4420336919933,0,2,35,5023031617740,7,-2616879086788,43,4,1,4574421040903,0,2,35,4406695133860,11,-2616879086788,47,5,1,3318663136468,0,3,43,6278789522175,39,5508368917325])) ++ (([15,-3271098858485,50,3,1,2964496446015,0,2,34,7939342576935,18,-1962659315091,51,4,1,3029647298723,0,3,50,-260603410832,35,10585790102580,19,-2616879086788,55,5,1,1773889394288,0,3,51,6278789522175,39,13232237628225,23,-3271098858485,59,5,1,1927973515258,0,3,51,5508368917325,43,13232237628225,27,-3271098858485] ++ [63,6,1,672215610823,0,4,59,7534547426610,55,6610042700790,47,15878685153870,31,-3925318630182,99,4,1,5003879213545,0,1,35,2688862443292,103,5,1,3748121309110,0,2,99,6278789522175,39,3361078054115,107,5,1,3902205430080,0,2,99,5508368917325,43,3361078054115,111,6,1,2646447525645,0,3]) ++ ([107,7534547426610,103,6610042700790,47,4033293664938,115,5,1,2357431687900,0,2,99,13232237628225,51,3361078054115,119,6,1,1101673783465,0,3,115,7534547426610,103,15878685153870,55,4033293664938,123,6,1,1255757904435,0,3,115,6610042700790,107,15878685153870,59,4033293664938,127,7,1,0,0,4,123,8790305331045] ++ [119,7711716484255,111,18525132679515,63,4705509275761])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127],33,127,-15889558245117,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2328272513443,0,9250007834281,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2393423366151,0,9315158686989,[(0, -65150852708)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,4956724199963,0,16409033673810,[(0, -2628451686520)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5021875052671,0,19250933757579,[(2, -130301705416),(1, -5256903373040)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1137665461716,0,6803642878119,[(1, 2511515808870)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3766117148236,0,16874349665484,[(5, -7885355059560),(3, 3767273713305)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1291749582686,0,7265895241029,[(1, 2203347566930)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3920201269206,0,17644770270334,[(9, -7885355059560),(3, 3305021350395)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,35991678251,0,3498621527724,[(9, 3767273713305),(5, 3305021350395)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2664443364771,0,14012428273804,[(13, -10513806746080),(11, 5023031617740),(7, 4406695133860)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2310276674318,0,11116138622520,[(2, 5292895051290)],[18,19,23,27,31,50,51,55,59,63,115,119,123,127]⟩] [⟨11,2375427527026,0,11311591180644,[(18, -195452558124),(3, 7939342576935)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1119669622591,0,6288559562904,[(19, 5023031617740),(7, 10585790102580)],[23,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1273753743561,0,7058980167754,[(19, 4406695133860),(11, 10585790102580)],[27,31,59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,17995839126,0,780190645579,[(27, 6278789522175),(23, 5508368917325),(15, 13232237628225)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨15,5610943971660,0,25273080664829,[(2, -1308439543394)],[34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend [⟨16,5676094824368,0,28180131601306,[(34, -195452558124),(3, -1962659315091)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4420336919933,0,24547789604776,[(35, 5023031617740),(7, -2616879086788)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4574421040903,0,25472294330596,[(35, 4406695133860),(11, -2616879086788)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3318663136468,0,20584194429631,[(43, 6278789522175),(39, 5508368917325),(15, -3271098858485)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,2964496446015,0,17333738087894,[(34, 7939342576935),(18, -1962659315091)],[50,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3029647298723,0,17594341498726,[(50, -260603410832),(35, 10585790102580),(19, -2616879086788)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,1773889394288,0,11315551976551,[(51, 6278789522175),(39, 13232237628225),(23, -3271098858485)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1927973515258,0,12240056702371,[(51, 5508368917325),(43, 13232237628225),(27, -3271098858485)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,672215610823,0,4705509275761,[(59, 7534547426610),(55, 6610042700790),(47, 15878685153870),(31, -3925318630182)],[63,127]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,5003879213545,0,28478501539090,[(35, 2688862443292)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,3748121309110,0,23590401638125,[(99, 6278789522175),(39, 3361078054115)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3902205430080,0,24668990484915,[(99, 5508368917325),(43, 3361078054115)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2646447525645,0,18525132679515,[(107, 7534547426610),(103, 6610042700790),(47, 4033293664938)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,2357431687900,0,15246263910865,[(99, 13232237628225),(51, 3361078054115)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,1101673783465,0,7711716484255,[(115, 7534547426610),(103, 15878685153870),(55, 4033293664938)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,1255757904435,0,8790305331045,[(115, 6610042700790),(107, 15878685153870),(59, 4033293664938)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,0,0,0,[(123, 8790305331045),(119, 7711716484255),(111, 18525132679515),(63, 4705509275761)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(32, 198, 1106993165265746),(31, 40, -91842059138396),(30, 40, -63952833242826),(29, 11, -94053526155380),(28, 38, -351800388393002),(27, 9, -132373276992336),(26, 9, -126980332758386),(25, 3, -55740557441379),(24, 80, -125888210454480),(23, 20, -161699765382960),(22, 20, -149373035705360),(21, 8, -104898306031596),(20, 2, -27074881093534),(19, 20, -300413963087640),(18, 6, -113324294627622),(17, 6, -110242612208222),(16, 3, -63807144771255),(15, 1, -19826449475031),(14, 20, -36360579300280),(13, 6, -47310948680782),(12, 6, -44229266261382),(11, 3, -37401806392519),(10, 1, -13225114880347),(9, 8, -121401216020916),(8, 2, -20122259756150),(7, 3, -54886597997583),(6, 1, -13751361530895),(5, 3, -53653925029823),(4, 1, -13443193288955),(3, 2, -39859924107918),(2, 1, -18518009931637),(1, 1, -15954709097825),(0, 1, -15889558245117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01849

namespace NOTTKernel.R01849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01849

namespace NOTTKernel.R01849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01849

namespace NOTTKernel.R01849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01849

namespace NOTTKernel.R01849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01849

namespace NOTTKernel.R01849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01849

namespace NOTTKernel.R01849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01849
