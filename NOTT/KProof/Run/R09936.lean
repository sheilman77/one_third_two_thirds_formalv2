import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003741287900,[],[[366060176703400000,0,1,2],[228650659279900000,0,3,4],[213386346335900000,0,4,5],[139639223988700000,0,5,6],[888761425390000,7,4,5],[2917907061860000000,1,6],[14250355789600000,4,5,6],[5344697000000000,1,0],[5344697000000000,1,1],[5344697000000000,1,2],[5344697000000000,1,3],[5344697000000000,1,4],[5344697000000000,1,5]]⟩
def wire : List Int := (([7,7,-5532523117468,25,0,0,0,294997524384,0,0,1,1,0,294463054684,0,1,0,534469700,2,1,0,294463054684,0,1,0,534469700,3,2,1,326393009227,0,2,2,-63859909086,1,-63859909086,5,2,1,304302843999,0,1,1,3640922188404,7,3,1,336232798542] ++ ([0,2,5,-95789863629,3,-29519367945,13,3,1,303768374299,0,1,5,1603409100,15,4,1,335698328842,0,2,13,-127719818172,7,2137878800,23,4,1,224732021075,0,1,7,2732509702667,31,5,1,224197551375,0,2,23,2672348500,15,557503887335,35,3,1,261856865156,0,1] ++ [3,2327471895572,39,4,1,271696654471,0,2,35,-39359157260,7,2392008039643,47,5,1,271162184771,0,2,39,2672348500,15,2456544183714,55,5,1,160195877004,0,2,39,2844010480134,23,322680720355,63,6,1,159661407304,0,3,55,3206818200,47,669004664802,31,387216864426,69,3,1,144641436695])) ++ ([0,1,5,1875376461799,71,4,1,176571391238,0,2,69,-127719818172,7,2035037869103,77,4,1,144106966995,0,2,69,2137878800,13,2035037869103,79,5,1,176036921538,0,3,77,-159649772715,71,2672348500,15,2194699276407,87,5,1,65070613771,0,2,71,2844010480134,23,2194699276407,95,6] ++ ([1,64536144071,0,3,87,3206818200,79,669004664802,31,2354360683711,103,5,1,112035247167,0,2,71,2456544183714,39,798307036520,111,6,1,111500777467,0,3,103,3206818200,79,2521080327785,47,957968443824,119,6,1,534469700,0,3,103,2955511257601,87,387216864426,55,957968443824,127,7,1,0] ++ [0,4,119,3741287900,111,780505442269,95,451753008497,63,1117629851128])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,69,71,77,79,87,95,103,111,119,127],25,127,-5532523117468,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,294997524384,0,1971643674358,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] [⟨1,294463054684,0,1971109204658,[(0, 534469700)],[1,3,5,7,13,15,23,31,35,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,294463054684,0,1971109204658,[(0, 534469700)],[2,3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,326393009227,0,2034969113744,[(2, -63859909086),(1, -63859909086)],[3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,304302843999,0,1936234193817,[(1, 3640922188404)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,336232798542,0,2064488481689,[(5, -95789863629),(3, -29519367945)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,303768374299,0,1934630784717,[(5, 1603409100)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,335698328842,0,2062350602889,[(13, -127719818172),(7, 2137878800)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,224732021075,0,1284390452079,[(7, 2732509702667)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,224197551375,0,1504846715554,[(23, 2672348500),(15, 557503887335)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,261856865156,0,1542660139729,[(3, 2327471895572)],[35,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,271696654471,0,1582019296989,[(35, -39359157260),(7, 2392008039643)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,271162184771,0,1738473886093,[(39, 2672348500),(15, 2456544183714)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,160195877004,0,961709731724,[(39, 2844010480134),(23, 322680720355)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,159661407304,0,1117629851128,[(55, 3206818200),(47, 669004664802),(31, 387216864426)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,144641436695,0,963245779384,[(5, 1875376461799)],[69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,176571391238,0,1123430021799,[(69, -127719818172),(7, 2035037869103)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨17,144106966995,0,961107900584,[(69, 2137878800),(13, 2035037869103)],[77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,176036921538,0,1120757673299,[(77, -159649772715),(71, 2672348500),(15, 2194699276407)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,65070613771,0,390958152326,[(71, 2844010480134),(23, 2194699276407)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,64536144071,0,451753008497,[(87, 3206818200),(79, 669004664802),(31, 2354360683711)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,112035247167,0,783712260469,[(71, 2456544183714),(39, 798307036520)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,111500777467,0,780505442269,[(103, 3206818200),(79, 2521080327785),(47, 957968443824)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,534469700,0,3741287900,[(103, 2955511257601),(87, 387216864426),(55, 957968443824)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 3741287900),(111, 780505442269),(95, 451753008497),(63, 1117629851128)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,35,39,47,55,63,69,71,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(24, 100, 56237951886318),(23, 24, 33953830876221),(22, 28, -4281738267634),(21, 9, -6135216154309),(20, 24, -3135224540206),(19, 7, 5644188304148),(18, 10, -13922040131374),(17, 2, 132022700074),(16, 4, -7275888381019),(15, 1, -15689997565),(14, 24, -29908048106195),(13, 8, -2529008193601),(12, 9, -18085862618017),(11, 5, -12677039690746),(10, 2, -6536753322564),(9, 7, -18050391874377),(8, 3, -5040063064590),(7, 4, -15248361404627),(6, 1, -1889463050264),(5, 3, -13237592172591),(4, 1, -1891066459364),(3, 2, -11191697113708),(2, 1, -5531988647768),(1, 1, -5531988647768),(0, 1, -5532523117468)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,79,[1,37,50,77]⟩]
def batchB001 : List Choice := [⟨5,16,[]⟩,⟨7,15,[]⟩,⟨13,12,[]⟩,⟨15,9,[]⟩,⟨23,2,[]⟩,⟨31,3,[2]⟩,⟨35,21,[1]⟩,⟨39,5,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨69,2,[]⟩,⟨71,2,[]⟩,⟨77,0,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R09936

namespace NOTTKernel.R09936
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09936
