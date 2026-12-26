import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,191],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013349087874,[],[[396690875566200000,3,6,7,6],[301654562216900000000,26,8,20,177],[14832319860000000,1,0],[14832319860000000,1,1],[14832319860000000,1,2],[14832319860000000,1,3],[14832319860000000,1,4],[14832319860000000,1,5],[14832319860000000,1,6],[14832319860000000,1,7],[14832319860000000,1,8]]⟩
def wire : List Int := (([9,4,-51725970814783,20,0,0,0,6046440332211,0,0,1,1,1,6044957100225,0,1,0,1483231986,2,1,1,6044957100225,0,1,0,1483231986,3,2,1,6043473868239,0,2,2,2966463972,1,2966463972,5,2,1,6043473868239,0,1,1,2966463972,7,3,1,6041990636253] ++ [0,2,5,4449695958,3,4449695958,9,2,1,6043473868239,0,1,1,2966463972,11,3,1,6041990636253,0,2,9,4449695958,3,4449695958,13,3,1,6041990636253,0,2,9,4449695958,5,4449695958,15,4,1,6040507404267,0,3,13,5932927944,11,5932927944,7,5932927944,23,4]) ++ ([1,6409429918544,0,1,7,-1469757129164,31,5,1,6407946686558,0,2,23,7416159930,15,-1837196411455,63,6,1,6406463454572,0,1,31,8899391916,87,5,1,2072115416620,0,1,23,21686572509620,95,6,1,2070632184634,0,2,87,8899391916,31,26023887011544,127,7,1,2069148952648,0,2] ++ [95,10382623902,63,30361201513468,191,7,1,10371888978248,0,1,63,-27757978665732,255,8,1,6034574476324,0,2,191,34698516015392,127,-31723404189408,447,8,1,4337314501924,0,1,191,48276595810592,511,9,1,0,0,2,447,39035830517316,255,54311170286916]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,447,511],20,511,-51725970814783,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6046440332211,0,42832762885698,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,447,511]⟩] [⟨1,6044957100225,0,42831279653712,[(0, 1483231986)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,6044957100225,0,42831279653712,[(0, 1483231986)],[2,3,7,11,15,23,31,63,87,95,127,191,255,447,511]⟩] [⟨3,6043473868239,0,42828313189740,[(2, 2966463972),(1, 2966463972)],[3,7,11,15,23,31,63,87,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6043473868239,0,42828313189740,[(1, 2966463972)],[5,7,13,15,23,31,63,87,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6041990636253,0,42823863493782,[(5, 4449695958),(3, 4449695958)],[7,15,23,31,63,87,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6043473868239,0,46795221945401,[(1, 2966463972)],[9,11,13,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6041990636253,0,46790772249443,[(9, 4449695958),(3, 4449695958)],[11,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6041990636253,0,46790772249443,[(9, 4449695958),(5, 4449695958)],[13,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,6040507404267,0,46784839321499,[(13, 5932927944),(11, 5932927944),(7, 5932927944)],[15,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6409429918544,0,44293620622946,[(7, -1469757129164)],[23,31,63,87,95,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6407946686558,0,48622035732954,[(23, 7416159930),(15, -1837196411455)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6406463454572,0,52948967610976,[(31, 8899391916)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,2072115416620,0,22607048113326,[(23, 21686572509620)],[87,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2070632184634,0,22598148721410,[(87, 8899391916),(31, 26023887011544)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2069148952648,0,22587766097508,[(95, 10382623902),(63, 30361201513468)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,10371888978248,0,87312426327908,[(63, -27757978665732)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6034574476324,0,54311170286916,[(191, 34698516015392),(127, -31723404189408)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,4337314501924,0,39035830517316,[(191, 48276595810592)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 39035830517316),(255, 54311170286916)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(19, 47, 68063135506167),(18, 11, -362122234522791),(17, 36, -1954410895990494),(16, 11, -893164788439303),(15, 25, -649844678985303),(14, 14, -396136229251828),(13, 3, -94500768127233),(12, 11, -587827023116251),(11, 11, -587924916427327),(10, 3, -159560485656093),(9, 8, -413689107959384),(8, 2, -103434142845734),(7, 3, -155151214268601),(6, 1, -51721521118825),(5, 3, -155151214268601),(4, 1, -51721521118825),(3, 2, -103443042237650),(2, 1, -51724487582797),(1, 1, -51724487582797),(0, 1, -51725970814783)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨63,0,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01346

namespace NOTTKernel.R01346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01346

namespace NOTTKernel.R01346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01346

namespace NOTTKernel.R01346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01346

namespace NOTTKernel.R01346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01346

namespace NOTTKernel.R01346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01346

namespace NOTTKernel.R01346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,191],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01346
