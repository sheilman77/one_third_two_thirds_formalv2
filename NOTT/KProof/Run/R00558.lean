import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005585085239,[],[[705622526885600000,0,2,3],[44905077557400000,0,4,5],[43197838821600000,4,1,2],[7600141305390000,7,2,3],[5427173062750000,7,5,6],[38000706526950000000,25,6,20,157],[7978693200000000,1,0],[7978693200000000,1,1],[7978693200000000,1,2],[7978693200000000,1,3],[7978693200000000,1,4],[7978693200000000,1,5],[7978693200000000,1,6]]⟩
def wire : List Int := (([7,4,-7898556234298,21,0,0,0,797047242438,0,0,1,1,1,1016598911927,0,1,0,-219551669489,2,1,1,332822958240,0,1,0,464224284198,3,2,1,552374627729,0,2,2,-439103338978,1,928448568396,5,2,1,467415761477,0,1,1,1098366300900,7,3,1,3191477279] ++ [0,2,5,1392672852594,3,1647549451350,9,2,1,1775815173146,0,1,1,5537792746418,11,3,1,1311590888948,0,2,9,1392672852594,3,4778576485199,13,3,1,1226632022696,0,2,9,1647549451350,5,-2277648783657,15,4,1,897300124973,0,3,13,1317327590892,11,1657163055900,7,-3576434590776,18,2]) ++ ([1,332025088920,0,1,2,1595738640,19,3,1,551576758409,0,2,18,-658655008467,3,2393607960,23,4,1,2393607959,0,2,19,2196732601800,7,3191477280,27,4,1,1310793019628,0,2,19,4019360223980,11,3191477280,31,5,1,896502255653,0,3,27,2071453819875,23,-4470543238470,15,3989346600] ++ ([47,5,1,218892562904,0,1,15,3841088585919,63,6,1,218094693584,0,2,47,4787215920,31,4070445372414,79,5,1,679205431389,0,1,15,1090473467920,95,6,1,678407562069,0,2,79,4787215920,31,1308568161504,111,6,1,797869320,0,2,79,4519496147988,47,1308568161504,127,7] ++ [1,0,0,3,111,5585085240,95,4748852934483,63,1526662855088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,79,95,111,127],21,127,-7898556234298,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,797047242438,0,2802426862882,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,79,95,111,127]⟩] [⟨1,1016598911927,0,3620795619806,[(0, -219551669489)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,332822958240,0,2338202578684,[(0, 464224284198)],[2,3,7,11,15,18,19,23,27,31,47,63,79,95,111,127]⟩] [⟨3,552374627729,0,2777305917662,[(2, -439103338978),(1, 928448568396)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,467415761477,0,2522429318906,[(1, 1098366300900)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3191477279,0,1129756466312,[(5, 1392672852594),(3, 1647549451350)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1775815173146,0,8120118874905,[(1, 5537792746418)],[9,11,13,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1311590888948,0,6812404888563,[(9, 1392672852594),(3, 4778576485199)],[11,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1226632022696,0,6472569423555,[(9, 1647549451350),(5, -2277648783657)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,897300124973,0,5155241832663,[(13, 1317327590892),(11, 1657163055900),(7, -3576434590776)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,332025088920,0,2664642582365,[(2, 1595738640)],[18,19,23,27,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,551576758409,0,3323297590832,[(18, -658655008467),(3, 2393607960)],[19,23,27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2393607959,0,1126564989032,[(19, 2196732601800),(7, 3191477280)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1310793019628,0,7668562047377,[(19, 4019360223980),(11, 3191477280)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,896502255653,0,5597108227502,[(27, 2071453819875),(23, -4470543238470),(15, 3989346600)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,218892562904,0,1314153246744,[(15, 3841088585919)],[47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,218094693584,0,1526662855088,[(47, 4787215920),(31, 4070445372414)],[63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,679205431389,0,4525081233228,[(15, 1090473467920)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,678407562069,0,4748852934483,[(79, 4787215920),(31, 1308568161504)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,797869320,0,5585085240,[(79, 4519496147988),(47, 1308568161504)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 5585085240),(95, 4748852934483),(63, 1526662855088)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(20, 72, 52171913093158),(19, 16, 11193083014018),(18, 28, -106033719277440),(17, 8, -28718176202955),(16, 28, -28791254115248),(15, 8, -6713255258963),(14, 20, -103525204031925),(13, 6, -17775627483542),(12, 6, -33944990863298),(11, 3, -23149698628476),(10, 1, -7432736211460),(9, 8, -37441963946315),(8, 2, -10230156092563),(7, 3, -6693583958846),(6, 1, -2580315157369),(5, 3, -17395064472062),(4, 1, -7019741602887),(3, 2, -15063094624469),(2, 1, -7434331950100),(1, 1, -8118107903787),(0, 1, -7898556234298)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[]⟩]
def batchB001 : List Choice := [⟨2,61,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,11,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,15,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00558

namespace NOTTKernel.R00558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00558
