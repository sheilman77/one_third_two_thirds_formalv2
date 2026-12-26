import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011909842010,[],[[184330641503300000,4,4,5],[40783467924830000,7,5,6],[1794851388705000000000,5,6,8],[11417477018890000000,32,8,200,1849,9245,3],[13233157790000000,1,0],[13233157790000000,1,1],[13233157790000000,1,2],[13233157790000000,1,3],[13233157790000000,1,4],[13233157790000000,1,5],[13233157790000000,1,6],[13233157790000000,1,7],[13233157790000000,1,8]]⟩
def wire : List Int := (([9,7,-19111098514408,22,0,0,0,2295405245787,0,0,1,1,0,2294081930008,0,1,0,1323315779,2,1,0,2294081930008,0,1,0,1323315779,3,2,1,2292758614229,0,2,2,2646631558,1,2646631558,5,2,1,2292758614229,0,1,1,2646631558,7,3,1,2425628005465] ++ [0,2,5,-398608173708,3,-398608173708,15,4,1,5367021880678,0,1,7,-11765575500852,23,4,1,446805567639,0,1,7,7915289751304,31,5,1,3388199442852,0,2,23,-14706969376065,15,9894112189130,47,5,1,1982792385163,0,1,15,16921147477575,63,6,1,3969947337,0,2,47,11872934626956]) ++ ([31,20305376973090,79,5,1,5854342579972,0,1,15,-2436603496470,95,6,1,3875520142146,0,2,79,11872934626956,31,-2923924195764,111,6,1,2470113084457,0,2,79,20305376973090,47,-2923924195764,127,7,1,491290646631,0,3,111,13851757064782,95,23689606468605,63,-3411244895058,175,6,1,1981469069384,0,1] ++ ([47,7939894674,191,7,1,2646631558,0,2,175,13851757064782,63,9263210453,239,7,1,2468789768678,0,2,175,-3411244895058,111,9263210453,255,8,1,489967330852,0,3,239,15830579502608,191,-3898565594352,127,10586526232,351,7,1,3385552811294,0,1,95,3429771315964,383,8,1,1323315779,0,2] ++ [351,27073835964120,127,3919738646816,511,9,1,0,0,2,383,11909842011,255,4409705977668])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511],22,511,-19111098514408,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2295405245787,0,13639462715727,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] [⟨1,2294081930008,0,13638139399948,[(0, 1323315779)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,2294081930008,0,13638139399948,[(0, 1323315779)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend [⟨3,2292758614229,0,13635492768390,[(2, 2646631558),(1, 2646631558)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2292758614229,0,13635492768390,[(1, 2646631558)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2425628005465,0,14034100942098,[(5, -398608173708),(3, -398608173708)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5367021880678,0,29314485698300,[(7, -11765575500852)],[15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,446805567639,0,6118811190794,[(7, 7915289751304)],[23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3388199442852,0,20825780566859,[(23, -14706969376065),(15, 9894112189130)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1982792385163,0,12393338220725,[(15, 16921147477575)],[47,63,111,127,175,191,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3969947337,0,520403593769,[(47, 11872934626956),(31, 20305376973090)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5854342579972,0,38088782526699,[(15, -2436603496470)],[79,95,111,127,239,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3875520142146,0,27621254957432,[(79, 11872934626956),(31, -2923924195764)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2470113084457,0,17783405553609,[(79, 20305376973090),(47, -2923924195764)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,491290646631,0,3931648488827,[(111, 13851757064782),(95, 23689606468605),(63, -3411244895058)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,1981469069384,0,14362897448098,[(47, 7939894674)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2646631558,0,511140383316,[(175, 13851757064782),(63, 9263210453)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,2468789768678,0,20240285480276,[(175, -3411244895058),(111, 9263210453)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,489967330852,0,4409705977668,[(239, 15830579502608),(191, -3898565594352),(127, 10586526232)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3385552811294,0,27085745806131,[(95, 3429771315964)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1323315779,0,11909842011,[(351, 27073835964120),(127, 3919738646816)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 11909842011),(255, 4409705977668)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383]⟩
def initial : Sparse.Cells := [(21, 78, 99844724106930),(20, 33, 61424153069295),(19, 9, -195204395918466),(18, 45, -160409222743788),(17, 9, -145234713205095),(16, 12, -30011312346606),(15, 3, -43026674608146),(14, 24, -81109702212903),(13, 6, -92029883174493),(12, 9, -226072337762142),(11, 3, -101123747214303),(10, 9, -28623277826883),(9, 3, -43050494292168),(8, 6, -143023849254123),(7, 3, -34771340968425),(6, 3, -93813936724893),(5, 3, -58517210222337),(4, 1, -19107128567071),(3, 2, -38214257134142),(2, 1, -19109775198629),(1, 1, -19109775198629),(0, 1, -19111098514408)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,14,[]⟩,⟨7,10,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,5,[]⟩,⟨47,7,[]⟩,⟨63,16,[1,2,3,4]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩]
def batchB015 : List Choice := [⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB015)⟩
end NOTTKernel.R10309

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10309

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10309

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10309

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10309

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10309

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB015)
end NOTTKernel.R10309

namespace NOTTKernel.R10309
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10309
