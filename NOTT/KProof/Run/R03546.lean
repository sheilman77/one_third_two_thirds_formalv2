import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003827705088,[],[[819787119439400000,0,1,2],[60382300363300000,0,5,6],[5258575959190000,7,6,7],[672448206054000000,27,8688],[4784631360000000,1,0],[4784631360000000,1,1],[4784631360000000,1,2],[4784631360000000,1,3],[4784631360000000,1,4],[4784631360000000,1,5],[4784631360000000,1,6],[4784631360000000,1,7]]⟩
def wire : List Int := (([8,6,-8626596271818,24,0,0,0,676275911141,-4034689236324,0,1,1,0,675797448005,-4034689236324,1,0,478463136,2,1,1,675797448005,0,1,0,478463136,3,2,1,675318984869,0,2,2,956926272,1,956926272,5,2,1,675318984869,-4034689236324,1,1,8198828120666,7,3,1,674840521733] ++ [0,2,5,1435389408,3,1435389408,9,2,1,675318984869,-4034689236324,1,1,956926272,11,3,1,674840521733,0,2,9,1435389408,3,1435389408,13,3,1,674840521733,-4034689236324,2,9,8199306583802,5,1435389408,15,4,1,674362058597,0,3,13,1913852544,11,1913852544,7,1913852544,21,3]) ++ ([1,674840521733,-4034689236324,1,5,1435389408,23,4,1,674362058597,0,2,21,1913852544,7,1913852544,29,4,1,674362058597,-4034689236324,2,21,1913852544,13,1913852544,31,5,1,804585500927,0,3,29,-651117211650,23,-651117211650,15,-651117211650,39,4,1,674362058597,0,1,7,1913852544,47,5] ++ ([1,673883595461,0,2,39,2392315680,15,2392315680,55,5,1,673883595461,0,2,39,2392315680,23,2392315680,63,6,1,804107037791,0,3,55,-781340653980,47,-781340653980,31,2870778816,95,6,1,147547536407,0,1,31,4546050790753,127,7,1,147069073271,0,2,95,3349241952,63,4599265751640] ++ [159,6,1,657516427656,0,1,31,882414439626,191,7,1,657037964520,0,2,159,3349241952,63,1029483512897,223,7,1,478463136,0,2,159,5203088755273,95,1029483512897,255,8,1,0,0,3,223,3827705088,191,5256303716160,127,1176552586168])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,159,191,223,255],24,255,-8626596271818,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,676275911141,-4034689236324,4933029428448,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,159,191,223,255]⟩] [⟨1,675797448005,-4034689236324,4932550965312,[(0, 478463136)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,675797448005,0,4932550965312,[(0, 478463136)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨3,675318984869,0,4931594039040,[(2, 956926272),(1, 956926272)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,675318984869,-4034689236324,4931594039040,[(1, 8198828120666)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,674840521733,0,4930158649632,[(5, 1435389408),(3, 1435389408)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,675318984869,-4034689236324,4931594039040,[(1, 956926272)],[9,11,13,15,29,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,674840521733,0,4930158649632,[(9, 1435389408),(3, 1435389408)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,674840521733,-4034689236324,4930158649632,[(9, 8199306583802),(5, 1435389408)],[13,15,29,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,674362058597,0,4928244797088,[(13, 1913852544),(11, 1913852544),(7, 1913852544)],[15,31,47,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,674840521733,-4034689236324,4930158649632,[(5, 1435389408)],[21,23,29,31,55,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,674362058597,0,4928244797088,[(21, 1913852544),(7, 1913852544)],[23,31,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,674362058597,-4034689236324,4928244797088,[(21, 1913852544),(13, 1913852544)],[29,31,63,95,127,159,191,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,804585500927,0,5579362008738,[(29, -651117211650),(23, -651117211650),(15, -651117211650)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,674362058597,0,4996869999508,[(7, 1913852544)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,673883595461,0,4994477683828,[(39, 2392315680),(15, 2392315680)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,673883595461,0,4994477683828,[(39, 2392315680),(23, 2392315680)],[55,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,804107037791,0,5775818337808,[(55, -781340653980),(47, -781340653980),(31, 2870778816)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,147547536407,0,1033311217985,[(31, 4546050790753)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,147069073271,0,1176552586168,[(95, 3349241952),(63, 4599265751640)],[127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,657516427656,0,5206916460361,[(31, 882414439626)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,657037964520,0,5256303716160,[(159, 3349241952),(63, 1029483512897)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,478463136,0,3827705088,[(159, 5203088755273),(95, 1029483512897)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 3827705088),(191, 5256303716160),(127, 1176552586168)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(23, 126, 86446859078485),(22, 30, 27893636025299),(21, 48, -211548034878311),(20, 15, -60274746632078),(19, 48, -38790675732887),(18, 15, -5320201365173),(17, 33, -185296482801114),(16, 7, -35742321690264),(15, 11, -62022127794982),(14, 3, -17667563726980),(13, 15, -73510963226468),(12, 3, -13375889047164),(11, 4, -18091504173044),(10, 1, -4460543534932),(9, 8, -44380879540482),(8, 2, -8921087069864),(7, 3, -25871176479006),(6, 1, -12659850118734),(5, 3, -17673305284612),(4, 1, -4461978924340),(3, 2, -17250321764820),(2, 1, -8626117808682),(1, 1, -12660807045006),(0, 1, -12661285508142)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[1,32,34,51]⟩,⟨3,17,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩]
def batchB004 : List Choice := [⟨9,11,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03546

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03546

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03546

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03546

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03546

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03546

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03546

namespace NOTTKernel.R03546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03546
