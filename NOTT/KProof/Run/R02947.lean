import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003477827272,[],[[378757386419800000,0,2,3],[579986755705200000,0,3,4],[2873492068970000000,1,6],[1260788286710000000,1,7],[4347284090000000,1,0],[4347284090000000,1,1],[4347284090000000,1,2],[4347284090000000,1,3],[4347284090000000,1,4],[4347284090000000,1,5]]⟩
def wire : List Int := (([8,2,-6794343098701,26,0,0,0,416036406022,0,0,1,1,0,415601677613,0,1,0,434728409,2,1,1,415601677613,0,1,0,434728409,3,2,1,415166949204,0,2,2,869456818,1,869456818,5,2,1,415166949204,0,1,1,869456818,7,3,1,414732220795] ++ ([0,2,5,1304185227,3,1304185227,9,2,1,415166949204,0,1,1,3788443321016,11,3,1,414732220795,0,2,9,1304185227,3,3788878049425,13,3,1,414732220795,0,2,9,1304185227,5,1304185227,15,4,1,414297492386,0,3,13,1738913636,11,1738913636,7,1738913636,19,3] ++ [1,414732220795,0,1,3,5801171742279,23,4,1,414297492386,0,2,19,1738913636,7,5801606470688,27,4,1,414297492386,0,2,19,3789312777834,11,1738913636,31,5,1,413862763977,0,3,27,2173642045,23,2173642045,15,2173642045,39,4,1,414297492386,0,1,7,1738913636,47,5])) ++ ([1,413862763977,0,2,39,2173642045,15,2173642045,55,5,1,413862763977,0,2,39,5802041199097,23,2173642045,63,6,1,413428035568,0,3,55,2608370454,47,2608370454,31,2608370454,87,5,1,126948285489,0,1,23,1436746034485,95,6,1,126513557080,0,2,87,2608370454,31,1724095241382] ++ ([119,6,1,126513557080,0,2,87,2608370454,55,1724095241382,127,7,1,126078828671,0,3,119,3043098863,95,3043098863,63,2011444448279,183,6,1,287783935306,0,1,55,756472972026,191,7,1,287349206897,0,2,183,3043098863,63,882551800697,247,7,1,434728409,0,2,183,2011444448279] ++ [119,882551800697,255,8,1,0,0,3,247,3477827272,191,2298793655176,127,1008630629368])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247,255],26,255,-6794343098701,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,416036406022,0,2742289895748,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,415601677613,0,2741855167339,[(0, 434728409)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] [⟨2,415601677613,0,2741855167339,[(0, 434728409)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,415166949204,0,2740985710521,[(2, 869456818),(1, 869456818)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,415166949204,0,2740985710521,[(1, 869456818)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,414732220795,0,2739681525294,[(5, 1304185227),(3, 1304185227)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,415166949204,0,2740985710521,[(1, 3788443321016)],[9,11,13,15,27,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,414732220795,0,2739681525294,[(9, 1304185227),(3, 3788878049425)],[11,15,27,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,414732220795,0,2739681525294,[(9, 1304185227),(5, 1304185227)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,414297492386,0,2737942611658,[(13, 1738913636),(11, 1738913636),(7, 1738913636)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,414732220795,0,2327122946544,[(3, 5801171742279)],[19,23,27,31,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,414297492386,0,2325384032908,[(19, 1738913636),(7, 5801606470688)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,414297492386,0,2737942611658,[(19, 3789312777834),(11, 1738913636)],[27,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,413862763977,0,2735768969613,[(27, 2173642045),(23, 2173642045),(15, 2173642045)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,414297492386,0,3024857090146,[(7, 1738913636)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,413862763977,0,3022683448101,[(39, 2173642045),(15, 2173642045)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,413862763977,0,2610124869351,[(39, 5802041199097),(23, 2173642045)],[55,63,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,413428035568,0,3020075077647,[(55, 2608370454),(47, 2608370454),(31, 2608370454)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,126948285489,0,888637998423,[(23, 1436746034485)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,126513557080,0,1011673728231,[(87, 2608370454),(31, 1724095241382)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,126513557080,0,886029627969,[(87, 2608370454),(55, 1724095241382)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,126078828671,0,1008630629368,[(119, 3043098863),(95, 3043098863),(63, 2011444448279)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨22,287783935306,0,2014922275551,[(55, 756472972026)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,287349206897,0,2298793655176,[(183, 3043098863),(63, 882551800697)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨24,434728409,0,3477827272,[(183, 2011444448279),(119, 882551800697)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 3477827272),(191, 2298793655176),(127, 1008630629368)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(25, 139, 80645486025907),(24, 21, 33848131591233),(23, 45, -83989528819001),(22, 8, -1851853147904),(21, 73, -46361901545821),(20, 13, 8135255743844),(19, 23, -14213716347266),(18, 5, 2233088884630),(17, 37, -114816437087790),(16, 8, -7903636924112),(15, 11, -59515748441434),(14, 3, -20369987443833),(13, 18, -47493561429042),(12, 5, -3412374637961),(11, 5, -4950641287795),(10, 2, -1983734342390),(9, 8, -39169671060096),(8, 2, -9795895592296),(7, 3, -9012482592147),(6, 1, -3005465049276),(5, 3, -20375204184741),(4, 1, -6793038913474),(3, 2, -13586077826948),(2, 1, -6793908370292),(1, 1, -6793908370292),(0, 1, -6794343098701)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,52,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,59,[]⟩,⟨7,16,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,17,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R02947

namespace NOTTKernel.R02947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02947
