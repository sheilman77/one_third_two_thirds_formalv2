import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032476246416,[],[[233412388653400000,4,6,7],[38329380567330000,7,7,8],[19164690283665000000,32,8,200,1849,9245,3],[36084718240000000,1,0],[36084718240000000,1,1],[36084718240000000,1,2],[36084718240000000,1,3],[36084718240000000,1,4],[36084718240000000,1,5],[36084718240000000,1,6],[36084718240000000,1,7],[36084718240000000,1,8]]⟩
def wire : List Int := (([9,7,-31860575184227,20,0,0,0,3865414303147,0,0,1,1,0,3861805831323,0,1,0,3608471824,2,1,0,3861805831323,0,1,0,3608471824,3,2,1,3858197359499,0,2,2,7216943648,1,7216943648,5,2,1,3858197359499,0,1,1,7216943648,7,3,1,3854588887675] ++ [0,2,5,10825415472,3,10825415472,15,4,1,4803657169852,0,1,7,-3796273128708,31,5,1,4969972916968,0,1,15,-831578735580,63,6,1,5136288664084,0,1,31,-997894482696,95,6,1,2462316339671,0,1,31,15045939463782,127,7,1,2628632086787,0,2,95,-1164210229812,63,17553596041079]) ++ ([191,7,1,2511265049121,0,1,63,18375165304741,255,8,1,3608471824,0,2,191,20061252618376,127,21000188919704,271,5,1,4800048698028,0,1,15,18042359120,287,6,1,4966364445144,0,2,271,-997894482696,31,21650830944,319,7,1,5132680192260,0,2,287,-1164210229812,63,25259302768,351,7] ++ [1,2458707867847,0,2,287,17553596041079,95,25259302768,383,8,1,2625023614963,0,3,351,-1330525976928,319,20061252618376,127,28867774592,447,8,1,2507656577297,0,2,319,21000188919704,191,28867774592,511,9,1,0,0,3,447,22568909195673,383,23625212534667,255,32476246416]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511],20,511,-31860575184227,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3865414303147,0,30308193366746,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] [⟨1,3861805831323,0,30304584894922,[(0, 3608471824)],[1,3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,3861805831323,0,30304584894922,[(0, 3608471824)],[2,3,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] [⟨3,3858197359499,0,30297367951274,[(2, 7216943648),(1, 7216943648)],[3,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3858197359499,0,30297367951274,[(1, 7216943648)],[5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3854588887675,0,30286542535802,[(5, 10825415472),(3, 10825415472)],[7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4803657169852,0,34082815664510,[(7, -3796273128708)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4969972916968,0,34914394400090,[(15, -831578735580)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5136288664084,0,38468894169533,[(31, -997894482696)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨9,2462316339671,0,19868454936308,[(31, 15045939463782)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,2628632086787,0,21032665166120,[(95, -1164210229812),(63, 17553596041079)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,2511265049121,0,20093728864792,[(63, 18375165304741)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,3608471824,0,32476246416,[(191, 20061252618376),(127, 21000188919704)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4800048698028,0,38850388116122,[(15, 18042359120)],[271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4966364445144,0,39848282598818,[(271, -997894482696),(31, 21650830944)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5132680192260,0,43569098115377,[(287, -1164210229812),(63, 25259302768)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,2458707867847,0,22294686557739,[(287, 17553596041079),(95, 25259302768)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2625023614963,0,23625212534667,[(351, -1330525976928),(319, 20061252618376),(127, 28867774592)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,2507656577297,0,22568909195673,[(319, 21000188919704),(191, 28867774592)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 22568909195673),(383, 23625212534667),(255, 32476246416)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(19, 45, 157619754383913),(18, 12, -206664233133417),(17, 24, -475268320138905),(16, 9, -178045681083171),(15, 9, -338484020547951),(14, 6, -219180524976582),(13, 3, -106851465368613),(12, 9, 1428010258407),(11, 3, -57268516186578),(10, 6, -127488364928367),(9, 3, -64262510261367),(8, 3, -112394012100801),(7, 3, -109400328652713),(6, 3, -106905592445973),(5, 3, -95516773059849),(4, 1, -31849749768755),(3, 2, -63699499537510),(2, 1, -31856966712403),(1, 1, -31856966712403),(0, 1, -31860575184227)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10742

namespace NOTTKernel.R10742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10742

namespace NOTTKernel.R10742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10742

namespace NOTTKernel.R10742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10742

namespace NOTTKernel.R10742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10742

namespace NOTTKernel.R10742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10742

namespace NOTTKernel.R10742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10742
