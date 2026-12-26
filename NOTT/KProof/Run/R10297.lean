import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019125229833,[],[[30439777676140000,7,5,6],[347801111619300000,4,6,7],[127816908520000000000,5,4,7],[16750971038365000000,32,8,200,1849,9245,3],[21250255370000000,1,0],[21250255370000000,1,1],[21250255370000000,1,2],[21250255370000000,1,3],[21250255370000000,1,4],[21250255370000000,1,5],[21250255370000000,1,6],[21250255370000000,1,7],[21250255370000000,1,8]]⟩
def wire : List Int := (([9,7,-28727482205326,21,0,0,0,3369319437503,0,0,1,1,0,3367194411966,0,1,0,2125025537,2,1,0,3367194411966,0,1,0,2125025537,3,2,1,3365069386429,0,2,2,4250051074,1,4250051074,5,2,1,3365069386429,0,1,1,4250051074,7,3,1,3490761269412] ++ [0,2,5,-377075648949,3,-377075648949,15,4,1,4498416127275,0,1,7,-4030619431452,23,4,1,3233002426835,0,1,7,1031035370308,31,5,1,4493856493957,0,2,23,-6304270335610,15,22798166590,47,5,1,695732659984,0,1,15,19013417336455,63,6,1,691173026666,0,2,47,27357799908]) ++ ([31,22816100803746,79,5,1,3809058543901,0,1,15,3446787916870,95,6,1,3804498910583,0,2,79,27357799908,31,4136145500244,111,6,1,6375076610,0,2,79,22816100803746,47,4136145500244,127,7,1,1815443292,0,3,111,31917433226,95,26618784271037,63,4825503083618,159,6,1,7844360283875,0,1] ++ ([31,-20103022739508,191,7,1,4041676816584,0,2,159,26618784271037,63,-23453526529426,223,7,1,7155002700501,0,2,159,4825503083618,95,-23453526529426,255,8,1,3352319233210,0,3,223,30421467738328,191,5514860666992,127,-26804030319344,447,8,1,689357583374,0,1,191,26818553865680,511,9,1,0,0,2] ++ [447,6204218250366,255,30170873098890])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511],21,511,-28727482205326,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3369319437503,0,22147003045681,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨1,3367194411966,0,22144878020144,[(0, 2125025537)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,3367194411966,0,22144878020144,[(0, 2125025537)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨3,3365069386429,0,22140627969070,[(2, 4250051074),(1, 4250051074)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3365069386429,0,22140627969070,[(1, 4250051074)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3490761269412,0,22517703618019,[(5, -377075648949),(3, -377075648949)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4498416127275,0,26548323049471,[(7, -4030619431452)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3233002426835,0,24704176331300,[(7, 1031035370308)],[23,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4493856493957,0,31008446666910,[(23, -6304270335610),(15, 22798166590)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,695732659984,0,7534905713016,[(15, 19013417336455)],[47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,691173026666,0,8192345863164,[(47, 27357799908),(31, 22816100803746)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3809058543901,0,26214861016518,[(15, 3446787916870)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,3804498910583,0,29985627050583,[(79, 27357799908),(31, 4136145500244)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6375076610,0,3398760212772,[(79, 22816100803746),(47, 4136145500244)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1815443292,0,3366842779546,[(111, 31917433226),(95, 26618784271037),(63, 4825503083618)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,7844360283875,0,59641556387083,[(31, -20103022739508)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4041676816584,0,33022772116046,[(159, 26618784271037),(63, -23453526529426)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,7155002700501,0,60592340837218,[(159, 4825503083618),(95, -23453526529426)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3352319233210,0,30170873098890,[(223, 30421467738328),(191, 5514860666992),(127, -26804030319344)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,689357583374,0,6204218250366,[(191, 26818553865680)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 6204218250366),(255, 30170873098890)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(20, 69, 142395618863043),(19, 15, -79940868699195),(18, 54, -1499953933533312),(17, 15, -771758483888676),(16, 15, -482219176684395),(15, 6, -323050401793524),(14, 24, -141724471375785),(13, 6, -50535458582751),(12, 9, -266579361832026),(11, 3, -89046042876738),(10, 9, -107799741752259),(9, 3, -42346154617983),(8, 6, -202432265356476),(7, 3, -84201442222068),(6, 3, -99386406627348),(5, 3, -87294548332992),(4, 1, -28721107128715),(3, 2, -57442214257430),(2, 1, -28725357179789),(1, 1, -28725357179789),(0, 1, -28727482205326)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,23,[]⟩,⟨7,22,[]⟩,⟨15,22,[]⟩]
def batchB004 : List Choice := [⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10297

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10297

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10297

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10297

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10297

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10297

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10297

namespace NOTTKernel.R10297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10297
