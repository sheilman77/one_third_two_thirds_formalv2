import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,47],5)
def packet : Insertion.Rows.Replay.Packet := ⟨6126120000000000,61269196301968735080,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,11,39,90],[[668544901137709596000000,0,3,4],[2699049861356736888000000,0,4,5],[20350077296161813200000000,1,7],[2555124418319080608000000,23],[9995377453261200000000,1,0],[9995377453261200000000,1,1],[9995377453261200000000,1,2],[9995377453261200000000,1,3],[9995377453261200000000,1,4],[9995377453261200000000,1,5],[9995377453261200000000,1,6],[1,33,11,0,76653732549572418240000000000],[1,34,11,1,25551244183190806080000000000],[1,33,13,1,102204976732763224320000000000],[1,34,13,0,51102488366381612160000000000],[1,33,15,1,25551244183190806080000000000],[1,34,15,0,3193905522898850760000000000],[1,33,31,1,25551244183190806080000000000],[1,34,31,0,2322840380290073280000000000],[1,33,47,1,25551244183190806080000000000],[1,34,47,0,2322840380290073280000000000],[1,33,63,1,51102488366381612160000000000],[1,34,63,0,1825088870227914720000000000],[1,33,95,1,25551244183190806080000000000],[1,34,95,0,1825088870227914720000000000],[1,33,127,1,76653732549572418240000000000],[1,34,127,0,1503014363717106240000000000],[1,33,175,1,25551244183190806080000000000],[1,34,175,0,2322840380290073280000000000],[1,33,191,1,76653732549572418240000000000],[1,34,191,0,1965480321783908160000000000],[1,33,255,1,153307465099144836480000000000],[1,34,255,0,1703416278879387072000000000]]⟩
def wire : List Int := (([8,5,-4954350413921,23,0,0,0,333327537468,0,0,1,1,0,333164377467,0,1,0,163160001,2,1,0,333164377467,0,1,0,163160001,3,2,0,333001217466,0,2,2,326320002,1,326320002,5,2,1,333001217466,0,1,1,326320002,7,3,1,332838057465] ++ [0,2,5,489480003,3,489480003,9,2,1,333001217466,0,1,1,326320002,11,3,1,332838057465,-4170869030184,2,9,489480003,3,489480003,13,3,1,332838057465,8341738060368,2,9,489480003,5,489480003,15,4,1,332674897464,521358628773,3,13,652640004,11,652640004,7,652640004,23,4]) ++ ([1,332674897464,0,1,7,1091954966987,31,5,1,332511737463,379169911834,2,23,815800005,15,815800005,39,4,1,332674897464,0,1,7,4406459025378,47,5,1,332511737463,379169911834,2,39,815800005,15,4406622185379,55,5,1,332511737463,0,2,39,1092118126988,23,815800005,63,6,1,332348577462] ++ ([297919216441,3,55,978960006,47,978960006,31,978960006,87,5,1,332511737463,0,1,23,815800005,95,6,1,332348577462,297919216441,2,87,978960006,31,978960006,119,6,1,332348577462,0,2,87,978960006,55,978960006,127,7,1,332185417461,245345237069,3,119,1142120007,95,1142120007,63,1142120007] ++ [175,6,1,326320002,379169911834,1,47,1993112504766,191,7,1,163160001,320836079244,2,175,1142120007,63,2325297922227,255,8,1,0,278057935345,2,191,1305280008,127,2657483339688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255],23,255,-4954350413921,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,333327537468,0,2330029562256,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] [⟨1,333164377467,0,2329866402255,[(0, 163160001)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,333164377467,0,2329866402255,[(0, 163160001)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,333001217466,0,2329540082253,[(2, 326320002),(1, 326320002)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,333001217466,0,2329540082253,[(1, 326320002)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,332838057465,0,2329050602250,[(5, 489480003),(3, 489480003)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,333001217466,0,2329540082253,[(1, 326320002)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,332838057465,-4170869030184,2329050602250,[(9, 489480003),(3, 489480003)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,332838057465,8341738060368,2329050602250,[(9, 489480003),(5, 489480003)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,332674897464,521358628773,2328397962246,[(13, 652640004),(11, 652640004),(7, 652640004)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,332674897464,0,2328397962246,[(7, 1091954966987)],[23,31,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,332511737463,379169911834,2327582162241,[(23, 815800005),(15, 815800005)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,332674897464,0,1996375704786,[(7, 4406459025378)],[39,47,55,63,119,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,332511737463,379169911834,1995559904781,[(39, 815800005),(15, 4406622185379)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,332511737463,0,2327582162241,[(39, 1092118126988),(23, 815800005)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,332348577462,297919216441,2326603202235,[(55, 978960006),(47, 978960006),(31, 978960006)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,332511737463,0,2659604419701,[(23, 815800005)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,332348577462,297919216441,2658625459695,[(87, 978960006),(31, 978960006)],[95,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,332348577462,0,2658625459695,[(87, 978960006),(55, 978960006)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,332185417461,245345237069,2657483339688,[(119, 1142120007),(95, 1142120007),(63, 1142120007)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,326320002,379169911834,2447400015,[(47, 1993112504766)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,163160001,320836079244,1305280008,[(175, 1142120007),(63, 2325297922227)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,278057935345,0,[(191, 1305280008),(127, 2657483339688)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(22, 90, 23174072805747),(21, 39, 26427823700406),(20, 11, 20088043668748),(19, 51, -138836307139074),(18, 9, -21519176386131),(17, 14, -58594253762528),(16, 3, -11581802060769),(15, 28, -58781125110769),(14, 6, -9946184965416),(13, 11, -1836193883678),(12, 3, -1640737285611),(11, 11, -47026157141843),(10, 3, -11584249460784),(9, 8, -35450881481104),(8, 2, 6776733212906),(7, 3, -27372721452297),(6, 1, -4953860933918),(5, 3, -14860114361745),(4, 1, -4953860933918),(3, 2, -9907721867836),(2, 1, -4954187253920),(1, 1, -4954187253920),(0, 1, -4954350413921)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,29,[]⟩,⟨7,22,[]⟩,⟨9,35,[]⟩]
def batchB003 : List Choice := [⟨11,93,[1,2,23,24,25,36,49,50,51,63,76,77,78,90]⟩]
def batchB004 : List Choice := [⟨13,4,[]⟩,⟨15,9,[]⟩,⟨23,17,[1,8]⟩,⟨31,7,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R01762

namespace NOTTKernel.R01762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,47],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01762
