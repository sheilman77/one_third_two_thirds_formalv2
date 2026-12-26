import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,11,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216538132349463439181670,[],[[34562278638438873990296600000,4,2,3],[9459629151276291562783500000,4,4,5],[3597114504535521334346550000,7,5,6],[341464741963200000,24,6,1214711769170000,8602688867880647],[2609090256376341688100000000,1,0],[2609090256376341688100000000,1,1],[2609090256376341688100000000,1,2],[2609090256376341688100000000,1,3],[2609090256376341688100000000,1,4],[2609090256376341688100000000,1,5],[2609090256376341688100000000,1,6]]⟩
def wire : List Int := (([7,0,-21867452350620,23,0,0,1,3429682782137,0,0,1,1,1,3634673220652,0,1,0,-204990438515,3,2,1,3896357026244,0,1,1,-523367611184,5,2,1,580079993880,0,1,1,6109186453544,7,3,1,841763799472,0,2,5,-785051416776,3,9163779680316,11,3,1,7325099877951] ++ [0,1,3,-10286228555121,15,4,1,4270506651179,0,2,11,12218372907088,7,-13714971406828,19,3,1,3058760707983,0,1,3,2512788954783,23,4,1,4167481211,0,2,19,12218372907088,7,3350385273044,27,4,1,6487503559690,0,2,19,-13714971406828,11,3350385273044,31,5,1,3432910332918,0,3]) ++ ([27,15272966133860,23,-17143714258535,15,4187981591305,43,4,1,4347694305880,0,1,11,11909622288284,47,5,1,1293101079108,0,2,43,15272966133860,15,14887027860355,59,5,1,3510097987619,0,2,43,4187981591305,27,14887027860355,63,6,1,455504760847,0,3,59,18327559360632,47,5025577909566,31,17864433432426,75,4] ++ ([1,6869595117104,0,1,11,1822019043388,79,5,1,3815001890332,0,2,75,15272966133860,15,2277523804235,91,5,1,6031998798843,0,2,75,4187981591305,27,2277523804235,95,6,1,2977405572071,0,3,91,18327559360632,79,5025577909566,31,2733028565082,107,5,1,3892189545033,0,2,75,14887027860355,43,2277523804235] ++ [111,6,1,837596318261,0,3,107,18327559360632,79,17864433432426,47,2733028565082,123,6,1,3054593226772,0,3,107,5025577909566,91,17864433432426,59,2733028565082,127,7,1,0,0,4,123,21382152587404,111,5863174227827,95,20841839004497,63,3188533325929])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,75,79,91,95,107,111,123,127],23,127,-21867452350620,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3429682782137,0,12378782371117,[],[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] [⟨1,3634673220652,0,12583772809632,[(0, -204990438515)],[1,3,5,7,11,15,19,23,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,3896357026244,0,16423417453180,[(1, -523367611184)],[3,7,11,15,19,23,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,580079993880,0,6474586356088,[(1, 6109186453544)],[5,7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,841763799472,0,7259637772864,[(5, -785051416776),(3, 9163779680316)],[7,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨5,7325099877951,0,35319512002938,[(3, -10286228555121)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4270506651179,0,23101139095850,[(11, 12218372907088),(7, -13714971406828)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3058760707983,0,16127625406908,[(3, 2512788954783)],[19,23,27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,4167481211,0,3909252499820,[(19, 12218372907088),(7, 3350385273044)],[23,31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,6487503559690,0,36325932892215,[(19, -13714971406828),(11, 3350385273044)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨10,3432910332918,0,21052966758355,[(27, 15272966133860),(23, -17143714258535),(15, 4187981591305)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,4347694305880,0,23487077369355,[(11, 11909622288284)],[43,47,59,63,107,111,123,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1293101079108,0,8214111235495,[(43, 15272966133860),(15, 14887027860355)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨13,3510097987619,0,21516092686561,[(43, 4187981591305),(27, 14887027860355)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,455504760847,0,3188533325929,[(59, 18327559360632),(47, 5025577909566),(31, 17864433432426)],[63,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,6869595117104,0,39000573794113,[(11, 1822019043388)],[75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3815001890332,0,23727607660253,[(75, 15272966133860),(15, 2277523804235)],[79,95,111,127]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6031998798843,0,39169398365129,[(75, 4187981591305),(27, 2277523804235)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,2977405572071,0,20841839004497,[(91, 18327559360632),(79, 5025577909566),(31, 2733028565082)],[95,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,3892189545033,0,24190733588459,[(75, 14887027860355),(43, 2277523804235)],[107,111,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,837596318261,0,5863174227827,[(107, 18327559360632),(79, 17864433432426),(47, 2733028565082)],[111,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨21,3054593226772,0,21382152587404,[(107, 5025577909566),(91, 17864433432426),(59, 2733028565082)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,0,0,0,[(123, 21382152587404),(111, 5863174227827),(95, 20841839004497),(63, 3188533325929)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,75,79,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(22, 48, 138653995665492),(21, 8, -99011006239900),(20, 10, -42363662189796),(19, 2, -34867884914618),(18, 15, -257194924773924),(17, 3, -85646637247037),(16, 4, -87228429699865),(15, 1, -31060019912052),(14, 15, -52920959064780),(13, 3, -50340025889901),(12, 4, -39312314286609),(11, 1, -20972416667156),(10, 8, -181269076067838),(9, 2, -63329646534760),(8, 3, -31344216464730),(7, 1, -20083021445536),(6, 3, -78273947334378),(5, 1, -32882038955440),(4, 2, -30180338472370),(3, 1, -15963256335591),(2, 1, -22595810400319),(1, 1, -22072442789135),(0, 1, -21867452350620)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,44,[]⟩,⟨1,31,[]⟩,⟨3,10,[]⟩]
def batchB003 : List Choice := [⟨5,22,[21]⟩,⟨7,9,[8]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10890

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10890

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10890

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10890

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10890

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10890

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10890

namespace NOTTKernel.R10890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,11,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10890
