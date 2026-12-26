import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,59],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042563988811,[],[[55530367721600000,4,3,4],[38824490481310000,7,4,5],[22411824735690000000,1,6],[1647347144392000000000,5,5,6],[1679798226523000,13,2,4,5],[60805698300000000,1,0],[60805698300000000,1,1],[60805698300000000,1,2],[60805698300000000,1,3],[60805698300000000,1,4],[60805698300000000,1,5]]⟩
def wire : List Int := (([7,2,-15111946744955,27,0,0,0,2277665892547,0,0,1,1,0,2312011430419,0,1,0,-34345537872,2,1,1,4924341285724,0,1,0,-2646675393177,3,2,1,4958686823596,0,2,2,-68691075744,1,-5293350786354,5,2,1,626132634066,0,1,1,3371757592706,7,3,1,3272808027243] ++ ([0,2,5,-7940026179531,3,5057636389059,9,2,1,1710201075672,0,1,1,1203620709494,11,3,1,4356876468849,0,2,9,-7940026179531,3,1805431064241,13,3,1,24322279319,0,2,9,5057636389059,5,1805431064241,15,4,1,2670997672496,0,3,13,-10586701572708,11,6743515185412,7,2407241418988,18,2] ++ [1,2265504752888,0,1,2,5317673065672,19,3,1,2299850290760,0,2,18,-103036613616,3,7976509598508,23,4,1,613971494407,0,2,19,6743515185412,7,10635346131344,27,4,1,1698039936013,0,2,19,2407241418988,11,10635346131344,31,5,1,12161139660,0,3,27,8429393981765,23,3009051773735,15,13294182664180])) ++ ([34,2,1,5506015475241,0,1,2,-1163348379034,35,3,1,5540361013113,0,2,34,-103036613616,3,-1745022568551,39,4,1,3854482216760,0,2,35,6743515185412,7,-2326696758068,43,4,1,4938550658366,0,2,35,2407241418988,11,-2326696758068,47,5,1,3252671862013,0,3,43,8429393981765,39,3009051773735] ++ ([15,-2908370947585,50,3,1,2847178942405,0,2,34,7976509598508,18,-1745022568551,51,4,1,2881524480277,0,3,50,-137382151488,35,10635346131344,19,-2326696758068,55,5,1,1195645683924,0,3,51,8429393981765,39,13294182664180,23,-2908370947585,59,5,1,2279714125530,0,3,51,3009051773735,43,13294182664180,27,-2908370947585] ++ [63,6,1,593835329177,0,4,59,10115272778118,55,3610862128482,47,15953019197016,31,-3490045137102,123,6,1,1685878796353,0,1,59,3563011975062,127,7,1,0,0,2,123,11801151574471,63,4156847304239])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,123,127],27,127,-15111946744955,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2277665892547,0,8517126377684,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,123,127]⟩] [⟨1,2312011430419,0,8551471915556,[(0, -34345537872)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩]) (HAppend.hAppend [⟨2,4924341285724,0,15634005578340,[(0, -2646675393177)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,123,127]⟩] (HAppend.hAppend [⟨3,4958686823596,0,18395878724792,[(2, -68691075744),(1, -5293350786354)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,626132634066,0,5179714322850,[(1, 3371757592706)],[5,7,13,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3272808027243,0,14311200072216,[(5, -7940026179531),(3, 5057636389059)],[7,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1710201075672,0,8431919647668,[(1, 1203620709494)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4356876468849,0,19731542280246,[(9, -7940026179531),(3, 1805431064241)],[11,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,24322279319,0,3374283258609,[(9, 5057636389059),(5, 1805431064241)],[13,15,31,47,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2670997672496,0,13960984831317,[(13, -10586701572708),(11, 6743515185412),(7, 2407241418988)],[15,31,47,63,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2265504752888,0,10316332512668,[(2, 5317673065672)],[18,19,23,27,31,50,51,55,59,63,123,127]⟩] (HAppend.hAppend [⟨11,2299850290760,0,10419369126284,[(18, -103036613616),(3, 7976509598508)],[19,23,27,31,51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,613971494407,0,3675853940872,[(19, 6743515185412),(7, 10635346131344)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1698039936013,0,9096196148902,[(19, 2407241418988),(11, 10635346131344)],[27,31,59,63,123,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,12161139660,0,666802167137,[(27, 8429393981765),(23, 3009051773735),(15, 13294182664180)],[31,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨15,5506015475241,0,24036230861506,[(2, -1163348379034)],[34,35,39,43,47,50,51,55,59,63,123,127]⟩] (HAppend.hAppend [⟨16,5540361013113,0,26832449545830,[(34, -103036613616),(3, -1745022568551)],[35,39,43,47,51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3854482216760,0,21061892096901,[(35, 6743515185412),(7, -2326696758068)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4938550658366,0,27566302746537,[(35, 2407241418988),(11, -2326696758068)],[43,47,59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3252671862013,0,20109866501255,[(43, 8429393981765),(39, 3009051773735),(15, -2908370947585)],[47,63,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2847178942405,0,16059721262998,[(34, 7976509598508),(18, -1745022568551)],[50,51,55,59,63,123,127]⟩] (HAppend.hAppend [⟨21,2881524480277,0,16197103414486,[(50, -137382151488),(35, 10635346131344),(19, -2326696758068)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,1195645683924,0,7767709432721,[(51, 8429393981765),(39, 13294182664180),(23, -2908370947585)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,2279714125530,0,14272120082357,[(51, 3009051773735),(43, 13294182664180),(27, -2908370947585)],[59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,593835329177,0,4156847304239,[(59, 10115272778118),(55, 3610862128482),(47, 15953019197016),(31, -3490045137102)],[63,127]⟩] (List.replicate 59 (default : Site)))) (HAppend.hAppend [⟨25,1685878796353,0,11801151574471,[(59, 3563011975062)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 11801151574471),(63, 4156847304239)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,123]⟩
def initial : Sparse.Cells := [(26, 100, 404149394352565),(25, 20, -107820774579365),(24, 80, -56600646896610),(23, 20, -179081014080605),(22, 20, -92355538752125),(21, 8, -96120180065875),(20, 2, -25131432559669),(19, 20, -284093565591200),(18, 6, -117079166475620),(17, 6, -95397797643500),(16, 3, -60782008550941),(15, 1, -18921970517166),(14, 20, -24852707802960),(13, 6, -52268952028560),(12, 6, -30587583196440),(11, 3, -34857922772117),(10, 1, -12440949072460),(9, 8, -116980308424400),(8, 2, -18854138810154),(7, 3, -56538791907439),(6, 1, -13942671573333),(5, 3, -47866244374591),(4, 1, -11774534690121),(3, 2, -38266956283057),(2, 1, -17758622138132),(1, 1, -15146292282827),(0, 1, -15111946744955)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01856

namespace NOTTKernel.R01856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01856

namespace NOTTKernel.R01856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01856

namespace NOTTKernel.R01856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01856

namespace NOTTKernel.R01856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01856

namespace NOTTKernel.R01856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01856

namespace NOTTKernel.R01856
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,59],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01856
