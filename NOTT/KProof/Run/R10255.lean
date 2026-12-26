import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046823332257,[],[[15439580290450000,7,5,6],[1543958029045000000000,5,6,8],[3456041970955000,13,4,6,7],[17280209854775000000,32,8,200,1849,9245,3],[52025924730000000,1,0],[52025924730000000,1,1],[52025924730000000,1,2],[52025924730000000,1,3],[52025924730000000,1,4],[52025924730000000,1,5],[52025924730000000,1,6],[52025924730000000,1,7],[52025924730000000,1,8]]⟩
def wire : List Int := (([9,7,-27018419933739,31,0,0,0,3502865303211,0,0,1,1,0,3497662710738,0,1,0,5202592473,2,1,0,3497662710738,0,1,0,5202592473,3,2,1,3492460118265,0,2,2,10405184946,1,10405184946,5,2,1,3492460118265,0,1,1,10405184946,7,3,1,3487257525792] ++ ([0,2,5,15607777419,3,15607777419,15,4,1,5409763730484,0,1,7,-7690024818768,23,4,1,26012962364,0,1,7,13844978253712,31,5,1,1948519167056,0,2,23,-9612531023460,15,17306222817140,47,5,1,3476852340847,0,1,15,9664556948185,63,6,1,15607777419,0,2,47,20767467380568] ++ [31,11597468337822,79,5,1,7316645079921,0,1,15,-9534406747185,95,6,1,3855400516493,0,2,79,20767467380568,31,-11441288096622,111,6,1,5383733690284,0,2,79,11597468337822,47,-11441288096622,127,7,1,1922489126856,0,3,111,24228711943996,95,13530379727459,63,-13348169446059,143,5,1,5404561138011,0,1])) ++ (([15,26012962365,159,6,1,1943316574583,0,2,143,20767467380568,31,31215554838,175,6,1,3471649748374,0,2,143,11597468337822,47,31215554838,191,7,1,10405184946,0,3,175,24228711943996,159,13530379727459,63,36418147311,207,6,1,7311442487448,0,2,143,-11441288096622,79,31215554838,223,7,1,3850197924020] ++ [0,3,207,24228711943996,159,-13348169446059,95,36418147311,239,7,1,5378531097811,0,3,207,13530379727459,175,-13348169446059,111,36418147311,255,8,1,1917286534383,0,4,239,27689956507424,223,15463291117096,191,-15255050795496,127,41620739784,335,6,1,5399358545538,0,1,79,11503719206298,351,7,1,1938113982110,0,2]) ++ ([335,24228711943996,95,13421005740681,367,7,1,3466447155901,0,2,335,13530379727459,111,13421005740681,383,8,1,5202592473,0,3,367,27689956507424,351,15463291117096,127,15338292275064,463,7,1,5394155953065,0,2,335,36418147311,207,13421005740681,479,8,1,1932911389637,0,3,463,27689956507424,351,41620739784,223,15338292275064] ++ [495,8,1,3461244563428,0,3,463,15463291117096,367,41620739784,239,15338292275064,511,9,1,0,0,4,495,31151201070852,479,17396202506733,383,46823332257,255,17255578809447])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511],31,511,-27018419933739,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3502865303211,0,17898077284174,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511]⟩] (HAppend.hAppend [⟨1,3497662710738,0,17892874691701,[(0, 5202592473)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511]⟩] [⟨2,3497662710738,0,17892874691701,[(0, 5202592473)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3492460118265,0,17882469506755,[(2, 10405184946),(1, 10405184946)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3492460118265,0,17882469506755,[(1, 10405184946)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3487257525792,0,17866861729336,[(5, 15607777419),(3, 15607777419)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5409763730484,0,30940637316224,[(7, -7690024818768)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,26012962364,0,4021883475624,[(7, 13844978253712)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1948519167056,0,13634414499084,[(23, -9612531023460),(15, 17306222817140)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3476852340847,0,22804413541830,[(15, 9664556948185)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,15607777419,0,2036946161262,[(47, 20767467380568),(31, 11597468337822)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,7316645079921,0,49682962715348,[(15, -9534406747185)],[79,95,111,127,207,223,239,255,335,351,367,383,463,479,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3855400516493,0,28915495334780,[(79, 20767467380568),(31, -11441288096622)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5383733690284,0,39613827551317,[(79, 11597468337822),(47, -11441288096622)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,1922489126856,0,15385115607321,[(111, 24228711943996),(95, 13530379727459),(63, -13348169446059)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,5404561138011,0,36298375121978,[(15, 26012962365)],[143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1943316574583,0,15530907741410,[(143, 20767467380568),(31, 31215554838)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,3471649748374,0,26229239957947,[(143, 11597468337822),(47, 31215554838)],[175,191,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,10405184946,0,2000528013951,[(175, 24228711943996),(159, 13530379727459),(63, 36418147311)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7311442487448,0,56947581870539,[(143, -11441288096622),(79, 31215554838)],[207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3850197924020,0,32718869926543,[(207, 24228711943996),(159, -13348169446059),(95, 36418147311)],[223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5378531097811,0,44945535316871,[(207, 13530379727459),(175, -13348169446059),(111, 36418147311)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,1917286534383,0,17255578809447,[(239, 27689956507424),(223, 15463291117096),(191, -15255050795496),(127, 41620739784)],[255,511]⟩] (List.replicate 79 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5399358545538,0,39738826393349,[(79, 11503719206298)],[335,351,367,383,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1938113982110,0,15510114449353,[(335, 24228711943996),(95, 13421005740681)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3466447155901,0,27736779839681,[(335, 13530379727459),(111, 13421005740681)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5202592473,0,46823332257,[(367, 27689956507424),(351, 15463291117096),(127, 15338292275064)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨27,5394155953065,0,45086159014157,[(335, 36418147311),(207, 13421005740681)],[463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1932911389637,0,17396202506733,[(463, 27689956507424),(351, 41620739784),(223, 15338292275064)],[479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3461244563428,0,31151201070852,[(463, 15463291117096),(367, 41620739784),(239, 15338292275064)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(495, 31151201070852),(479, 17396202506733),(383, 46823332257),(255, 17255578809447)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,335,351,367,383,463,479,495]⟩
def initial : Sparse.Cells := [(30, 216, 1084405218185376),(29, 36, -677701729510380),(28, 45, -500936283900810),(27, 9, -288307235495475),(26, 45, 71593228856898),(25, 9, -184210960448619),(24, 12, -164006087577675),(23, 3, -98123750215668),(22, 90, -1267931491415784),(21, 18, -620817001229358),(20, 24, -666451032873420),(19, 6, -270818774165826),(18, 24, -102001500229542),(17, 6, -144105613776384),(16, 9, -161841243822714),(15, 3, -103953648705912),(14, 24, -383077839690312),(13, 6, -207204383859414),(12, 9, -259357524860124),(11, 3, -132634907834562),(10, 9, -63528095167350),(9, 3, -75038016748452),(8, 6, -120377290587534),(7, 3, -39426678375567),(6, 3, -104031687593007),(5, 3, -80961613136703),(4, 1, -27002812156320),(3, 2, -54005624312640),(2, 1, -27013217341266),(1, 1, -27013217341266),(0, 1, -27018419933739)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,27,[]⟩,⟨7,23,[]⟩,⟨15,10,[]⟩]
def batchB004 : List Choice := [⟨23,40,[29]⟩,⟨31,14,[]⟩,⟨47,6,[]⟩,⟨63,5,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,2,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10255

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10255

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10255

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10255

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10255

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10255

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10255

namespace NOTTKernel.R10255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10255
