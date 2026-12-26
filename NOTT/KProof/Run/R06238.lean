import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,159],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048320399331,[],[[48033633859970000,7,6,7],[1869867502290000000000,5,7,8],[196636614003000,12,5,7],[3130132497710000000,27,9418],[53689332590000000,1,0],[53689332590000000,1,1],[53689332590000000,1,2],[53689332590000000,1,3],[53689332590000000,1,4],[53689332590000000,1,5],[53689332590000000,1,6],[53689332590000000,1,7],[53689332590000000,1,8]]⟩
def wire : List Int := (([9,6,-27918334777713,26,0,0,0,3178452897040,-18780794986260,0,1,1,0,3173083963781,-18780794986260,1,0,5368933259,2,1,1,3173083963781,0,1,0,5368933259,3,2,1,3167715030522,0,2,2,10737866518,1,10737866518,5,2,1,3167715030522,-18780794986260,1,1,10737866518,7,3,1,3162346097263] ++ ([0,2,5,16106799777,3,16106799777,9,2,1,3167715030522,-18780794986260,1,1,10737866518,11,3,1,3162346097263,0,2,9,16106799777,3,16106799777,13,3,1,3162346097263,-18780794986260,2,9,16106799777,5,16106799777,15,4,1,3156977164004,0,3,13,21475733036,11,21475733036,7,21475733036,23,4] ++ [1,3156977164004,0,1,7,21475733036,31,5,1,6215351702625,0,2,23,-15291872693105,15,-15291872693105,39,4,1,2960340550001,0,1,7,808022189048,47,5,1,2954971616742,0,2,39,26844666295,15,1010027736310,55,5,1,2954971616742,0,2,39,26844666295,23,1010027736310,63,6,1,6013346155363])) ++ ([0,3,55,-18350247231726,47,-18350247231726,31,1212033283572,95,6,1,212743413780,0,1,31,36015649733070,127,7,1,10737866518,0,2,95,1414038830834,63,42018258021915,159,6,1,7470247764786,0,1,31,-7529376372966,191,7,1,7268242217524,0,2,159,1414038830834,63,-8784272435127,223,7,1,1467639475941] ++ ([0,2,159,42018258021915,95,-8784272435127,255,8,1,1265633928679,0,3,223,1616044378096,191,48020866310760,127,-10039168497288,415,7,1,6204613836107,0,1,159,8859437500753,447,8,1,6002608288845,0,2,415,1616044378096,191,10125071429432,479,8,1,202005547262,0,2,415,48020866310760,223,10125071429432,511,9] ++ [1,0,0,3,479,1818049925358,447,54023474599605,255,11390705358111])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511],26,511,-27918334777713,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3178452897040,-18780794986260,23543042064212,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3173083963781,-18780794986260,23537673130953,[(0, 5368933259)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨2,3173083963781,0,23537673130953,[(0, 5368933259)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3167715030522,0,23526935264435,[(2, 10737866518),(1, 10737866518)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3167715030522,-18780794986260,23526935264435,[(1, 10737866518)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3162346097263,0,23510828464658,[(5, 16106799777),(3, 16106799777)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3167715030522,-18780794986260,23526935264435,[(1, 10737866518)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3162346097263,0,23510828464658,[(9, 16106799777),(3, 16106799777)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3162346097263,-18780794986260,23510828464658,[(9, 16106799777),(5, 16106799777)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3156977164004,0,23489352731622,[(13, 21475733036),(11, 21475733036),(7, 21475733036)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3156977164004,0,23489352731622,[(7, 21475733036)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6215351702625,0,38781225424727,[(23, -15291872693105),(15, -15291872693105)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2960340550001,0,25046392317307,[(7, 808022189048)],[39,47,55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2954971616742,0,25019547651012,[(39, 26844666295),(15, 1010027736310)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2954971616742,0,25019547651012,[(39, 26844666295),(23, 1010027736310)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6013346155363,0,43369794882738,[(55, -18350247231726),(47, -18350247231726),(31, 1212033283572)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,212743413780,0,2765575691657,[(31, 36015649733070)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,10737866518,0,1351536860823,[(95, 1414038830834),(63, 42018258021915)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,7470247764786,0,53961379376705,[(31, -7529376372966)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,7268242217524,0,59411571668871,[(159, 1414038830834),(63, -8784272435127)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1467639475941,0,11943121354790,[(159, 42018258021915),(95, -8784272435127)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1265633928679,0,11390705358111,[(223, 1616044378096),(191, 48020866310760),(127, -10039168497288)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨22,6204613836107,0,49838916236118,[(159, 8859437500753)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6002608288845,0,54023474599605,[(415, 1616044378096),(191, 10125071429432)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,202005547262,0,1818049925358,[(415, 48020866310760),(223, 10125071429432)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 1818049925358),(447, 54023474599605),(255, 11390705358111)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(25, 183, 963951770402175),(24, 33, 20369523125809),(23, 50, -2066438650949860),(22, 11, -460091027114851),(21, 100, -890219015101938),(20, 22, -270520550625204),(19, 39, -2019001897741913),(18, 11, -557544839623134),(17, 39, -117535757778341),(16, 11, -78549552456738),(15, 28, -1231051857074397),(14, 6, -161717616094887),(13, 11, -295990704638952),(12, 3, -81234296967333),(11, 11, -474721699520508),(10, 3, -83593936335369),(9, 8, -222917163560984),(8, 2, -93333832328838),(7, 3, -83658363534477),(6, 1, -46683022964196),(5, 3, -83658363534477),(4, 1, -46683022964196),(3, 2, -55804455955872),(2, 1, -27912965844454),(1, 1, -46693760830714),(0, 1, -46699129763973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,25,[]⟩,⟨7,7,[]⟩,⟨9,22,[]⟩,⟨11,6,[]⟩,⟨13,9,[]⟩]
def batchB007 : List Choice := [⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R06238

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06238

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06238

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06238

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06238

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06238

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R06238

namespace NOTTKernel.R06238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,159],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06238
