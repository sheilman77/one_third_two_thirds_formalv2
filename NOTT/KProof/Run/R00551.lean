import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018536593363,[],[[35767063577960000,7,2,3],[50923504327400000,4,4,5],[1164484834877000000000,5,3,5],[23373522411340000,7,5,6],[120611076146000000000,25,6,20,157],[26480847660000000,1,0],[26480847660000000,1,1],[26480847660000000,1,2],[26480847660000000,1,3],[26480847660000000,1,4],[26480847660000000,1,5],[26480847660000000,1,6]]⟩
def wire : List Int := (([7,4,-16866984974799,29,0,0,0,2430758116279,0,0,1,1,1,4481585231621,0,1,0,-2050827115342,2,1,1,3046131242198,0,1,0,-615373125919,3,2,1,5096958357540,0,2,2,-4101654230684,1,-1230746251838,5,2,1,13240423829,0,1,1,8936689615584,7,3,1,628613549748] ++ ([0,2,5,-1846119377757,3,13405034423376,9,2,1,5726673834897,0,1,1,-2490177206552,11,3,1,6342046960816,0,2,9,-1846119377757,3,-3735265809828,13,3,1,1258329027105,0,2,9,13405034423376,5,-3735265809828,15,4,1,1910774464175,0,3,13,-2609781748280,11,17725089986564,7,-5128643657708,18,2] ++ [1,2497175803008,0,1,2,1097910878380,19,3,1,4548002918350,0,2,18,-6152481346026,3,1646866317570,23,4,1,79658110558,0,2,19,17873379231168,7,2195821756760,27,4,1,5793091521626,0,2,19,-4980354413104,11,2195821756760,31,5,1,1361819024985,0,3,27,22156362483205,23,-6410804572135,15,2744777195950])) ++ (([47,5,1,626472805742,0,1,15,6421508292165,63,6,1,77517366552,0,2,47,3293732635140,31,7705809950598,66,2,1,2968613875646,0,1,2,155034733104,67,3,1,5019440990988,0,2,66,-6152481346026,3,232552099656,71,4,1,551096183196,0,2,67,17873379231168,7,310069466208,75,4] ++ [1,6264529594264,0,2,67,-4980354413104,11,310069466208,79,5,1,1833257097623,0,3,75,22156362483205,71,-6410804572135,15,387586832760,82,3,1,2419658436456,0,2,66,1646866317570,18,232552099656,83,4,1,4470485551798,0,3,82,-8203308461368,67,2195821756760,19,310069466208,87,5,1,2140744006,0,3]) ++ ([83,22341724038960,71,2744777195950,23,387586832760,91,5,1,5715574155074,0,3,83,-6225443016380,75,2744777195950,27,387586832760,95,6,1,1284301658433,0,4,91,26587634979846,87,-7692965486562,79,3293732635140,31,465104199312,111,6,1,548955439190,0,2,79,7705809950598,47,465104199312,127,7,1,0,0,3] ++ [111,3842688074330,95,8990111609031,63,542621565864])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,66,67,71,75,79,82,83,87,91,95,111,127],29,127,-16866984974799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2430758116279,0,8920297834474,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,66,67,71,75,79,82,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,4481585231621,0,10971124949816,[(0, -2050827115342)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] [⟨2,3046131242198,0,13183934904681,[(0, -615373125919)],[2,3,7,11,15,18,19,23,27,31,47,63,66,67,71,75,79,82,83,87,91,95,111,127]⟩])) (HAppend.hAppend [⟨3,5096958357540,0,17285589135365,[(2, -4101654230684),(1, -1230746251838)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,13240423829,0,2034435334232,[(1, 8936689615584)],[5,7,13,15,23,31,47,63,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,628613549748,0,3880554711989,[(5, -1846119377757),(3, 13405034423376)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5726673834897,0,21053115168265,[(1, -2490177206552)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6342046960816,0,27982952479733,[(9, -1846119377757),(3, -3735265809828)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1258329027105,0,7648080744889,[(9, 13405034423376),(5, -3735265809828)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1910774464175,0,10257862493169,[(13, -2609781748280),(11, 17725089986564),(7, -5128643657708)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2497175803008,0,13405630840371,[(2, 1097910878380)],[18,19,23,27,31,63,82,83,87,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,4548002918350,0,19558112186397,[(18, -6152481346026),(3, 1646866317570)],[19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,79658110558,0,1684732955229,[(19, 17873379231168),(7, 2195821756760)],[23,31,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5793091521626,0,30404793999667,[(19, -4980354413104),(11, 2195821756760)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1361819024985,0,8248431516462,[(27, 22156362483205),(23, -6410804572135),(15, 2744777195950)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,626472805742,0,3836354201004,[(15, 6421508292165)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,77517366552,0,542621565864,[(47, 3293732635140),(31, 7705809950598)],[63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨17,2968613875646,0,15762821203561,[(2, 155034733104)],[66,67,71,75,79,82,83,87,91,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨18,5019440990988,0,21915302549587,[(66, -6152481346026),(3, 232552099656)],[67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,551096183196,0,4041923318419,[(67, 17873379231168),(7, 310069466208)],[71,79,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6264529594264,0,33704860508133,[(67, -4980354413104),(11, 310069466208)],[75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1833257097623,0,11548498024928,[(75, 22156362483205),(71, -6410804572135),(15, 387586832760)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨22,2419658436456,0,15435561700061,[(66, 1646866317570),(18, 232552099656)],[82,83,87,91,95,127]⟩] [⟨23,4470485551798,0,23638870161429,[(82, -8203308461368),(67, 2195821756760),(19, 310069466208)],[83,87,91,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,2140744006,0,1297146122469,[(83, 22341724038960),(71, 2744777195950),(23, 387586832760)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5715574155074,0,35577746588877,[(83, -6225443016380),(75, 2744777195950),(27, 387586832760)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1284301658433,0,8990111609031,[(91, 26587634979846),(87, -7692965486562),(79, 3293732635140),(31, 465104199312)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,548955439190,0,3842688074330,[(79, 7705809950598),(47, 465104199312)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(111, 3842688074330),(95, 8990111609031),(63, 542621565864)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,66,67,71,75,79,82,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(28, 136, 395217515194632),(27, 28, -58091909326380),(26, 80, -390940338098184),(25, 20, -490455605718660),(24, 20, -33380932833220),(23, 8, -166444333220872),(22, 2, -31832352172726),(21, 20, -178944485956032),(20, 6, -151215336995884),(19, 6, -36946668774524),(18, 3, -64747271187709),(17, 1, -17327323367614),(16, 28, 2252163971284),(15, 8, -36984455976804),(14, 20, -141229440144992),(13, 6, -141786575543124),(12, 6, -27517907321764),(11, 3, -60975766606605),(10, 1, -16384447222338),(9, 8, -88356522314124),(8, 2, -21719343157702),(7, 3, -72457210967487),(6, 1, -21407989296693),(5, 3, -26749743678943),(4, 1, -9981122474557),(3, 2, -41732570673381),(2, 1, -17482358100718),(1, 1, -18917812090141),(0, 1, -16866984974799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,39,[]⟩,⟨2,12,[]⟩,⟨3,10,[]⟩]
def batchB003 : List Choice := [⟨5,86,[1]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨82,0,[]⟩,⟨83,0,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00551

namespace NOTTKernel.R00551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00551
