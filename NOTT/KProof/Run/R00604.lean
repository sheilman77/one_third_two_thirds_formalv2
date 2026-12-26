import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004994387139,[],[[338888524253600000,0,2,3],[589399348878500000,0,3,4],[11840574560500000,4,5,6],[29935776153700000000,25,6,20,157],[7134838770000000,1,0],[7134838770000000,1,1],[7134838770000000,1,2],[7134838770000000,1,3],[7134838770000000,1,4],[7134838770000000,1,5],[7134838770000000,1,6]]⟩
def wire : List Int := (([7,4,-7778335419377,26,0,0,0,603709910211,0,0,1,1,1,602996426334,0,1,0,713483877,2,1,1,602996426334,0,1,0,713483877,3,2,1,610902880738,0,2,2,-15812908808,1,-15812908808,5,2,1,602282942457,0,1,1,1426967754,7,3,1,610189396861] ++ ([0,2,5,-23719363212,3,2140451631,9,2,1,602282942457,0,1,1,3390312210290,11,3,1,610189396861,0,2,9,-23719363212,3,3391025694167,13,3,1,601569458580,0,2,9,2140451631,5,2140451631,15,4,1,609475912984,0,3,13,-31625817616,11,2853935508,7,2853935508,19,3] ++ [1,610189396861,0,1,3,5896133940416,23,4,1,618095851265,0,2,19,-31625817616,7,5862367671169,27,4,1,609475912984,0,2,19,3391739178044,11,2853935508,31,5,1,617382367388,0,3,27,-39532272020,23,3567419385,15,-39532272020,35,3,1,483163712976,0,1,3,383217503286,39,4])) ++ ([1,482450229099,0,2,35,2853935508,7,510956671048,43,4,1,482450229099,0,2,35,3391739178044,11,510956671048,47,5,1,481736745222,0,3,43,3567419385,39,3567419385,15,638695838810,51,4,1,482450229099,0,2,35,5896847424293,19,510956671048,55,5,1,490356683503,0,3,51,-39532272020] ++ ([39,5854461216765,23,638695838810,59,5,1,481736745222,0,3,51,3392452661921,43,3567419385,27,638695838810,63,6,1,489643199626,0,4,59,-47438726424,55,4280903262,47,-47438726424,31,766435006572,87,5,1,128452651639,0,1,23,2448215998130,95,6,1,127739167762,0,2,87,4280903262,31,2937859197756] ++ [119,6,1,713483877,0,2,87,766435006572,55,2937859197756,127,7,1,0,0,3,119,4994387139,95,894174174334,63,3427502397382])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127],26,127,-7778335419377,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,603709910211,0,3754603104206,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,602996426334,0,3753889620329,[(0, 713483877)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] [⟨2,602996426334,0,3753889620329,[(0, 713483877)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,610902880738,0,3769702529137,[(2, -15812908808),(1, -15812908808)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,602282942457,0,3763015734085,[(1, 1426967754)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,610189396861,0,3795355035578,[(5, -23719363212),(3, 2140451631)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,602282942457,0,3763015734085,[(1, 3390312210290)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,610189396861,0,3795355035578,[(9, -23719363212),(3, 3391025694167)],[11,15,27,31,43,47,59,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,601569458580,0,3760875282454,[(9, 2140451631),(5, 2140451631)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,609475912984,0,3792501100070,[(13, -31625817616),(11, 2853935508),(7, 2853935508)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,610189396861,0,3188019574225,[(3, 5896133940416)],[19,23,27,31,51,55,59,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,618095851265,0,3219645391841,[(19, -31625817616),(7, 5862367671169)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,609475912984,0,3792501100070,[(19, 3391739178044),(11, 2853935508)],[27,31,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,617382367388,0,3832033372090,[(27, -39532272020),(23, 3567419385),(15, -39532272020)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,483163712976,0,3386485025851,[(3, 383217503286)],[35,39,43,47,51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,482450229099,0,3383631090343,[(35, 2853935508),(7, 510956671048)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,482450229099,0,3383631090343,[(35, 3391739178044),(11, 510956671048)],[43,47,59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,481736745222,0,3380063670958,[(43, 3567419385),(39, 3567419385),(15, 638695838810)],[47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,482450229099,0,2903321312875,[(35, 5896847424293),(19, 510956671048)],[51,55,59,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,490356683503,0,2942853584895,[(51, -39532272020),(39, 5854461216765),(23, 638695838810)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,481736745222,0,3380063670958,[(51, 3392452661921),(43, 3567419385),(27, 638695838810)],[59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,489643199626,0,3427502397382,[(59, -47438726424),(55, 4280903262),(47, -47438726424),(31, 766435006572)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,128452651639,0,771429393711,[(23, 2448215998130)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,127739167762,0,894174174334,[(87, 4280903262),(31, 2937859197756)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,713483877,0,4994387139,[(87, 766435006572),(55, 2937859197756)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 4994387139),(95, 894174174334),(63, 3427502397382)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119]⟩
def initial : Sparse.Cells := [(25, 106, 58438438148444),(24, 19, 27740644676905),(23, 23, -13680750815179),(22, 5, 2587826444829),(21, 64, -195642508511053),(20, 14, -18956644095879),(19, 14, -19809385569368),(18, 4, -5799428299146),(17, 18, -100042755028276),(16, 5, -19719933701516),(15, 5, -36664359914196),(14, 2, -14820434682044),(13, 18, -69171447335926),(12, 5, -10218409033876),(11, 5, -9653253545821),(10, 2, -3794601807784),(9, 8, -48803702316894),(8, 2, -12159223789694),(7, 3, -13215847388704),(6, 1, -4387309725210),(5, 3, -23382503116312),(4, 1, -7776194967746),(3, 2, -15586869688616),(2, 1, -7777621935500),(1, 1, -7777621935500),(0, 1, -7778335419377)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,58,[]⟩]
def batchB001 : List Choice := [⟨2,45,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00604

namespace NOTTKernel.R00604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00604
