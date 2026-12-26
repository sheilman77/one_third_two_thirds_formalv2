import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015337172200,[],[[185430679415400000,0,4,5],[15326791220520000,7,3,4],[330650704189700000,4,4,5],[121679459142000000000,5,2,5],[159241379137750000000,25,6,20,157],[21910246000000000,1,0],[21910246000000000,1,1],[21910246000000000,1,2],[21910246000000000,1,3],[21910246000000000,1,4],[21910246000000000,1,5],[21910246000000000,1,6]]⟩
def wire : List Int := (([7,1,-23905373316738,21,0,0,0,3200164754953,0,0,1,1,1,3319653189495,0,1,0,-119488434542,2,1,1,3197973730353,0,1,0,2191024600,3,2,1,3939123273332,0,2,2,-1482299085958,1,-1238940167674,5,2,1,3314816959262,0,1,1,9672460466,7,3,1,3934287043099] ++ [0,2,5,-1858410251511,3,14508690699,11,3,1,2023305730894,0,1,3,5747452627314,15,4,1,2018469500661,0,2,11,19344920932,7,7663270169752,19,3,1,1922390616237,0,1,3,6050197971285,23,4,1,1917554386004,0,2,19,19344920932,7,8066930628380,27,4,1,6573073799,0,2]) ++ ([19,7663270169752,11,8066930628380,31,5,1,1736843566,0,3,27,24181151165,23,9579087712190,15,10083663285475,37,3,1,6500098723051,0,1,5,-7701538497213,39,4,1,7119568806888,0,2,37,-2477880335348,7,-10886820261002,47,5,1,5203751264450,0,2,39,9579087712190,15,-14072102024791,55,5,1,5102836149793] ++ ([0,2,39,10083663285475,23,-15926408818945,63,6,1,3187018607355,0,3,55,11494905254628,47,12100395942570,31,-19111690582734,103,5,1,3932550199533,0,1,39,15935093036775,111,6,1,2016732657095,0,2,103,11494905254628,47,19122111644130,119,6,1,1915817542438,0,2,103,12100395942570,55,19122111644130,127,7] ++ [1,0,0,3,119,13410722797066,111,14117128599665,63,22309130251485])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,103,111,119,127],21,127,-23905373316738,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3200164754953,0,15454980899595,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,103,111,119,127]⟩] [⟨1,3319653189495,0,15696148793279,[(0, -119488434542)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,3197973730353,0,15452789874995,[(0, 2191024600)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] [⟨3,3939123273332,0,16935088960953,[(2, -1482299085958),(1, -1238940167674)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3314816959262,0,18985047757810,[(1, 9672460466)],[5,7,15,23,31,37,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3934287043099,0,20843458009321,[(5, -1858410251511),(3, 14508690699)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2023305730894,0,11288551448296,[(3, 5747452627314)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2018469500661,0,13281102954226,[(11, 19344920932),(7, 7663270169752)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,1922390616237,0,10884890989668,[(3, 6050197971285)],[19,23,27,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,1917554386004,0,12776527380941,[(19, 19344920932),(7, 8066930628380)],[23,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,6573073799,0,3221620819916,[(19, 7663270169752),(11, 8066930628380)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1736843566,0,3197439668751,[(27, 24181151165),(23, 9579087712190),(15, 10083663285475)],[31,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨12,6500098723051,0,38968331441063,[(5, -7701538497213)],[37,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7119568806888,0,41446211776411,[(37, -2477880335348),(7, -10886820261002)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5203751264450,0,33239240243795,[(39, 9579087712190),(15, -14072102024791)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5102836149793,0,32532834441196,[(39, 10083663285475),(23, -15926408818945)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3187018607355,0,22309130251485,[(55, 11494905254628),(47, 12100395942570),(31, -19111690582734)],[63,127]⟩]) (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨17,3932550199533,0,25511118739636,[(39, 15935093036775)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2016732657095,0,14117128599665,[(103, 11494905254628),(47, 19122111644130)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1915817542438,0,13410722797066,[(103, 12100395942570),(55, 19122111644130)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 13410722797066),(111, 14117128599665),(63, 22309130251485)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(20, 58, 81730103944824),(19, 13, -132557570052444),(18, 13, -129542773190408),(17, 4, -79608562217258),(16, 32, -727923789017347),(15, 9, -273449596402636),(14, 9, -268012836788832),(13, 4, -143348934364358),(12, 1, -31716727788027),(11, 14, -131255398442385),(10, 4, -46242863800638),(9, 5, -90803271085453),(8, 2, -38548887354480),(7, 5, -92619743149279),(6, 2, -39154378042422),(5, 3, -76493865457977),(4, 1, -24015189290814),(3, 2, -50649283297050),(2, 1, -23903182292138),(1, 1, -24024861751280),(0, 1, -23905373316738)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,50,[]⟩]
def batchB001 : List Choice := [⟨2,48,[]⟩,⟨3,36,[]⟩,⟨5,9,[]⟩]
def batchB004 : List Choice := [⟨7,8,[]⟩,⟨11,14,[]⟩,⟨15,4,[]⟩,⟨19,14,[]⟩,⟨23,4,[]⟩,⟨27,8,[1]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R06787

namespace NOTTKernel.R06787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06787
