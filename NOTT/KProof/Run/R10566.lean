import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004826709743,[],[[211293181623200000,0,6,7],[18633092976090000,7,4,5],[21130037338230000,7,5,6],[18692821476630000,7,6,7],[204147300467200000,6,7],[6033387180000000,1,0],[6033387180000000,1,1],[6033387180000000,1,2],[6033387180000000,1,3],[6033387180000000,1,4],[6033387180000000,1,5],[6033387180000000,1,6],[6033387180000000,1,7]]⟩
def wire : List Int := (([8,7,-18644684220447,24,0,0,0,2046299714412,0,0,1,1,0,2045696375694,0,1,0,603338718,2,1,0,2045696375694,0,1,0,603338718,3,2,1,2699560104213,0,2,2,-1307727457038,1,-1307727457038,5,2,1,2045093036976,0,1,1,1206677436,7,3,1,2698956765495] ++ [0,2,5,-1961591185557,3,1810016154,15,4,1,3686666030740,0,1,7,-3950837060980,31,5,1,1359627868493,0,1,15,11635190811235,47,5,1,2911181177767,0,1,15,3877424264865,63,6,1,584143015520,0,2,47,13962228973482,31,4652909117838,79,5,1,3465174200381,0,1,15,1107459151795]) ++ ([95,6,1,1138136038134,0,2,79,13962228973482,31,1328950982154,111,6,1,2689689347408,0,2,79,4652909117838,47,1328950982154,127,7,1,362651185161,0,3,111,16289267135729,95,5428393970811,63,1550442812513,131,3,1,2336908919052,0,1,3,3200885371715,135,4,1,2336305580334,0,2,131,2413354872] ++ ([7,3563536556876,143,5,1,3324014845579,0,2,135,-4938546326225,15,3926187742037,159,6,1,996976683332,0,2,143,13962228973482,31,4288838927198,175,6,1,2548529992606,0,2,143,4652909117838,47,4288838927198,191,7,1,221491830359,0,3,175,16289267135729,159,5428393970811,63,4651490112359,207,6,1,3102523015220] ++ [0,2,143,1328950982154,79,2175907110966,223,7,1,775484852973,0,3,207,16289267135729,159,1550442812513,95,2538558296127,239,7,1,2327038162247,0,3,207,5428393970811,175,1550442812513,111,2538558296127,255,8,1,0,0,4,239,18616305297976,223,6203878823784,191,1771934642872,127,2901209481288])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255],24,255,-18644684220447,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2046299714412,0,14829133992491,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] [⟨1,2045696375694,0,14828530653773,[(0, 603338718)],[1,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2045696375694,0,15482997721010,[(0, 603338718)],[2,3,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2699560104213,0,16790725178048,[(2, -1307727457038),(1, -1307727457038)],[3,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2045093036976,0,14827323976337,[(1, 1206677436)],[5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2698956765495,0,16788915161894,[(5, -1961591185557),(3, 1810016154)],[7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3686666030740,0,20739752222874,[(7, -3950837060980)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1359627868493,0,9104561411639,[(15, 11635190811235)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,2911181177767,0,18413881267283,[(15, 3877424264865)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,584143015520,0,4451652293801,[(47, 13962228973482),(31, 4652909117838)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3465174200381,0,22291832425581,[(15, 1107459151795)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1138136038134,0,8329603452099,[(79, 13962228973482),(31, 1328950982154)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2689689347408,0,19190476617017,[(79, 4652909117838),(47, 1328950982154)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,362651185161,0,2901209481288,[(111, 16289267135729),(95, 5428393970811),(63, 1550442812513)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2336908919052,0,16226424615812,[(3, 3200885371715)],[131,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2336305580334,0,16224011260940,[(131, 2413354872),(7, 3563536556876)],[135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3324014845579,0,21162557587165,[(135, -4938546326225),(15, 3926187742037)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,996976683332,0,7200328613683,[(143, 13962228973482),(31, 4288838927198)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2548529992606,0,18061201778601,[(143, 4652909117838),(47, 4288838927198)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,221491830359,0,1771934642872,[(175, 16289267135729),(159, 5428393970811),(63, 4651490112359)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3102523015220,0,22493145959513,[(143, 1328950982154),(79, 2175907110966)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,775484852973,0,6203878823784,[(207, 16289267135729),(159, 1550442812513),(95, 2538558296127)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,2327038162247,0,18616305297976,[(207, 5428393970811),(175, 1550442812513),(111, 2538558296127)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 18616305297976),(223, 6203878823784),(191, 1771934642872),(127, 2901209481288)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(23, 102, 114879388790280),(22, 28, -419489365188050),(21, 28, -151070642683648),(20, 11, -220457279784339),(19, 28, -36213463425338),(18, 11, -179216923910961),(17, 11, -81469065426699),(16, 8, -168582013211838),(15, 5, -83310871588808),(14, 2, -33501845934104),(13, 18, -75148235985564),(12, 6, -111813715886076),(11, 6, -60612456680034),(10, 3, -69034595762631),(9, 6, -42330686933772),(8, 3, -60724700423421),(7, 3, -37451400784311),(6, 3, -72356973218016),(5, 3, -60504462035076),(4, 1, -18642874204293),(3, 2, -39903616677534),(2, 1, -18644080881729),(1, 1, -18644080881729),(0, 1, -18644684220447)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,11,[8,9,10]⟩,⟨47,2,[]⟩,⟨63,5,[2,3,4]⟩,⟨79,0,[]⟩,⟨95,4,[2,3]⟩,⟨111,0,[]⟩,⟨127,3,[1,2]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10566

namespace NOTTKernel.R10566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10566

namespace NOTTKernel.R10566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10566

namespace NOTTKernel.R10566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10566

namespace NOTTKernel.R10566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10566

namespace NOTTKernel.R10566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10566

namespace NOTTKernel.R10566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10566
