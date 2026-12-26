import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,21,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007917914935,[],[[143924702913100000,4,4,5],[42422545790630000,7,5,6],[3812190637200000,4,7,8],[1287352294390000000000,5,6,8],[29930241910450000000,32,8,100,997,9970,5],[8797683260000000,1,0],[8797683260000000,1,1],[8797683260000000,1,2],[8797683260000000,1,3],[8797683260000000,1,4],[8797683260000000,1,5],[8797683260000000,1,6],[8797683260000000,1,7],[8797683260000000,1,8]]⟩
def wire : List Int := (([9,7,-27902953241675,28,0,0,0,3000942105974,0,0,1,1,0,3000062337648,0,1,0,879768326,2,1,0,3000062337648,0,1,0,879768326,3,2,1,2999182569322,0,2,2,1759536652,1,1759536652,5,2,1,3103959753043,0,1,1,-207794830790,7,3,1,3103079984717] ++ ([0,2,5,2639304978,3,-311692246185,11,3,1,5340067471013,0,1,3,-7022654705073,15,4,1,5548742070129,0,2,11,-834698396464,7,-9782648341648,21,3,1,1561831046650,0,1,5,4626386119179,23,4,1,1560951278324,0,2,21,3519073304,7,6168514825572,31,5,1,4006613363736,0,2] ++ [23,-12228310427060,15,7710643531965,47,5,1,1585665192525,0,1,15,19815384388020,63,6,1,43536486132,0,2,47,9252772238358,31,23778461265624,75,4,1,7006737692970,0,1,11,-6666680887828,79,5,1,7215412292086,0,2,75,-1043372995580,15,-8333351109785,95,6,1,5676058860477,0,2,79,9236120589654])) ++ ([31,-10016672980446,111,6,1,3252335414482,0,2,79,23778461265624,47,-10000021331742,127,7,1,1712981982873,0,3,111,10775474021263,95,27741538143228,63,-11686118477187,149,4,1,1520054097169,0,1,21,167107797924,151,5,1,1519174328843,0,2,149,4398841630,23,208884747405,159,6,1,3964836414255,0,2] ++ ([151,-14673972512472,31,250661696886,191,7,1,1759536651,0,2,159,27741538143228,63,292438646367,223,7,1,5634281910996,0,2,159,-11686118477187,95,292438646367,255,8,1,1671205033392,0,3,223,31704615020832,191,-13355563973928,127,334215595848,351,7,1,4004853827085,0,1,95,11698435233744,383,8,1,41776949481] ++ [0,2,351,31704615020832,127,13369640267136,479,8,1,3963076877604,0,2,351,334215595848,223,13369640267136,511,9,1,0,0,3,479,35667691898436,383,375992545329,255,15040845300528])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,351,383,479,511],28,511,-27902953241675,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3000942105974,0,17950860941550,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,3000062337648,0,17949981173224,[(0, 879768326)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,351,383,479,511]⟩] [⟨2,3000062337648,0,19386452927570,[(0, 879768326)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,2999182569322,0,19384693390918,[(2, 1759536652),(1, 1759536652)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3103959753043,0,18157776004014,[(1, -207794830790)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3103079984717,0,19696385637103,[(5, 2639304978),(3, -311692246185)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5340067471013,0,30211178202881,[(3, -7022654705073)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5548742070129,0,31045876599345,[(11, -834698396464),(7, -9782648341648)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1561831046650,0,13531389884835,[(5, 4626386119179)],[21,23,31,63,95,127,149,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1560951278324,0,13527870811531,[(21, 3519073304),(7, 6168514825572)],[23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4006613363736,0,25756181238591,[(23, -12228310427060),(15, 7710643531965)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1585665192525,0,11230492211325,[(15, 19815384388020)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,43536486132,0,1977719972967,[(47, 9252772238358),(31, 23778461265624)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,7006737692970,0,47256195103772,[(11, -6666680887828)],[75,79,95,111,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7215412292086,0,48299568099352,[(75, -1043372995580),(15, -8333351109785)],[79,95,111,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,5676058860477,0,41487170955693,[(79, 9236120589654),(31, -10016672980446)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,3252335414482,0,24521106833728,[(79, 23778461265624),(47, -10000021331742)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,1712981982873,0,13745632812465,[(111, 10775474021263),(95, 27741538143228),(63, -11686118477187)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨18,1520054097169,0,14757245798986,[(21, 167107797924)],[149,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1519174328843,0,14752846957356,[(149, 4398841630),(23, 208884747405)],[151,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,3964836414255,0,29426819469828,[(151, -14673972512472),(31, 250661696886)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1759536651,0,1685281326600,[(159, 27741538143228),(63, 292438646367)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5634281910996,0,46745460321360,[(159, -11686118477187),(95, 292438646367)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1671205033392,0,15040845300528,[(223, 31704615020832),(191, -13355563973928),(127, 334215595848)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4004853827085,0,32080607566161,[(95, 11698435233744)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,41776949481,0,375992545329,[(351, 31704615020832),(127, 13369640267136)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,3963076877604,0,35667691898436,[(351, 334215595848),(223, 13369640267136)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 35667691898436),(383, 375992545329),(255, 15040845300528)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(27, 204, 459270609180494),(26, 46, -1279840703965190),(25, 58, 25865270756127),(24, 16, -435909774536767),(23, 100, -1453359882620381),(22, 30, -1250367586976071),(21, 28, -187188323764772),(20, 14, -468356208360654),(19, 5, -111982096555651),(18, 1, -23316374387036),(17, 42, -607023686260130),(16, 12, -282195797391197),(15, 16, -623084738276671),(14, 7, -312327321065618),(13, 2, -83179299059196),(12, 14, -111307790458448),(11, 5, -86317598526237),(10, 9, -285260204514617),(9, 4, -89505659999865),(8, 1, -23483482184960),(7, 5, -185394520466337),(6, 2, -69845937283540),(5, 3, -84531241364925),(4, 1, -28109868304139),(3, 2, -55800627873394),(2, 1, -27902073473349),(1, 1, -27902073473349),(0, 1, -27902953241675)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,46,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,14,[]⟩,⟨15,13,[]⟩,⟨21,28,[]⟩]
def batchB006 : List Choice := [⟨23,16,[]⟩,⟨31,6,[]⟩,⟨47,15,[]⟩,⟨63,10,[1,7]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,4,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R09168

namespace NOTTKernel.R09168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,21,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09168
