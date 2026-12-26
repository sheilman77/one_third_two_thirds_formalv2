import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000793061293,[],[[340669802490300000,0,1,2],[617539512050600000,0,2,3],[4180390314740000000,1,5],[1321768820000000,1,0],[1321768820000000,1,1],[1321768820000000,1,2],[1321768820000000,1,3],[1321768820000000,1,4]]⟩
def wire : List Int := (([6,6,-6277193220301,17,0,0,0,418699915884,0,0,1,1,0,418567739002,0,1,0,132176882,2,1,1,418567739002,0,1,0,132176882,3,2,1,418435562120,0,2,2,264353764,1,264353764,5,2,1,418435562120,0,1,1,3406962378667,7,3,1,418303385238] ++ [0,2,5,396530646,3,396530646,9,2,1,418435562120,0,1,1,6175659474270,11,3,1,418303385238,0,2,9,396530646,3,6175791651152,13,3,1,418303385238,0,2,9,3407094555549,5,396530646,15,4,1,418171208356,0,3,13,528707528,11,528707528,7,528707528,23,4]) ++ ([1,418171208356,0,1,7,528707528,31,5,1,418039031474,0,2,23,660884410,15,660884410,41,3,1,396530646,0,1,9,1254117094422,43,4,1,264353764,0,2,41,528707528,11,1672156125896,45,4,1,264353764,0,2,41,3407226732431,13,1672156125896,47,5,1,132176882] ++ [0,3,45,660884410,43,660884410,15,2090195157370,63,6,1,0,0,2,47,793061292,31,2508234188844]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,41,43,45,47,63],17,63,-6277193220301,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,418699915884,0,2092309987482,[],[0,1,2,3,5,7,9,11,13,15,23,31,41,43,45,47,63]⟩] (HAppend.hAppend [⟨1,418567739002,0,2092177810600,[(0, 132176882)],[1,3,5,7,9,11,13,15,23,31,41,43,45,47,63]⟩] [⟨2,418567739002,0,2092177810600,[(0, 132176882)],[2,3,7,11,15,23,31,43,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,418435562120,0,2091913456836,[(2, 264353764),(1, 264353764)],[3,7,11,15,23,31,43,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,418435562120,0,1674006602244,[(1, 3406962378667)],[5,7,13,15,23,31,45,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,418303385238,0,2091516926190,[(5, 396530646),(3, 396530646)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,418435562120,0,1256099747652,[(1, 6175659474270)],[9,11,13,15,31,41,43,45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,418303385238,0,1673610071598,[(9, 396530646),(3, 6175791651152)],[11,15,31,43,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,418303385238,0,1673610071598,[(9, 3407094555549),(5, 396530646)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,418171208356,0,2090988218662,[(13, 528707528),(11, 528707528),(7, 528707528)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,418171208356,0,2508895073254,[(7, 528707528)],[23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,418039031474,0,2508234188844,[(23, 660884410),(15, 660884410)],[31,63]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨12,396530646,0,1982653230,[(9, 1254117094422)],[41,43,45,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,264353764,0,1453945702,[(41, 528707528),(11, 1672156125896)],[43,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,264353764,0,1453945702,[(41, 3407226732431),(13, 1672156125896)],[45,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,132176882,0,793061292,[(45, 660884410),(43, 660884410),(15, 2090195157370)],[47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(47, 793061292),(31, 2508234188844)],[63]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,41,43,45,47]⟩
def initial : Sparse.Cells := [(16, 26, 12551361592004),(15, 15, 15647833251485),(14, 3, 8340245361790),(13, 4, 5866697494980),(12, 1, 1152715525273),(11, 11, -30698943656145),(10, 3, -15420916329540),(9, 8, -15285297055115),(8, 2, 435990852294),(7, 3, -303015115509),(6, 1, -101401569149),(5, 3, -15422502452124),(4, 1, -2870098664752),(3, 2, -12553593379310),(2, 1, -6277061043419),(1, 1, -6277061043419),(0, 1, -6277193220301)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,60,[31,32,33,34,42,47,48,55,56]⟩,⟨3,28,[7,8,9,17,23,24]⟩]
def batchB002 : List Choice := [⟨5,14,[11]⟩,⟨7,21,[1,2,3,11,16,17]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[1,2]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06285

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06285

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06285

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06285

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06285

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06285

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06285

namespace NOTTKernel.R06285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06285
