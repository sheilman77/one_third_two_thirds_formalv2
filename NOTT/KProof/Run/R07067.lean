import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008295105564,[],[[134366447285200000,2,6,7],[33235187582450000,7,7,8],[199457614802550000000,26,8,20,177],[9216783960000000,1,0],[9216783960000000,1,1],[9216783960000000,1,2],[9216783960000000,1,3],[9216783960000000,1,4],[9216783960000000,1,5],[9216783960000000,1,6],[9216783960000000,1,7],[9216783960000000,1,8]]⟩
def wire : List Int := (([9,1,-32463391243376,24,0,0,0,3997447401614,0,0,1,1,1,3996525723218,0,1,0,921678396,2,1,1,3996525723218,0,1,0,921678396,3,2,1,3995604044822,0,2,2,1843356792,1,1843356792,5,2,1,3995604044822,0,1,1,1843356792,7,3,1,3994682366426] ++ [0,2,5,2765035188,3,2765035188,11,3,1,3994682366426,0,1,3,2765035188,15,4,1,3993760688030,0,2,11,3686713584,7,3686713584,21,3,1,3994682366426,0,1,5,2765035188,23,4,1,3993760688030,0,2,21,3686713584,7,3686713584,31,5,1,4818899596996,0,2]) ++ ([23,-4125694544830,15,-4125694544830,43,4,1,3993760688030,0,1,11,3686713584,47,5,1,3992839009634,0,2,43,4608391980,15,4608391980,63,6,1,4817977918600,0,2,47,-4950833453796,31,5530070376,95,6,1,2130648972896,0,1,31,16129503744600,127,7,1,2129727294500,0,2,95,6451748772] ++ ([63,18817754368700,191,7,1,3354805840302,0,1,63,10242204548086,255,8,1,666555216202,0,2,191,21506004992800,127,11705376626384,287,6,1,4152344380794,0,1,31,3999331297212,319,7,1,4151422702398,0,2,287,6451748772,63,4665886513414,351,7,1,1464093756694,0,2,287,18817754368700,95,4665886513414] ++ [383,8,1,1463172078298,0,3,351,7373427168,319,21506004992800,127,5332441729616,447,8,1,2688250624100,0,2,319,11705376626384,191,5332441729616,511,9,1,0,0,3,447,24194255616900,383,13168548704682,255,5998996945818])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,287,319,351,383,447,511],24,511,-32463391243376,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3997447401614,0,29723851304704,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,3996525723218,0,29722929626308,[(0, 921678396)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,3996525723218,0,29722929626308,[(0, 921678396)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,3995604044822,0,29721086269516,[(2, 1843356792),(1, 1843356792)],[3,7,11,15,23,31,43,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3995604044822,0,29721086269516,[(1, 1843356792)],[5,7,15,21,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3994682366426,0,29718321234328,[(5, 2765035188),(3, 2765035188)],[7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3994682366426,0,29718321234328,[(3, 2765035188)],[11,15,31,43,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3993760688030,0,29714634520744,[(11, 3686713584),(7, 3686713584)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,3994682366426,0,29718321234328,[(5, 2765035188)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3993760688030,0,29714634520744,[(21, 3686713584),(7, 3686713584)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4818899596996,0,33840329065574,[(23, -4125694544830),(15, -4125694544830)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,3993760688030,0,31575902879086,[(11, 3686713584)],[43,47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3992839009634,0,31571294487106,[(43, 4608391980),(15, 4608391980)],[47,63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4817977918600,0,36522127940902,[(47, -4950833453796),(31, 5530070376)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2130648972896,0,17710825320974,[(31, 16129503744600)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2129727294500,0,17704373572202,[(95, 6451748772),(63, 18817754368700)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,3354805840302,0,27505001938618,[(63, 10242204548086)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,666555216202,0,5998996945818,[(191, 21506004992800),(127, 11705376626384)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4152344380794,0,31993676500550,[(31, 3999331297212)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4151422702398,0,34674553697482,[(287, 6451748772),(63, 4665886513414)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1464093756694,0,13175922131850,[(287, 18817754368700),(95, 4665886513414)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,1463172078298,0,13168548704682,[(351, 7373427168),(319, 21506004992800),(127, 5332441729616)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,2688250624100,0,24194255616900,[(319, 11705376626384),(191, 5332441729616)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 24194255616900),(383, 13168548704682),(255, 5998996945818)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 150, 132309157857228),(22, 41, -858627527413810),(21, 68, -878198904226978),(20, 18, -265925358761094),(19, 25, -809484436463188),(18, 9, -293224839363306),(17, 41, -264249077491798),(16, 16, -427096574284078),(15, 25, -473882998752120),(14, 9, -184053287336814),(13, 16, -590971847053454),(12, 7, -227146962472052),(11, 2, -64908348918832),(10, 9, -329218821038214),(9, 4, -129816697837664),(8, 1, -32457861173000),(7, 5, -162270872297080),(6, 2, -64915722346000),(5, 3, -97373583519000),(4, 1, -32460626208188),(3, 2, -64921252416376),(2, 1, -32462469564980),(1, 1, -32462469564980),(0, 1, -32463391243376)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07067

namespace NOTTKernel.R07067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07067

namespace NOTTKernel.R07067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07067

namespace NOTTKernel.R07067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07067

namespace NOTTKernel.R07067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07067

namespace NOTTKernel.R07067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07067

namespace NOTTKernel.R07067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07067
