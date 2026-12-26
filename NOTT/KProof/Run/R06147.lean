import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,151],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078436035117,[],[[47172259974040000,7,6,7],[2281430599935000000000,5,7,8],[282774002596000,12,5,7],[2718569400065000000,27,9418],[87151150130000000,1,0],[87151150130000000,1,1],[87151150130000000,1,2],[87151150130000000,1,3],[87151150130000000,1,4],[87151150130000000,1,5],[87151150130000000,1,6],[87151150130000000,1,7],[87151150130000000,1,8]]⟩
def wire : List Int := (([9,6,-24144922558258,30,0,0,0,2797005435181,-16311416400390,0,1,1,0,2788290320168,-16311416400390,1,0,8715115013,2,1,1,2788290320168,0,1,0,8715115013,3,2,1,2779575205155,0,2,2,17430230026,1,17430230026,5,2,1,2779575205155,-16311416400390,1,1,17430230026,7,3,1,2770860090142] ++ ([0,2,5,26145345039,3,26145345039,9,2,1,2779575205155,-16311416400390,1,1,17430230026,11,3,1,2770860090142,0,2,9,26145345039,3,26145345039,13,3,1,2770860090142,-16311416400390,2,9,26145345039,5,26145345039,15,4,1,2762144975129,0,3,13,34860460052,11,34860460052,7,34860460052,23,4] ++ [1,6216042096719,0,1,7,-13780728026308,31,5,1,6207326981706,0,2,23,43575575065,15,-17225910032885,39,4,1,2479370972533,0,1,7,1165956470436,47,5,1,2470655857520,0,2,39,43575575065,15,1457445588045,55,5,1,5924552979110,0,2,39,-17225910032885,23,1457445588045,63,6,1,5915837864097])) ++ (([0,3,55,52290690078,47,-20671092039462,31,1748934705654,95,6,1,308919347635,0,1,31,35390445804426,127,7,1,17430230026,0,2,95,2040423823263,63,41288853438497,151,5,1,6644465781836,0,1,23,-2142118425585,159,6,1,6635750666823,0,2,151,52290690078,31,-2570542110702,183,6,1,6352976664227] ++ [0,2,151,1748934705654,55,-2570542110702,191,7,1,6344261549214,0,3,183,61005805091,159,2040423823263,63,-2998965795819,223,7,1,737343032752,0,2,159,41288853438497,95,-2998965795819,255,8,1,445853915143,0,3,223,2331912940872,191,47187261072568,127,-3427389480936,407,6,1,6198611866693,0,1,151,2675123490858]) ++ ([415,7,1,6189896751680,0,2,407,61005805091,159,3120977406001,439,7,1,5907122749084,0,2,407,2040423823263,183,3120977406001,447,8,1,5898407634071,0,3,439,69720920104,415,2331912940872,191,3566831321144,479,8,1,291489117609,0,2,415,47187261072568,223,3566831321144,511,9,1,0,0,3] ++ [479,2623402058481,447,53085668706639,255,4012685236287])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511],30,511,-24144922558258,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2797005435181,-16311416400390,20877406500285,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (HAppend.hAppend [⟨1,2788290320168,-16311416400390,20868691385272,[(0, 8715115013)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] [⟨2,2788290320168,0,20868691385272,[(0, 8715115013)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2779575205155,0,20851261155246,[(2, 17430230026),(1, 17430230026)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2779575205155,-16311416400390,20851261155246,[(1, 17430230026)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2770860090142,0,20825115810207,[(5, 26145345039),(3, 26145345039)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2779575205155,-16311416400390,20851261155246,[(1, 17430230026)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2770860090142,0,20825115810207,[(9, 26145345039),(3, 26145345039)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2770860090142,-16311416400390,20825115810207,[(9, 26145345039),(5, 26145345039)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2762144975129,0,20790255350155,[(13, 34860460052),(11, 34860460052),(7, 34860460052)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6216042096719,0,38059740958105,[(7, -13780728026308)],[23,31,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6207326981706,0,38016165383040,[(23, 43575575065),(15, -17225910032885)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2479370972533,0,21246632729451,[(7, 1165956470436)],[39,47,55,63,127,183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2470655857520,0,21203057154386,[(39, 43575575065),(15, 1457445588045)],[47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5924552979110,0,41926439883926,[(39, -17225910032885),(23, 1457445588045)],[55,63,127,183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5915837864097,0,41874149193848,[(55, 52290690078),(47, -20671092039462),(31, 1748934705654)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,308919347635,0,2625719578614,[(31, 35390445804426)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,17430230026,0,585295755351,[(95, 2040423823263),(63, 41288853438497)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,6644465781836,0,47531377508200,[(23, -2142118425585)],[151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6635750666823,0,47479086818122,[(151, 52290690078),(31, -2570542110702)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,6352976664227,0,51260952113946,[(151, 1748934705654),(55, -2570542110702)],[183,191,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6344261549214,0,51199946308855,[(183, 61005805091),(159, 2040423823263),(63, -2998965795819)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,737343032752,0,6190233379625,[(159, 41288853438497),(95, -2998965795819)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,445853915143,0,4012685236287,[(223, 2331912940872),(191, 47187261072568),(127, -3427389480936)],[255,511]⟩] (List.replicate 151 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6198611866693,0,49871668936140,[(151, 2675123490858)],[407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,6189896751680,0,49810663131049,[(407, 61005805091),(159, 3120977406001)],[415,447,479,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5907122749084,0,53155389626743,[(407, 2040423823263),(183, 3120977406001)],[439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5898407634071,0,53085668706639,[(439, 69720920104),(415, 2331912940872),(191, 3566831321144)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,291489117609,0,2623402058481,[(415, 47187261072568),(223, 3566831321144)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 2623402058481),(447, 53085668706639),(255, 4012685236287)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479]⟩
def initial : Sparse.Cells := [(29, 237, 2021286871836819),(28, 42, 129952620433000),(27, 80, -3012875470732460),(26, 12, -437739379082532),(25, 17, -660068693982438),(24, 3, -112021064487645),(23, 115, 85714536975952),(22, 25, -101332906846818),(21, 51, -2137454966081906),(20, 9, -359928382718685),(19, 14, -591924330594080),(18, 3, -120046434960219),(17, 39, -6677538561588),(16, 11, -54463900637687),(15, 28, -1130746196257710),(14, 6, -229705499211216),(13, 11, -249451906028701),(12, 3, -68780026193232),(11, 11, -443758804486373),(10, 3, -113620079683464),(9, 8, -192462171265024),(8, 2, -80808096537140),(7, 3, -72277895604540),(6, 1, -40430193613609),(5, 3, -72277895604540),(4, 1, -40430193613609),(3, 2, -48237554426438),(2, 1, -24136207443245),(1, 1, -40447623843635),(0, 1, -40456338958648)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,17,[]⟩,⟨7,2,[]⟩,⟨9,15,[]⟩,⟨11,2,[]⟩,⟨13,9,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06147

namespace NOTTKernel.R06147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06147

namespace NOTTKernel.R06147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06147

namespace NOTTKernel.R06147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06147

namespace NOTTKernel.R06147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06147

namespace NOTTKernel.R06147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06147

namespace NOTTKernel.R06147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,151],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06147
