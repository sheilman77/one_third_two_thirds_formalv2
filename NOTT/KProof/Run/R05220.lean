import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,183],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024728641596,[],[[50000000000000000,7,6,7],[46961791879110000000,1,8],[306568438933000000000,5,7,8],[27476268440000000,1,0],[27476268440000000,1,1],[27476268440000000,1,2],[27476268440000000,1,3],[27476268440000000,1,4],[27476268440000000,1,5],[27476268440000000,1,6],[27476268440000000,1,7]]⟩
def wire : List Int := (([9,2,-47115475143230,29,0,0,0,4718160202663,0,0,1,1,0,4715412575819,0,1,0,2747626844,2,1,1,4715412575819,0,1,0,2747626844,3,2,1,4712664948975,0,2,2,5495253688,1,5495253688,5,2,1,4712664948975,0,1,1,5495253688,7,3,1,4709917322131] ++ ([0,2,5,8242880532,3,8242880532,9,2,1,4712664948975,0,1,1,5495253688,11,3,1,4709917322131,0,2,9,8242880532,3,8242880532,13,3,1,4709917322131,0,2,9,8242880532,5,8242880532,15,4,1,4707169695287,0,3,13,10990507376,11,10990507376,7,10990507376,23,4] ++ [1,6256488134220,0,1,7,-6186283248356,31,5,1,6253740507376,0,2,23,13738134220,15,-7732854060445,35,3,1,4709917322131,0,1,3,8242880532,39,4,1,4707169695287,0,2,35,10990507376,7,10990507376,43,4,1,4707169695287,0,2,35,10990507376,11,10990507376,47,5,1,4704422068443])) ++ ([0,3,43,13738134220,39,13738134220,15,13738134220,55,5,1,6253740507376,0,2,39,-7732854060445,23,13738134220,63,6,1,6250992880532,0,3,55,16485761064,47,-9279424872534,31,16485761064,95,6,1,8242880532,0,1,31,37472985761064,127,7,1,5495253688,0,2,95,19233387908,63,43718483387908] ++ ([151,5,1,10640603629510,0,1,23,-21920577476450,159,6,1,10637856002666,0,2,151,16485761064,31,-26304692971740,183,6,1,10637856002666,0,2,151,16485761064,55,-26304692971740,191,7,1,10635108375822,0,3,183,19233387908,159,19233387908,63,-30688808467030,223,7,1,4392358375822,0,2,159,43718483387908] ++ [95,-30688808467030,255,8,1,4389610748978,0,3,223,21981014752,191,49963981014752,127,-35072923962320,439,7,1,6248245253688,0,1,183,30727275242846,447,8,1,6245497626844,0,2,439,21981014752,191,35116885991824,511,9,1,0,0,2,447,56209478641596,255,39506496740802])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511],29,511,-47115475143230,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4718160202663,0,34220414135449,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend [⟨1,4715412575819,0,34217666508605,[(0, 2747626844)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] [⟨2,4715412575819,0,34217666508605,[(0, 2747626844)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend [⟨3,4712664948975,0,34212171254917,[(2, 5495253688),(1, 5495253688)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4712664948975,0,34212171254917,[(1, 5495253688)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4709917322131,0,34203928374385,[(5, 8242880532),(3, 8242880532)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4712664948975,0,34212171254917,[(1, 5495253688)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4709917322131,0,34203928374385,[(9, 8242880532),(3, 8242880532)],[11,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4709917322131,0,34203928374385,[(9, 8242880532),(5, 8242880532)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4707169695287,0,34192937867009,[(13, 10990507376),(11, 10990507376),(7, 10990507376)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6256488134220,0,41939530061674,[(7, -6186283248356)],[23,31,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6253740507376,0,41925791927454,[(23, 13738134220),(15, -7732854060445)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,4709917322131,0,38897359935452,[(3, 8242880532)],[35,39,43,47,55,63,127,183,191,255,439,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4707169695287,0,38886369428076,[(35, 10990507376),(7, 10990507376)],[39,47,55,63,127,183,191,255,439,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,4707169695287,0,38886369428076,[(35, 10990507376),(11, 10990507376)],[43,47,63,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4704422068443,0,38872631293856,[(43, 13738134220),(39, 13738134220),(15, 13738134220)],[47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6253740507376,0,48168541927454,[(39, -7732854060445),(23, 13738134220)],[55,63,127,183,191,255,439,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6250992880532,0,48152056166390,[(55, 16485761064),(47, -9279424872534),(31, 16485761064)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,8242880532,0,4452806166390,[(31, 37472985761064)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,5495253688,0,4433572778482,[(95, 19233387908),(63, 43718483387908)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,10640603629510,0,83263446904526,[(23, -21920577476450)],[151,159,183,191,223,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,10637856002666,0,83246961143462,[(151, 16485761064),(31, -26304692971740)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,10637856002666,0,86958734899194,[(151, 16485761064),(55, -26304692971740)],[183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,10635108375822,0,89470477755554,[(183, 19233387908),(159, 19233387908),(63, -30688808467030)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,4392358375822,0,39528477755554,[(159, 43718483387908),(95, -30688808467030)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4389610748978,0,39506496740802,[(223, 21981014752),(191, 49963981014752),(127, -35072923962320)],[255,511]⟩] (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨26,6248245253688,0,56231459656348,[(183, 30727275242846)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6245497626844,0,56209478641596,[(439, 21981014752),(191, 35116885991824)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 56209478641596),(255, 39506496740802)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,439,447]⟩
def initial : Sparse.Cells := [(28, 208, 528146588655796),(27, 73, -3519019887618367),(26, 11, -531924477305419),(25, 135, -5389502524570615),(24, 25, -1024997852003350),(23, 62, -5164584132968308),(22, 11, -869924504976725),(21, 14, -1113301142697650),(20, 3, -225617550320916),(19, 48, -614736537691021),(18, 11, -186178583599082),(17, 37, -2046353406711523),(16, 8, -433918868165081),(15, 18, -847336693330260),(14, 5, -235439994373950),(13, 5, -235439994373950),(12, 2, -94197978764332),(11, 11, -598381426970786),(10, 3, -159855817891566),(9, 8, -376703990998320),(8, 2, -94197978764332),(7, 3, -141296968146498),(6, 1, -47107232262698),(5, 3, -141296968146498),(4, 1, -47107232262698),(3, 2, -94214464525396),(2, 1, -47112727516386),(1, 1, -47112727516386),(0, 1, -47115475143230)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,33,[]⟩]
def batchB004 : List Choice := [⟨9,41,[]⟩,⟨11,25,[]⟩,⟨13,24,[]⟩]
def batchB007 : List Choice := [⟨15,17,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,6,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R05220

namespace NOTTKernel.R05220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,183],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05220
