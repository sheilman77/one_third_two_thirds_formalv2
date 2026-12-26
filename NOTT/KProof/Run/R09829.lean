import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30123454274061,[],[[612552737078400000,4,1,2],[106432508094330000,7,5,6],[76907071115700000000,1,7],[3555359721450000000000,5,6,7],[47106751056300000,18],[587384239329000,28,4,6,3],[154317842580000000,1,0],[154317842580000000,1,1],[154317842580000000,1,2],[154317842580000000,1,3],[154317842580000000,1,4],[154317842580000000,1,5],[154317842580000000,1,6]]⟩
def wire : List Int := (([8,7,-22892136098786,24,0,0,0,3219290175217,0,0,1,1,0,3362792377996,0,1,0,-143502202779,2,1,0,81522638213,0,1,0,3137767537004,3,2,1,225024840992,0,2,2,-287004405558,1,6275535074008,5,2,1,5721912286537,0,1,1,-4718239817082,7,3,1,2584144749533] ++ [0,2,5,9413302611012,3,-7077359725623,13,3,1,7783681595163,0,1,5,-6185307925878,15,4,1,4645914058159,0,2,13,12551070148016,7,-8247077234504,19,3,1,24086166463,0,1,3,602816023587,23,4,1,2383206075004,0,2,19,-9436479634164,7,803754698116,31,5,1,4444975383630,0,2]) ++ ([23,-10308846543130,15,1004693372645,45,4,1,3348994067705,0,1,13,17738750109832,47,5,1,211226530701,0,2,45,15688837685020,15,22173437637290,63,6,1,10287856172,0,2,47,1205632047174,31,26608125164748,77,4,1,9151842869031,0,1,13,-5472645095472,79,5,1,6014075332027,0,2,77,15688837685020] ++ ([15,-6840806369340,95,6,1,5813136657498,0,2,79,1205632047174,31,-8208967643208,109,5,1,4717155341573,0,2,77,22173437637290,45,-6840806369340,111,6,1,1579387804569,0,3,109,18826605222024,79,26608125164748,47,-8208967643208,127,7,1,1378449130040,0,3,111,1406570721703,95,31042812692206,63,-9577128917076,207,6] ++ [1,4635626201987,0,1,79,8270694780240,223,7,1,4434687527458,0,2,207,1406570721703,95,9649143910280,239,7,1,200938674529,0,2,207,31042812692206,111,9649143910280,255,8,1,0,0,3,239,1607509396232,223,35477500219664,127,11027593040320])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,207,223,239,255],24,255,-22892136098786,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3219290175217,0,11766842265731,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩] [⟨1,3362792377996,0,15191614208293,[(0, -143502202779)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,81522638213,0,8629074728727,[(0, 3137767537004)],[2,3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,225024840992,0,8916079134285,[(2, -287004405558),(1, 6275535074008)],[3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5721912286537,0,25995759184216,[(1, -4718239817082)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2584144749533,0,16582456573204,[(5, 9413302611012),(3, -7077359725623)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,7783681595163,0,36083683965270,[(5, -6185307925878)],[13,15,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4645914058159,0,24829533807708,[(13, 12551070148016),(7, -8247077234504)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,24086166463,0,8313263110698,[(3, 602816023587)],[19,23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,2383206075004,0,17749742744862,[(19, -9436479634164),(7, 803754698116)],[23,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4444975383630,0,28058589287992,[(23, -10308846543130),(15, 1004693372645)],[31,63,95,127,223,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨11,3348994067705,0,18344933855438,[(13, 17738750109832)],[45,47,63,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,211226530701,0,2656096170418,[(45, 15688837685020),(15, 22173437637290)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10287856172,0,1450464123244,[(47, 1205632047174),(31, 26608125164748)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,9151842869031,0,52256696165826,[(13, -5472645095472)],[77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6014075332027,0,37864778471260,[(77, 15688837685020),(15, -6840806369340)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5813136657498,0,42070405732526,[(79, 1205632047174),(31, -8208967643208)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨17,4717155341573,0,30083258528536,[(77, 22173437637290),(45, -6840806369340)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1579387804569,0,11256653306512,[(109, 18826605222024),(79, 26608125164748),(47, -8208967643208)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1378449130040,0,11027593040320,[(111, 1406570721703),(95, 31042812692206),(63, -9577128917076)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,4635626201987,0,32650322088438,[(79, 8270694780240)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,4434687527458,0,35477500219664,[(207, 1406570721703),(95, 9649143910280)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,200938674529,0,1607509396232,[(207, 31042812692206),(111, 9649143910280)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 1607509396232),(223, 35477500219664),(127, 11027593040320)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 76, 310545236833653),(22, 17, 41457984704014),(21, 19, -501708770125989),(20, 5, -125158863784936),(19, 40, -371707863266732),(18, 12, -104386941895440),(17, 2, -40279635806740),(16, 14, -518670774693488),(15, 5, -166512337686136),(14, 1, -39411831139997),(13, 14, -66048568190060),(12, 5, -27243966454312),(11, 1, -16200435934693),(10, 9, -284305888454350),(9, 5, -121354310475481),(8, 2, -35595844147723),(7, 4, -115426118753799),(6, 1, -33939186044525),(5, 3, -69296771153778),(4, 1, -27753878118647),(3, 2, -36801476194897),(2, 1, -19754368561782),(1, 1, -23035638301565),(0, 1, -22892136098786)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,3,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,6,[]⟩,⟨19,8,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,5,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09829

namespace NOTTKernel.R09829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09829

namespace NOTTKernel.R09829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09829

namespace NOTTKernel.R09829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09829

namespace NOTTKernel.R09829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09829

namespace NOTTKernel.R09829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09829

namespace NOTTKernel.R09829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09829
