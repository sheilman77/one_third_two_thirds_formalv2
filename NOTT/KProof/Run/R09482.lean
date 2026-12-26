import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038832651063,[],[[47735842093810000,7,6,7],[671213151176000000000,5,7,8],[226415790619000,28,5,7,5],[43287868488240000000,32,8,100,953,9530,5],[43147390070000000,1,0],[43147390070000000,1,1],[43147390070000000,1,2],[43147390070000000,1,3],[43147390070000000,1,4],[43147390070000000,1,5],[43147390070000000,1,6],[43147390070000000,1,7],[43147390070000000,1,8]]⟩
def wire : List Int := (([9,7,-39601027772859,21,0,0,0,4367619499886,0,0,1,1,0,4363304760879,0,1,0,4314739007,2,1,0,4363304760879,0,1,0,4314739007,3,2,1,4358990021872,0,2,2,8629478014,1,8629478014,5,2,1,4358990021872,0,1,1,8629478014,7,3,1,4354675282865] ++ [0,2,5,12944217021,3,12944217021,11,3,1,4354675282865,0,1,3,12944217021,15,4,1,4350360543858,0,2,11,17258956028,7,17258956028,21,3,1,4354675282865,0,1,5,12944217021,23,4,1,4350360543858,0,2,21,17258956028,7,17258956028,31,5,1,6203733311269,0,2]) ++ ([23,-9266863837055,15,-9266863837055,47,5,1,4119630014232,0,1,15,1153652648130,63,6,1,5973002781643,0,2,47,-11120236604466,31,1384383177756,95,6,1,239360007640,0,1,31,35786239821774,127,7,1,8629478014,0,2,95,1615113707382,63,41750613125403,159,6,1,9856992269910,0,1,31,-21919553751846] ++ ([191,7,1,9626261740284,0,2,159,1615113707382,63,-25572812710487,223,7,1,3892618966281,0,2,159,41750613125403,95,-25572812710487,255,8,1,3661888436655,0,3,223,1845844237008,191,47714986429032,127,-29226071669128,447,8,1,5964373303629,0,1,191,29295107493240,511,9,1,0,0,2,447,53679359732661] ++ [255,32956995929895])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,447,511],21,511,-39601027772859,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4367619499886,0,31908561342938,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,447,511]⟩] [⟨1,4363304760879,0,31904246603931,[(0, 4314739007)],[1,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,4363304760879,0,31904246603931,[(0, 4314739007)],[2,3,7,11,15,23,31,47,63,95,127,159,191,223,255,447,511]⟩] [⟨3,4358990021872,0,31895617125917,[(2, 8629478014),(1, 8629478014)],[3,7,11,15,23,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4358990021872,0,31895617125917,[(1, 8629478014)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4354675282865,0,31882672908896,[(5, 12944217021),(3, 12944217021)],[7,15,23,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4354675282865,0,31882672908896,[(3, 12944217021)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4350360543858,0,31865413952868,[(11, 17258956028),(7, 17258956028)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4354675282865,0,31882672908896,[(5, 12944217021)],[21,23,31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4350360543858,0,31865413952868,[(21, 17258956028),(7, 17258956028)],[23,31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6203733311269,0,41132277789923,[(23, -9266863837055),(15, -9266863837055)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4119630014232,0,34361300781704,[(15, 1153652648130)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5973002781643,0,45481537386170,[(47, -11120236604466),(31, 1384383177756)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,239360007640,0,5346037968149,[(31, 35786239821774)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,8629478014,0,3730924260767,[(95, 1615113707382),(63, 41750613125403)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,9856992269910,0,76553453292306,[(31, -21919553751846)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,9626261740284,0,80671982358927,[(159, 1615113707382),(63, -25572812710487)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,3892618966281,0,34802840166903,[(159, 41750613125403),(95, -25572812710487)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3661888436655,0,32956995929895,[(223, 1845844237008),(191, 47714986429032),(127, -29226071669128)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,5964373303629,0,53679359732661,[(191, 29295107493240)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 53679359732661),(255, 32956995929895)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(20, 87, 365262985524362),(19, 23, -980980135055487),(18, 64, -1997629892784634),(17, 18, -608445017593596),(16, 23, -1654767607400007),(15, 9, -636698681745210),(14, 23, -192887503534967),(13, 9, -117346539582630),(12, 14, -674585571074417),(11, 5, -192021138673295),(10, 9, -439422697978596),(9, 4, -158231521531156),(8, 1, -39575139338817),(7, 5, -197789401913945),(6, 2, -79150278677634),(5, 3, -118725418016451),(4, 1, -39588083555838),(3, 2, -79176167111676),(2, 1, -39596713033852),(1, 1, -39596713033852),(0, 1, -39601027772859)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def batchB014 : List Choice := [⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R09482

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09482

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09482

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09482

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09482

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09482

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R09482

namespace NOTTKernel.R09482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09482
