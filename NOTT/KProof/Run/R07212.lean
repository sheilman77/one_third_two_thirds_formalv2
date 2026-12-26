import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003655151776,[],[[690000608372200000,0,3,4],[83881330369600000,0,5,6],[120143207287000000,0,6,7],[3488019235750000,7,6,7],[35547330806850000000,25,7,20,173],[4568939720000000,1,0],[4568939720000000,1,1],[4568939720000000,1,2],[4568939720000000,1,3],[4568939720000000,1,4],[4568939720000000,1,5],[4568939720000000,1,6],[4568939720000000,1,7]]⟩
def wire : List Int := (([8,1,-9038265980456,23,0,0,0,714601767912,0,0,1,1,1,714144873940,0,1,0,456893972,2,1,1,714144873940,0,1,0,456893972,3,2,1,713687979968,0,2,2,913787944,1,913787944,5,2,1,713687979968,0,1,1,913787944,7,3,1,713231085996] ++ [0,2,5,1370681916,3,1370681916,11,3,1,713231085996,0,1,3,1370681916,15,4,1,712774192024,0,2,11,1827575888,7,1827575888,21,3,1,799925804101,0,1,5,6641292611323,23,4,1,799468910129,0,2,21,1827575888,7,6555054787190,31,5,1,799012016157,0,2]) ++ ([23,2284469860,15,-431189120665,47,5,1,712317298052,0,1,15,2284469860,63,6,1,798555122185,0,2,47,-517426944798,31,2741363832,87,5,1,363515374478,0,1,23,3018580981951,95,6,1,363058480506,0,2,87,2741363832,31,3454534517602,127,7,1,362601586534,0,2,95,3198257804] ++ ([63,3051674749557,149,4,1,437324217567,0,1,21,2651838419006,151,5,1,436867323595,0,2,149,2284469860,23,3014440005540,159,6,1,436410429623,0,2,151,2741363832,31,3377041592074,191,7,1,435953535651,0,2,159,3198257804,63,3739643178608,215,6,1,913787944,0,2,151,3454534517602] ++ [87,2175609519204,223,7,1,456893972,0,3,215,3198257804,159,3890488053253,95,2538211105738,255,8,1,0,0,3,223,3655151776,191,3487628285208,127,2900812692272])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,149,151,159,191,215,223,255],23,255,-9038265980456,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,714601767912,0,5441913906611,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,149,151,159,191,215,223,255]⟩] [⟨1,714144873940,0,5441457012639,[(0, 456893972)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,149,151,159,191,215,223,255]⟩]) (HAppend.hAppend [⟨2,714144873940,0,5441457012639,[(0, 456893972)],[2,3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨3,713687979968,0,5440543224695,[(2, 913787944),(1, 913787944)],[3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,713687979968,0,5440543224695,[(1, 913787944)],[5,7,15,21,23,31,47,63,87,95,127,149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,713231085996,0,5439172542779,[(5, 1370681916),(3, 1370681916)],[7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,713231085996,0,5439172542779,[(3, 1370681916)],[11,15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,712774192024,0,5437344966891,[(11, 1827575888),(7, 1827575888)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,799925804101,0,5202871486623,[(5, 6641292611323)],[21,23,31,63,87,95,127,149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,799468910129,0,5201043910735,[(21, 1827575888),(7, 6555054787190)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,799012016157,0,5955228805661,[(23, 2284469860),(15, -431189120665)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,712317298052,0,5435060497031,[(15, 2284469860)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,798555122185,0,5952487441829,[(47, -517426944798),(31, 2741363832)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,363515374478,0,2182462928784,[(23, 3018580981951)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,363058480506,0,2541866257514,[(87, 2741363832),(31, 3454534517602)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,362601586534,0,2900812692272,[(95, 3198257804),(63, 3051674749557)],[127,255]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨16,437324217567,0,3463672397042,[(21, 2651838419006)],[149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,436867323595,0,3461387927182,[(149, 2284469860),(23, 3014440005540)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,436410429623,0,3490826543012,[(151, 2741363832),(31, 3377041592074)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,435953535651,0,3487628285208,[(159, 3198257804),(63, 3739643178608)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,913787944,0,6853409580,[(151, 3454534517602),(87, 2175609519204)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,456893972,0,3655151776,[(215, 3198257804),(159, 3890488053253),(95, 2538211105738)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 3655151776),(191, 3487628285208),(127, 2900812692272)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,149,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(22, 91, 83575899810577),(21, 36, 70115844217080),(20, 9, 30695345617177),(19, 28, -76732523476502),(18, 14, -24262300755192),(17, 5, 2481095624178),(16, 1, 256235731789),(15, 27, -85914541071105),(14, 13, -23809562085277),(13, 4, 2239139328173),(12, 14, -104870002831078),(11, 5, -45157062854380),(10, 9, -57150477527196),(9, 4, -9835184599631),(8, 1, -2395602687217),(7, 5, -45168485203680),(6, 2, -18071049233248),(5, 3, -27106573849872),(4, 1, -9036895298540),(3, 2, -18073790597080),(2, 1, -9037809086484),(1, 1, -9037809086484),(0, 1, -9038265980456)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,39,[]⟩,⟨2,41,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,28,[1,11,27]⟩]
def batchB006 : List Choice := [⟨15,16,[15]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,7,[6]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R07212

namespace NOTTKernel.R07212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07212
