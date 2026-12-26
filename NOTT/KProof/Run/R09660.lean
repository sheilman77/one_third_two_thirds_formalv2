import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058200659398,[],[[125405359298300000,3,4,5,4],[43729732035090000,7,6,7],[1496238973475000000000,5,7,8],[28767342300340000000,32,8,100,997,9970,5],[64667399330000000,1,0],[64667399330000000,1,1],[64667399330000000,1,2],[64667399330000000,1,3],[64667399330000000,1,4],[64667399330000000,1,5],[64667399330000000,1,6],[64667399330000000,1,7],[64667399330000000,1,8]]⟩
def wire : List Int := (([9,7,-27040550387852,20,0,0,0,2934934889429,0,0,1,1,0,2928468149496,0,1,0,6466739933,2,1,0,2928468149496,0,1,0,6466739933,3,2,1,2922001409563,0,2,2,12933479866,1,12933479866,5,2,1,3038628393711,0,1,1,-220320488430,7,3,1,3032161653778] ++ [0,2,5,19400219799,3,-330480732645,11,3,1,2915534669630,0,1,3,19400219799,15,4,1,3025694913845,0,2,11,-440640976860,7,25866959732,21,3,1,1661481076648,0,1,5,4131441951189,23,4,1,1655014336715,0,2,21,25866959732,7,5508589268252,31,5,1,1648547596782,0,2]) ++ ([23,32333699665,15,6885736585315,47,5,1,6856423230103,0,1,15,-19153641581290,63,6,1,5479275913040,0,2,47,8262883902378,31,-22984369897548,127,7,1,12933479866,0,1,63,38264397032218,175,6,1,8230451746729,0,1,47,-8244171099756,191,7,1,6853304429666,0,2,175,9640031219441,63,-9618199616382] ++ [255,8,1,1386961996492,0,2,191,43730739465392,127,-10992228133008,431,7,1,6843489750237,0,1,175,9708733975444,447,8,1,5466342433174,0,2,431,11017178536504,191,11095695971936,511,9,1,0,0,2,447,49197081898566,255,12482657968428]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,431,447,511],20,511,-27040550387852,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2934934889429,0,20746245832179,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,431,447,511]⟩] [⟨1,2928468149496,0,20739779092246,[(0, 6466739933)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,2928468149496,0,21993832685228,[(0, 6466739933)],[2,3,7,11,15,23,31,47,63,127,175,191,255,431,447,511]⟩] [⟨3,2922001409563,0,21980899205362,[(2, 12933479866),(1, 12933479866)],[3,7,11,15,23,31,47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3038628393711,0,20960099580676,[(1, -220320488430)],[5,7,15,21,23,31,47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3032161653778,0,22311379938007,[(5, 19400219799),(3, -330480732645)],[7,15,23,31,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2915534669630,0,23215552578545,[(3, 19400219799)],[11,15,31,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3025694913845,0,23656193555405,[(11, -440640976860),(7, 25866959732)],[15,31,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1661481076648,0,16828657629487,[(5, 4131441951189)],[21,23,31,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1655014336715,0,16802790669755,[(21, 25866959732),(7, 5508589268252)],[23,31,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1648547596782,0,16770456970090,[(23, 32333699665),(15, 6885736585315)],[31,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6856423230103,0,48017710770016,[(15, -19153641581290)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5479275913040,0,39754826867638,[(47, 8262883902378),(31, -22984369897548)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,12933479866,0,1490429835420,[(63, 38264397032218)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨14,8230451746729,0,65853428653261,[(47, -8244171099756)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6853304429666,0,56213397433820,[(175, 9640031219441),(63, -9618199616382)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,1386961996492,0,12482657968428,[(191, 43730739465392),(127, -10992228133008)],[255,511]⟩] (List.replicate 175 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6843489750237,0,60214260435070,[(175, 9708733975444)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5466342433174,0,49197081898566,[(431, 11017178536504),(191, 11095695971936)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 49197081898566),(255, 12482657968428)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(19, 57, 359420312843217),(18, 24, -908231458957866),(17, 5, -225190840216988),(16, 33, -325005906722625),(15, 19, -948944734890182),(14, 5, -273734510094208),(13, 14, -53054027812779),(12, 14, -588755586263831),(11, 5, -232513654595428),(10, 9, -190697022102361),(9, 4, -88509593138618),(8, 1, -23122962185160),(7, 5, -136745446688978),(6, 2, -54003499896508),(5, 3, -81938265717946),(4, 1, -27254404136349),(3, 2, -54042300336106),(2, 1, -27034083647919),(1, 1, -27034083647919),(0, 1, -27040550387852)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09660

namespace NOTTKernel.R09660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09660

namespace NOTTKernel.R09660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09660

namespace NOTTKernel.R09660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09660

namespace NOTTKernel.R09660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09660

namespace NOTTKernel.R09660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09660

namespace NOTTKernel.R09660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09660
