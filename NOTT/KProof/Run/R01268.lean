import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004910080687,[],[[505198763890500000,0,2,3],[8002176325200000,0,4,5],[97359811956900000,4,1,2],[19471962391370000,7,2,3],[973598119569000000000,5,3,5],[48679905978450000000,25,6,20,157],[7014400980000000,1,0],[7014400980000000,1,1],[7014400980000000,1,2],[7014400980000000,1,3],[7014400980000000,1,4],[7014400980000000,1,5],[7014400980000000,1,6]]⟩
def wire : List Int := ([7,4,-8354274082830,15,0,0,0,1049386143358,0,0,1,1,1,2577136391172,0,1,0,-1527750247814,2,1,1,4208640587,0,1,0,1045177502771,3,2,1,1531958888401,0,2,2,-3055500495628,1,2090355005542,5,2,1,1047983263164,0,1,1,3058306256016,7,3,1,2805760393] ++ ([0,2,5,3135532508313,3,4587459384024,9,2,1,2576434951073,0,1,1,5053390519103,11,3,1,1531257448302,0,2,9,3135532508313,3,5054091959202,13,3,1,1047281823065,0,2,9,4587459384024,5,2104320297,15,4,1,2104320294,0,3,13,4180710011084,11,6116612512032,7,2805760396,23,4] ++ [1,2104320295,0,1,7,2805760392,31,5,1,1402880196,0,2,23,3507200495,15,3507200490,47,5,1,975000999765,0,1,15,-4784461634103,63,6,1,974299559667,0,2,47,4208640588,31,-5837380076826,127,7,1,0,0,1,63,6820096917669]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,127],15,127,-8354274082830,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1049386143358,0,3566166192896,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,127]⟩] (HAppend.hAppend [⟨1,2577136391172,0,7182868566058,[(0, -1527750247814)],[1,3,5,7,9,11,13,15,23,31,47,63,127]⟩] [⟨2,4208640587,0,2520988690125,[(0, 1045177502771)],[2,3,7,11,15,23,31,47,63,127]⟩])) (HAppend.hAppend [⟨3,1531958888401,0,5576489185753,[(2, -3055500495628),(1, 2090355005542)],[3,7,11,15,23,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1047983263164,0,4124562310042,[(1, 3058306256016)],[5,7,13,15,23,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2805760393,0,989029801729,[(5, 3135532508313),(3, 4587459384024)],[7,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2576434951073,0,9754393436441,[(1, 5053390519103)],[9,11,13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1531257448302,0,7102836553365,[(9, 3135532508313),(3, 5054091959202)],[11,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1047281823065,0,5166934052417,[(9, 4587459384024),(5, 2104320297)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2104320294,0,986224041333,[(13, 4180710011084),(11, 6116612512032),(7, 2805760396)],[15,31,47,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2104320295,0,986224041338,[(7, 2805760392)],[23,31,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1402880196,0,982716840843,[(23, 3507200495),(15, 3507200490)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,975000999765,0,6824305558257,[(15, -4784461634103)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,974299559667,0,6820096917669,[(47, 4208640588),(31, -5837380076826)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(63, 6820096917669)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,47,63]⟩
def initial : Sparse.Cells := [(14, 19, 8998439275900),(13, 19, -120583402159811),(12, 8, -41029523399889),(11, 11, -15376367039540),(10, 3, -12661115917880),(9, 8, -2753830327065),(8, 2, -7062788181848),(7, 3, -9741183785613),(6, 1, -4828633811541),(5, 3, -12669533199056),(4, 1, -6823718074628),(3, 2, -18156266400789),(2, 1, -7309096580059),(1, 1, -9882024330644),(0, 1, -8354274082830)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,35,[]⟩]
def batchB001 : List Choice := [⟨2,73,[]⟩]
def batchB002 : List Choice := [⟨3,36,[]⟩,⟨5,50,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R01268

namespace NOTTKernel.R01268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01268
