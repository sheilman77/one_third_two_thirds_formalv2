import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,13,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002611175432,[],[[732173741233600000,0,2,3],[122543606164800000,0,4,5],[106877169865000000,0,5,6],[3843812242950000000,1,7],[3263969290000000,1,0],[3263969290000000,1,1],[3263969290000000,1,2],[3263969290000000,1,3],[3263969290000000,1,4],[3263969290000000,1,5],[3263969290000000,1,6]]⟩
def wire : List Int := (([8,2,-6818895586288,25,0,0,0,386666002798,0,0,1,1,0,386339605869,0,1,0,326396929,2,1,1,386339605869,0,1,0,326396929,3,2,1,386013208940,0,2,2,652793858,1,652793858,5,2,1,386013208940,0,1,1,652793858,7,3,1,385686812011] ++ ([0,2,5,979190787,3,979190787,9,2,1,386013208940,0,1,1,7322390206194,11,3,1,385686812011,0,2,9,979190787,3,7322716603123,13,3,1,385686812011,0,2,9,979190787,5,979190787,15,4,1,385360415082,0,3,13,1305587716,11,1305587716,7,1305587716,19,3] ++ [1,385686812011,0,1,3,979190787,23,4,1,385360415082,0,2,19,1305587716,7,1305587716,27,4,1,385360415082,0,2,19,7323043000052,11,1305587716,31,5,1,385034018153,0,3,27,1631984645,23,1631984645,15,1631984645,39,4,1,385360415082,0,1,7,1226741649364,47,5])) ++ ([1,385034018153,0,2,39,1631984645,15,1227068046293,55,5,1,385034018153,0,2,39,1631984645,23,1631984645,63,6,1,384707621224,0,3,55,1958381574,47,1958381574,31,1958381574,77,4,1,385360415082,0,1,13,1070077286366,79,5,1,385034018153,0,2,77,1631984645,15,1070403683295] ++ ([95,6,1,384707621224,0,2,79,1958381574,31,1070730080224,111,6,1,384707621224,0,2,79,1227394443222,47,1958381574,127,7,1,384381224295,0,3,111,2284778503,95,2284778503,63,2284778503,239,7,1,326396929,0,1,111,2690668570065,255,8,1,0,0,2,239,2611175432] ++ [127,3075049794360])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,239,255],25,255,-6818895586288,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,386666002798,0,3084188908372,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,239,255]⟩] [⟨1,386339605869,0,3083862511443,[(0, 326396929)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,386339605869,0,3083862511443,[(0, 326396929)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,386013208940,0,3083209717585,[(2, 652793858),(1, 652793858)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,386013208940,0,3083209717585,[(1, 652793858)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,385686812011,0,3082230526798,[(5, 979190787),(3, 979190787)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,386013208940,0,3083209717585,[(1, 7322390206194)],[9,11,13,15,27,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,385686812011,0,3082230526798,[(9, 979190787),(3, 7322716603123)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,385686812011,0,3082230526798,[(9, 979190787),(5, 979190787)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,385360415082,0,3080924939082,[(13, 1305587716),(11, 1305587716),(7, 1305587716)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,385686812011,0,3082230526798,[(3, 979190787)],[19,23,27,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,385360415082,0,3080924939082,[(19, 1305587716),(7, 1305587716)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,385360415082,0,3080924939082,[(19, 7323043000052),(11, 1305587716)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,385034018153,0,3079292954437,[(27, 1631984645),(23, 1631984645),(15, 1631984645)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,385360415082,0,2696870111716,[(7, 1226741649364)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,385034018153,0,2695238127071,[(39, 1631984645),(15, 1227068046293)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,385034018153,0,3079292954437,[(39, 1631984645),(23, 1631984645)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,384707621224,0,3077334572863,[(55, 1958381574),(47, 1958381574),(31, 1958381574)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,385360415082,0,3080924939082,[(13, 1070077286366)],[77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,385034018153,0,3079292954437,[(77, 1631984645),(15, 1070403683295)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,384707621224,0,3077334572863,[(79, 1958381574),(31, 1070730080224)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,384707621224,0,2693279745497,[(79, 1227394443222),(47, 1958381574)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,384381224295,0,3075049794360,[(111, 2284778503),(95, 2284778503),(63, 2284778503)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,326396929,0,2611175432,[(111, 2690668570065)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 2611175432),(127, 3075049794360)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(24, 107, 41724878630910),(23, 21, 15768684697138),(22, 86, -238552923065260),(21, 21, -40735355274227),(20, 28, -58307223686908),(19, 10, -20843592275350),(18, 2, -4171982424360),(17, 37, -139706835055383),(16, 8, -50835688873880),(15, 11, -32187249628411),(14, 3, -16770586666050),(13, 18, -56756356671330),(12, 5, 2530528976690),(11, 5, -34078158084990),(10, 2, -13633874409428),(9, 8, -25238103286640),(8, 2, -6312136997092),(7, 3, 1514400622866),(6, 1, 503821016835),(5, 3, -20450811614142),(4, 1, -6817916395501),(3, 2, -13635832791002),(2, 1, -6818569189359),(1, 1, -6818569189359),(0, 1, -6818895586288)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,90,[]⟩]
def batchB001 : List Choice := [⟨3,54,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,18,[]⟩,⟨23,10,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩,⟨39,10,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02756

namespace NOTTKernel.R02756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,13,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02756
