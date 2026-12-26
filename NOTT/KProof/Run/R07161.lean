import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023996783700,[],[[37939291048690000,7,5,6],[1632420074845000000000,5,6,8],[1206070895131000,12,4,6],[168378996257750000000,26,8,20,177],[26663093000000000,1,0],[26663093000000000,1,1],[26663093000000000,1,2],[26663093000000000,1,3],[26663093000000000,1,4],[26663093000000000,1,5],[26663093000000000,1,6],[26663093000000000,1,7],[26663093000000000,1,8]]⟩
def wire : List Int := (([9,1,-27045950067195,24,0,0,0,3391576708854,0,0,1,1,1,3388910399554,0,1,0,2666309300,2,1,1,3388910399554,0,1,0,2666309300,3,2,1,3386244090254,0,2,2,5332618600,1,5332618600,5,2,1,3386244090254,0,1,1,5332618600,7,3,1,3383577780954] ++ [0,2,5,7998927900,3,7998927900,11,3,1,3383577780954,0,1,3,7998927900,15,4,1,5956312625515,0,2,11,-10290939378244,7,-10290939378244,21,3,1,2177506885823,0,1,5,3626211613293,23,4,1,2174840576523,0,2,21,10665237200,7,4834948817724,31,5,1,4747575421084,0,2]) ++ ([23,-12863674222805,15,6043686022155,47,5,1,1216736132331,0,1,15,23697882465920,63,6,1,7998927900,0,2,47,7252423226586,31,28437458959104,79,5,1,7688806166525,0,1,15,-8662467705050,95,6,1,6480068962094,0,2,79,7252423226586,31,-10394961246060,111,6,1,2949229673341,0,2,79,28437458959104] ++ ([47,-10394961246060,127,7,1,1740492468910,0,3,111,8461160431017,95,33177035452288,63,-12127454787070,191,7,1,5332618600,0,1,63,18664165100,255,8,1,1737826159610,0,2,191,-13859948328080,127,21330474400,335,6,1,5950980006915,0,1,79,10426956957660,351,7,1,4742242802484,0,2,335,8461160431017] ++ [95,12164783117270,367,7,1,1211403513731,0,2,335,33177035452288,111,12164783117270,383,8,1,2666309300,0,3,367,9669897635448,351,37916611945472,127,13902609276880,511,9,1,0,0,2,383,23996783700,255,15640435436490])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511],24,511,-27045950067195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3391576708854,0,21017811788202,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] [⟨1,3388910399554,0,21015145478902,[(0, 2666309300)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩]) (HAppend.hAppend [⟨2,3388910399554,0,22221216374033,[(0, 2666309300)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend [⟨3,3386244090254,0,22215883755433,[(2, 5332618600),(1, 5332618600)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3386244090254,0,21009812860302,[(1, 5332618600)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3383577780954,0,22207884827533,[(5, 7998927900),(3, 7998927900)],[7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3383577780954,0,22458517587772,[(3, 7998927900)],[11,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5956312625515,0,32749456966016,[(11, -10290939378244),(7, -10290939378244)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2177506885823,0,17383601247009,[(5, 3626211613293)],[21,23,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2174840576523,0,17372936009809,[(21, 10665237200),(7, 4834948817724)],[23,31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4747575421084,0,30236610232614,[(23, -12863674222805),(15, 6043686022155)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1216736132331,0,9051574500096,[(15, 23697882465920)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7998927900,0,1799151273510,[(47, 7252423226586),(31, 28437458959104)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,7688806166525,0,50296136495522,[(15, -8662467705050)],[79,95,111,127,255,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,6480068962094,0,47103641512868,[(79, 7252423226586),(31, -10394961246060)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2949229673341,0,21858677536418,[(79, 28437458959104),(47, -10394961246060)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1740492468910,0,13926606060580,[(111, 8461160431017),(95, 33177035452288),(63, -12127454787070)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,5332618600,0,1780487108410,[(63, 18664165100)],[191,255,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1737826159610,0,15640435436490,[(191, -13859948328080),(127, 21330474400)],[255,511]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨19,5950980006915,0,42870929871436,[(79, 10426956957660)],[335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4742242802484,0,37940608729172,[(335, 8461160431017),(95, 12164783117270)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,1211403513731,0,9693894419148,[(335, 33177035452288),(111, 12164783117270)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,2666309300,0,23996783700,[(367, 9669897635448),(351, 37916611945472),(127, 13902609276880)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(383, 23996783700),(255, 15640435436490)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,335,351,367,383]⟩
def initial : Sparse.Cells := [(23, 124, 319225145996105),(22, 72, 258197131888221),(21, 15, -98068356777825),(20, 19, -550205386641790),(19, 5, -177782011685145),(18, 52, -754002397015996),(17, 14, -73481309740784),(16, 38, -487292368709292),(15, 10, -207819353526820),(14, 14, -585036140753510),(13, 5, -229916796473445),(12, 14, -73742608052184),(11, 5, -68115045618595),(10, 9, -297826809198455),(9, 4, -89986084469815),(8, 1, -23411739526002),(7, 5, -186604457948195),(6, 2, -54059904422790),(5, 3, -81089856634185),(4, 1, -27037951139295),(3, 2, -54075902278590),(2, 1, -27043283757895),(1, 1, -27043283757895),(0, 1, -27045950067195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,17,[]⟩,⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨11,11,[]⟩]
def batchB006 : List Choice := [⟨15,10,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R07161

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07161

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07161

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07161

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07161

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07161

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R07161

namespace NOTTKernel.R07161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07161
