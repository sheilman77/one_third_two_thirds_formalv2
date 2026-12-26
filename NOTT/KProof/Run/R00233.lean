import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216383021296834515907136,[],[[8034383494908537003414500000,4,3,4],[3644669491974526791905230000,7,4,5],[3621277063366584599744120000,7,5,6],[335695503276000000,24,6,1214711769170000,8602688867880647],[2387503038335022724480000000,1,0],[2387503038335022724480000000,1,1],[2387503038335022724480000000,1,2],[2387503038335022724480000000,1,3],[2387503038335022724480000000,1,4],[2387503038335022724480000000,1,5],[2387503038335022724480000000,1,6]]⟩
def wire : List Int := (([7,0,-21597972632932,27,0,0,1,3370713458164,0,0,1,1,1,3416899566037,0,1,0,-46186107873,2,1,1,4109720796238,0,1,0,-739007338074,3,2,1,4155906904111,0,2,2,-92372215746,1,-1478014676148,5,2,1,3414934076693,0,1,1,3930978688,7,3,1,4947852314909] ++ ([0,2,5,-4598754714648,3,-2375836232394,9,2,1,2705359440792,0,1,1,1423080250490,11,3,1,3444366778866,0,2,9,-2217022014222,3,2134620375735,13,3,1,2703393951448,0,2,9,5896468032,5,2134620375735,15,4,1,4236312189664,0,3,13,-6131672952864,11,-3167781643192,7,2846160500980,23,4] ++ [1,1812959201791,0,1,7,12539572452472,31,5,1,1101419076546,0,2,23,3557700626225,15,15674465565590,39,4,1,4224171594231,0,1,7,2894722882712,47,5,1,3512631468986,0,2,39,3557700626225,15,3618403603390,55,5,1,1089278481113,0,2,39,15674465565590,23,3618403603390,63,6,1,377738355868])) ++ ([0,3,55,4269240751470,47,18809358678708,31,4342084324068,66,2,1,3731982440370,0,1,2,755476711736,67,3,1,3778168548243,0,2,66,-138558323619,3,1133215067604,71,4,1,4570113959041,0,2,67,-3167781643192,7,1510953423472,75,4,1,3066628422998,0,2,67,2846160500980,11,1510953423472,79,5] ++ ([1,3858573833796,0,3,75,-3959727053990,71,3557700626225,15,1888691779340,87,5,1,1435220845923,0,2,71,15674465565590,23,1888691779340,95,6,1,723680720678,0,3,87,4269240751470,79,18809358678708,31,2266430135208,103,5,1,3846433238363,0,2,71,3618403603390,39,1888691779340,111,6,1,3134893113118,0,3] ++ [103,4269240751470,79,4342084324068,47,2266430135208,119,6,1,711540125245,0,3,103,18809358678708,87,4342084324068,55,2266430135208,127,7,1,0,0,4,119,4980780876715,111,21944251791826,95,5065765044746,63,2644168491076])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127],27,127,-21597972632932,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3370713458164,0,17911836038519,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,3416899566037,0,17958022146392,[(0, -46186107873)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] [⟨2,4109720796238,0,20603176850268,[(0, -739007338074)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,4155906904111,0,20695549066014,[(2, -92372215746),(1, -1478014676148)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3414934076693,0,18472630583760,[(1, 3930978688)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4947852314909,0,23071385298408,[(5, -4598754714648),(3, -2375836232394)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2705359440792,0,16534941895902,[(1, 1423080250490)],[9,11,13,15,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3444366778866,0,19492936737542,[(9, -2217022014222),(3, 2134620375735)],[11,15,31,47,63,75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2703393951448,0,16529045427870,[(9, 5896468032),(5, 2134620375735)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4236312189664,0,22660718380734,[(13, -6131672952864),(11, -3167781643192),(7, 2846160500980)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1812959201791,0,10531812845936,[(7, 12539572452472)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1101419076546,0,6986252815144,[(23, 3557700626225),(15, 15674465565590)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,4224171594231,0,22587874808136,[(7, 2894722882712)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3512631468986,0,21453527169784,[(39, 3557700626225),(15, 3618403603390)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1089278481113,0,6913409242546,[(39, 15674465565590),(23, 3618403603390)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,377738355868,0,2644168491076,[(55, 4269240751470),(47, 18809358678708),(31, 4342084324068)],[63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨16,3731982440370,0,21690990799562,[(2, 755476711736)],[66,67,71,75,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨17,3778168548243,0,21829549123181,[(66, -138558323619),(3, 1133215067604)],[67,71,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4570113959041,0,24997330766373,[(67, -3167781643192),(7, 1510953423472)],[71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3066628422998,0,19915396669464,[(67, 2846160500980),(11, 1510953423472)],[75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3858573833796,0,23875123723454,[(75, -3959727053990),(71, 3557700626225),(15, 1888691779340)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1435220845923,0,9322865200783,[(71, 15674465565590),(23, 1888691779340)],[87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,723680720678,0,5065765044746,[(87, 4269240751470),(79, 18809358678708),(31, 2266430135208)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3846433238363,0,23790139555423,[(71, 3618403603390),(39, 1888691779340)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3134893113118,0,21944251791826,[(103, 4269240751470),(79, 4342084324068),(47, 2266430135208)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,711540125245,0,4980780876715,[(103, 18809358678708),(87, 4342084324068),(55, 2266430135208)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 4980780876715),(111, 21944251791826),(95, 5065765044746),(63, 2644168491076)],[127]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(26, 132, 202291112962106),(25, 24, -99669053648444),(24, 40, -700939210162609),(23, 9, -186999337194566),(22, 40, -184939758180449),(21, 9, -85728416712086),(20, 20, -442686211865535),(19, 6, -115654200634802),(18, 6, -146517822255804),(17, 3, -65005157051386),(16, 1, -21581503259270),(15, 28, -86136997300560),(14, 6, -48902867578024),(13, 11, -221449245834386),(12, 3, -67858011897122),(11, 11, -96066201427506),(10, 3, -38923463187842),(9, 8, -193211564643059),(8, 2, -39720789408665),(7, 3, -63720385356772),(6, 1, -20221078490315),(5, 3, -76542180545258),(4, 1, -21640227762117),(3, 2, -45551525603705),(2, 1, -22336979971006),(1, 1, -21644158740805),(0, 1, -21597972632932)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00233

namespace NOTTKernel.R00233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00233

namespace NOTTKernel.R00233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00233

namespace NOTTKernel.R00233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00233

namespace NOTTKernel.R00233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00233

namespace NOTTKernel.R00233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00233

namespace NOTTKernel.R00233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00233
