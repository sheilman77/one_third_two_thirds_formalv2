import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049681744897,[],[[254679740226700000,4,4,5],[2359607793200000000000,5,5,6],[2014498870673000,12,2,5],[532298531594000,12,3,5],[127339870113350000000,25,6,20,157],[70973921280000000,1,0],[70973921280000000,1,1],[70973921280000000,1,2],[70973921280000000,1,3],[70973921280000000,1,4],[70973921280000000,1,5],[70973921280000000,1,6]]⟩
def wire : List Int := (([7,4,-13998530381505,27,0,0,0,2596479147161,0,0,1,1,1,2589381755033,0,1,0,7097392128,2,1,1,2774788605919,0,1,0,-178309458758,3,2,1,5312705857877,0,2,2,-5075834503916,1,-5446648205688,5,2,1,567785492232,0,1,1,4043192525602,7,3,1,3291109595076] ++ ([0,2,5,-8169972308532,3,6064788788403,9,2,1,2049985831311,0,1,1,1078791847444,11,3,1,4773309934155,0,2,9,-8169972308532,3,1618187771166,13,3,1,28389568510,0,2,9,6064788788403,5,1618187771166,15,4,1,2751713671354,0,3,13,-10893296411376,11,8086385051204,7,2157583694888,18,2] ++ [1,35486960639,0,1,2,5478603290560,19,3,1,2573404212597,0,2,18,-7613751755874,3,8217904935840,23,4,1,551807949796,0,2,19,8086385051204,7,10957206581120,27,4,1,2034008288875,0,2,19,2157583694888,11,10957206581120,31,5,1,12412026074,0,3,27,10107981314005,23,2696979618610,15,13696508226400])) ++ ([35,3,1,5494580832998,0,1,3,-545624925363,39,4,1,3472984570197,0,2,35,8086385051204,7,-727499900484,43,4,1,4955184909276,0,2,35,2157583694888,11,-727499900484,47,5,1,2933588646475,0,3,43,10107981314005,39,2696979618610,15,-909374875605,51,4,1,2755279187718,0,2,35,10957206581120] ++ ([19,-727499900484,55,5,1,733682924917,0,3,51,10107981314005,39,13696508226400,23,-909374875605,59,5,1,2215883263996,0,3,51,2696979618610,43,13696508226400,27,-909374875605,63,6,1,194287001195,0,4,59,12129577576806,55,3236375542332,47,16435809871680,31,-1091249850726,103,5,1,3278697569002,0,1,39,971435005975] ++ [111,6,1,2739301645280,0,2,103,3236375542332,47,1165722007170,119,6,1,539395923722,0,2,103,16435809871680,55,1165722007170,127,7,1,0,0,3,119,3775771466054,111,19175111516960,63,1360009008365])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127],27,127,-13998530381505,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2596479147161,0,8738665903381,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2589381755033,0,8733351269431,[(0, 7097392128)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨2,2774788605919,0,8916975362139,[(0, -178309458758)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,5312705857877,0,19270028763293,[(2, -5075834503916),(1, -5446648205688)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,567785492232,0,4690158743829,[(1, 4043192525602)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3291109595076,0,13922945357369,[(5, -8169972308532),(3, 6064788788403)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2049985831311,0,9136759761066,[(1, 1078791847444)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4773309934155,0,21333947052764,[(9, -8169972308532),(3, 1618187771166)],[11,15,27,31,43,47,59,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,28389568510,0,3071970972663,[(9, 6064788788403),(5, 1618187771166)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2751713671354,0,13965267384039,[(13, -10893296411376),(11, 8086385051204),(7, 2157583694888)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,35486960639,0,3438372071579,[(2, 5478603290560)],[18,19,23,27,31,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2573404212597,0,11052123827453,[(18, -7613751755874),(3, 8217904935840)],[19,23,27,31,51,55,59,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,551807949796,0,2965738776249,[(19, 8086385051204),(7, 10957206581120)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,2034008288875,0,10376740471644,[(19, 2157583694888),(11, 10957206581120)],[27,31,59,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,12412026074,0,268759157639,[(27, 10107981314005),(23, 2696979618610),(15, 13696508226400)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5494580832998,0,25661572445822,[(3, -545624925363)],[35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3472984570197,0,18292892777097,[(35, 8086385051204),(7, -727499900484)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4955184909276,0,27186094811571,[(35, 2157583694888),(11, -727499900484)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2933588646475,0,17795818880045,[(43, 10107981314005),(39, 2696979618610),(15, -909374875605)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,2755279187718,0,14704365864702,[(35, 10957206581120),(19, -727499900484)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,733682924917,0,4596384550697,[(51, 10107981314005),(39, 13696508226400),(23, -909374875605)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,2215883263996,0,13489586585171,[(51, 2696979618610),(43, 13696508226400),(27, -909374875605)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,194287001195,0,1360009008365,[(59, 12129577576806),(55, 3236375542332),(47, 16435809871680),(31, -1091249850726)],[63,127]⟩] (List.replicate 39 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3278697569002,0,20211581337734,[(39, 971435005975)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2739301645280,0,19175111516960,[(103, 3236375542332),(47, 1165722007170)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,539395923722,0,3775771466054,[(103, 16435809871680),(55, 1165722007170)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 3775771466054),(111, 19175111516960),(63, 1360009008365)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119]⟩
def initial : Sparse.Cells := [(26, 114, 493199566257319),(25, 21, -6420852209365),(24, 23, -243805703880448),(23, 5, -65613950693884),(22, 70, 127906726084368),(21, 16, -132051723672420),(20, 16, -41637502988601),(19, 5, -58617025902323),(18, 18, -215356627027284),(17, 5, -94186331149023),(16, 5, -70471125723759),(15, 2, -39782005389970),(14, 20, -2922250809255),(13, 6, -55759556592494),(12, 6, -26115549810914),(11, 3, -38566933973141),(10, 1, -8698236549703),(9, 8, -107448975812737),(8, 2, -15177905046139),(7, 3, -56536993447377),(6, 1, -12912641141933),(5, 3, -44679390734745),(4, 1, -9948240463775),(3, 2, -38690755539244),(2, 1, -14176839840263),(1, 1, -13991432989377),(0, 1, -13998530381505)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,2,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,5,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00465

namespace NOTTKernel.R00465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00465

namespace NOTTKernel.R00465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00465

namespace NOTTKernel.R00465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00465

namespace NOTTKernel.R00465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00465

namespace NOTTKernel.R00465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00465

namespace NOTTKernel.R00465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00465
