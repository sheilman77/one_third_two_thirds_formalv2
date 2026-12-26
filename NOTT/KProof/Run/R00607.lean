import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00607
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073073758758,[],[[29811740190860000,7,4,5],[2500000000000000000000,5,5,6],[1237819163562000,12,2,5],[781006817352000,12,3,5],[125000000000000000000,25,6,20,157],[104391083940000000,1,0],[104391083940000000,1,1],[104391083940000000,1,2],[104391083940000000,1,3],[104391083940000000,1,4],[104391083940000000,1,5],[104391083940000000,1,6]]⟩
def wire : List Int := (([7,4,-15166081770018,30,0,0,0,2573073758757,0,0,1,1,1,2562634650363,0,1,0,10439108394,2,1,1,2562634650363,0,1,0,10439108394,3,2,1,5793166344413,0,2,2,-6461063388100,1,-6461063388100,5,2,1,1314376378407,0,1,1,2496516543912,7,3,1,4544908072457] ++ ([0,2,5,-9691595082150,3,3744774815868,9,2,1,1771188724617,0,1,1,1582891851492,11,3,1,5001720418667,0,2,9,-9691595082150,3,2374337777238,13,3,1,522930452661,0,2,9,3744774815868,5,2374337777238,15,4,1,3753462146711,0,3,13,-12922126776200,11,4993033087824,7,3165783702984,19,3] ++ [1,2060582414490,0,1,3,11197751789769,23,4,1,812324142534,0,2,19,4993033087824,7,14930335719692,27,4,1,1269136488744,0,2,19,3165783702984,11,14930335719692,31,5,1,20878216788,0,3,27,6241291359780,23,3957229628730,15,18662919649615,35,3,1,5782727236019,0,1,3,31317325182,39,4])) ++ (([1,4534468964063,0,2,35,4993033087824,7,41756433576,43,4,1,4991281310273,0,2,35,3165783702984,11,41756433576,47,5,1,3743023038317,0,3,43,6241291359780,39,3957229628730,15,52195541970,51,4,1,2050143306096,0,2,35,14930335719692,19,41756433576,55,5,1,801885034140,0,3,51,6241291359780] ++ [39,18662919649615,23,52195541970,59,5,1,1258697380350,0,3,51,3957229628730,43,18662919649615,27,52195541970,63,6,1,10439108394,0,4,59,7489549631736,55,4748675554476,47,22395503579538,31,62634650364,99,4,1,5772288127625,0,1,35,41756433576,103,5,1,4524029855669,0,2,99,6241291359780,39,52195541970]) ++ ([107,5,1,4980842201879,0,2,99,3957229628730,43,52195541970,111,6,1,3732583929923,0,3,107,7489549631736,103,4748675554476,47,62634650364,115,5,1,2039704197702,0,2,99,18662919649615,51,52195541970,119,6,1,791445925746,0,3,115,7489549631736,103,22395503579538,55,62634650364,123,6,1,1248258271956] ++ [0,3,115,4748675554476,107,22395503579538,59,62634650364,127,7,1,0,0,4,123,8737807903692,119,5540121480222,111,26128087509461,63,73073758758])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127],30,127,-15166081770018,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2573073758757,0,10757794712081,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2562634650363,0,10747355603687,[(0, 10439108394)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,2562634650363,0,13822659527345,[(0, 10439108394)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5793166344413,0,20283722915445,[(2, -6461063388100),(1, -6461063388100)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1314376378407,0,8250839059775,[(1, 2496516543912)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4544908072457,0,19023273757544,[(5, -9691595082150),(3, 3744774815868)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1771188724617,0,9621276098405,[(1, 1582891851492)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5001720418667,0,21307335488594,[(9, -9691595082150),(3, 2374337777238)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,522930452661,0,5876501282537,[(9, 3744774815868),(5, 2374337777238)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3753462146711,0,18798628058737,[(13, -12922126776200),(11, 4993033087824),(7, 3165783702984)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2060582414490,0,9085971125676,[(3, 11197751789769)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,812324142534,0,4092938037852,[(19, 4993033087824),(7, 14930335719692)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1269136488744,0,6376999768902,[(19, 3165783702984),(11, 14930335719692)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,20878216788,0,135708409122,[(27, 6241291359780),(23, 3957229628730),(15, 18662919649615)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,5782727236019,0,25993376392706,[(3, 31317325182)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4534468964063,0,23484668962849,[(35, 4993033087824),(7, 41756433576)],[39,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4991281310273,0,26225543040109,[(35, 3165783702984),(11, 41756433576)],[43,47,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3743023038317,0,22468577338296,[(43, 6241291359780),(39, 3957229628730),(15, 52195541970)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,2050143306096,0,11063040673014,[(35, 14930335719692),(19, 41756433576)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,801885034140,0,4821749313234,[(51, 6241291359780),(39, 18662919649615),(23, 52195541970)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,1258697380350,0,7562623390494,[(51, 3957229628730),(43, 18662919649615),(27, 52195541970)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,10439108394,0,73073758758,[(59, 7489549631736),(55, 4748675554476),(47, 22395503579538),(31, 62634650364)],[63,127]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨22,5772288127625,0,31692590761573,[(35, 41756433576)],[99,103,107,111,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4524029855669,0,27935625059760,[(99, 6241291359780),(39, 52195541970)],[103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4980842201879,0,31133311483230,[(99, 3957229628730),(43, 52195541970)],[107,111,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,3732583929923,0,26128087509461,[(107, 7489549631736),(103, 4748675554476),(47, 62634650364)],[111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2039704197702,0,13029671111958,[(99, 18662919649615),(51, 52195541970)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,791445925746,0,5540121480222,[(115, 7489549631736),(103, 22395503579538),(55, 62634650364)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1248258271956,0,8737807903692,[(115, 4748675554476),(107, 22395503579538),(59, 62634650364)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 8737807903692),(119, 5540121480222),(111, 26128087509461),(63, 73073758758)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(29, 150, 961845339609558),(28, 27, -41441978844201),(27, 27, 10634628623739),(26, 6, -39617144777280),(25, 32, -447608693738188),(24, 7, -133374850794264),(23, 7, -121497729792804),(22, 2, -43087264581932),(21, 64, 213981769339266),(20, 14, -54587446761375),(19, 14, -30833204758455),(18, 4, -34064501662458),(17, 18, -279531113161156),(16, 5, -98463023179642),(15, 5, -91154025640282),(14, 2, -43170777449084),(13, 18, 3351893275048),(12, 5, -31464416392120),(11, 5, -24155418852760),(10, 2, -20837908519910),(9, 8, -141324233619542),(8, 2, -20112764334738),(7, 3, -61749082437254),(6, 1, -13572750810132),(5, 3, -58094583667574),(4, 1, -12659126117712),(3, 2, -43233412099448),(2, 1, -15155642661624),(1, 1, -15155642661624),(0, 1, -15166081770018)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00607

namespace NOTTKernel.R00607
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00607

namespace NOTTKernel.R00607
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00607

namespace NOTTKernel.R00607
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00607

namespace NOTTKernel.R00607
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00607

namespace NOTTKernel.R00607
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00607

namespace NOTTKernel.R00607
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00607
