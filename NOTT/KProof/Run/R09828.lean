import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,77],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043354534032,[],[[254008789271600000,3,1,2,1],[35347464024900000,7,5,6],[27407168606220000000,1,7],[994658509774000000000,5,6,7],[195209651152000,28,4,6,3],[54193167540000000,1,0],[54193167540000000,1,1],[54193167540000000,1,2],[54193167540000000,1,3],[54193167540000000,1,4],[54193167540000000,1,5],[54193167540000000,1,6]]⟩
def wire : List Int := (([8,7,-23290755922701,26,0,0,0,3014880251921,0,0,1,1,0,3009460935167,0,1,0,5419316754,2,1,0,233144868429,0,1,0,2781735383492,3,2,1,227725551675,0,2,2,10838633508,1,5563470766984,5,2,1,5544129511129,0,1,1,-5069337151924,7,3,1,2762394127637] ++ ([0,2,5,8345206150476,3,-7604005727886,13,3,1,7411929922488,0,1,5,-5603401234077,15,4,1,4630194538996,0,2,13,11126941533968,7,-7471201645436,19,3,1,27096583769,0,1,3,601886903718,23,4,1,2561765159731,0,2,19,-10138674303848,7,802515871624,31,5,1,4429565571090,0,2] ++ [23,-9339002056795,15,1003144839530,45,4,1,2993202984906,0,1,13,17674907750328,47,5,1,211467601414,0,2,45,13908676917460,15,22093634687910,63,6,1,10838633508,0,2,47,1203773807436,31,26512361625492,77,4,1,9147149639828,0,1,13,-6940878869360,79,5,1,6365414256336,0,2,77,13908676917460])) ++ ([15,-8676098586700,95,6,1,6164785288430,0,2,79,1203773807436,31,-10411318304040,109,5,1,4728422702246,0,2,77,22093634687910,45,-8676098586700,111,6,1,1946687318754,0,3,109,16690412300952,79,26512361625492,47,-10411318304040,127,7,1,1746058350848,0,3,111,1404402775342,95,30931088563074,63,-12146538021380,205,5] ++ ([1,7401091288980,0,1,77,8730291754240,207,6,1,4619355905488,0,2,205,16690412300952,79,10476350105088,223,7,1,4418726937582,0,2,207,1404402775342,95,12222408455936,237,6,1,2982364351398,0,2,205,26512361625492,109,10476350105088,239,7,1,200628967906,0,3,237,19472147684444,207,30931088563074,111,12222408455936] ++ [255,8,1,0,0,3,239,1605031743248,223,35349815500656,127,13968466806784])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255],26,255,-23290755922701,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3014880251921,0,12251074970971,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (HAppend.hAppend [⟨1,3009460935167,0,15021971720955,[(0, 5419316754)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] [⟨2,233144868429,0,9469339587479,[(0, 2781735383492)],[2,3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,227725551675,0,9458500953971,[(2, 10838633508),(1, 5563470766984)],[3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5544129511129,0,25993341785790,[(1, -5069337151924)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2762394127637,0,17648135635314,[(5, 8345206150476),(3, -7604005727886)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨6,7411929922488,0,34609287260628,[(5, -5603401234077)],[13,15,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4630194538996,0,25119337280750,[(13, 11126941533968),(7, -7471201645436)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,27096583769,0,8856614050253,[(3, 601886903718)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,2561765159731,0,18995288354101,[(19, -10138674303848),(7, 802515871624)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4429565571090,0,28334290410896,[(23, -9339002056795),(15, 1003144839530)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨11,2993202984906,0,16934379510300,[(13, 17674907750328)],[45,47,63,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,211467601414,0,3025702592840,[(45, 13908676917460),(15, 22093634687910)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10838633508,0,1821928785404,[(47, 1203773807436),(31, 26512361625492)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,9147149639828,0,52611487188046,[(13, -6940878869360)],[77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,6365414256336,0,40339801824676,[(77, 13908676917460),(15, -8676098586700)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6164785288430,0,44899555369858,[(79, 1203773807436),(31, -10411318304040)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨17,4728422702246,0,30517852500136,[(77, 22093634687910),(45, -8676098586700)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,1946687318754,0,13827440199184,[(109, 16690412300952),(79, 26512361625492),(47, -10411318304040)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1746058350848,0,13968466806784,[(111, 1404402775342),(95, 30931088563074),(63, -12146538021380)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 77 (default : Site)) (HAppend.hAppend [⟨20,7401091288980,0,47589541053184,[(77, 8730291754240)],[205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,4619355905488,0,32536120306322,[(205, 16690412300952),(79, 10476350105088)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4418726937582,0,35349815500656,[(207, 1404402775342),(95, 12222408455936)],[223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,2982364351398,0,21077179427692,[(205, 26512361625492),(109, 10476350105088)],[237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,200628967906,0,1605031743248,[(237, 19472147684444),(207, 30931088563074),(111, 12222408455936)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 1605031743248),(223, 35349815500656),(127, 13968466806784)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239]⟩
def initial : Sparse.Cells := [(25, 81, 354961898689252),(24, 21, 75792557796487),(23, 3, -28468185273118),(22, 20, -521681530796091),(21, 6, -143473435773443),(20, 1, -32168662107068),(19, 40, -498589777203832),(18, 12, -142937697059960),(17, 2, -43764585001718),(16, 14, -557748230057804),(15, 5, -180376936492767),(14, 1, -40898953861308),(13, 14, -77740390973888),(12, 5, -32682216774639),(11, 1, -16283167241620),(10, 9, -289688297865857),(9, 5, -128323601737883),(8, 2, -37016273937228),(7, 4, -118682265202119),(6, 1, -33958074991948),(5, 3, -73437526807831),(4, 1, -28354673757871),(3, 2, -38220047744664),(2, 1, -20509020539209),(1, 1, -23285336605947),(0, 1, -23290755922701)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,9,[]⟩,⟨7,8,[]⟩,⟨13,6,[]⟩,⟨15,6,[]⟩,⟨19,8,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,8,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def batchB014 : List Choice := [⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R09828

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09828

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09828

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09828

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09828

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09828

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R09828

namespace NOTTKernel.R09828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,77],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09828
