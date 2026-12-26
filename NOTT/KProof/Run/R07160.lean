import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002460494412,[],[[646785966163700000,0,4,5],[117894071964500000,0,6,7],[8474591477560000,7,0,1],[6582813232060000,7,7,8],[42372957387800000000,26,8,20,177],[2733882680000000,1,0],[2733882680000000,1,1],[2733882680000000,1,2],[2733882680000000,1,3],[2733882680000000,1,4],[2733882680000000,1,5],[2733882680000000,1,6],[2733882680000000,1,7],[2733882680000000,1,8]]⟩
def wire : List Int := (([9,1,-9565762061437,23,0,0,0,1060555613341,0,0,1,1,1,2187106143,0,1,0,1058368507198,2,1,1,1907741372829,0,1,0,-847185759488,3,2,1,849372865631,0,2,2,2116737014396,1,-1694371518976,5,2,1,1913717875,0,1,1,546776536,7,3,1,849099477363] ++ [0,2,5,-2541557278464,3,820164804,11,3,1,849099477363,0,1,3,820164804,15,4,1,848826089095,0,2,11,1093553072,7,1093553072,21,3,1,1640329607,0,1,5,820164804,23,4,1,848826089095,0,2,21,-3388743037952,7,1093553072,31,5,1,848552700827,0,2]) ++ ([23,1366941340,15,1366941340,47,5,1,848552700827,0,1,15,6469226602977,63,6,1,1011895135442,0,2,47,-980054607690,31,-980054607690,79,5,1,848552700827,0,1,15,1366941340,95,6,1,848279312559,0,2,79,1640329608,31,1640329608,111,6,1,848279312559,0,2,79,6469499991245] ++ ([47,1640329608,127,7,1,1011621747174,0,3,111,-1143397042305,95,-1143397042305,63,1913717876,191,7,1,189724601086,0,1,63,6934134460137,255,8,1,189451212818,0,2,191,2187106144,127,6577364274848,319,7,1,822443922624,0,1,63,1326158489726,383,8,1,822170534356,0,2,319,2187106144] ++ [127,1515609702544,447,8,1,273388268,0,2,319,7756304994493,191,1515609702544,511,9,1,0,0,3,447,2460494412,383,7399534809204,255,1705060915362])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,319,383,447,511],23,511,-9565762061437,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1060555613341,0,4813027829439,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] [⟨1,2187106143,0,3754659322241,[(0, 1058368507198)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1907741372829,0,9260686151125,[(0, -847185759488)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] (HAppend.hAppend [⟨3,849372865631,0,7143949136729,[(2, 2116737014396),(1, -1694371518976)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1913717875,0,3754112545705,[(1, 546776536)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,849099477363,0,7143128971925,[(5, -2541557278464),(3, 820164804)],[7,15,23,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,849099477363,0,7143128971925,[(3, 820164804)],[11,15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,848826089095,0,7142035418853,[(11, 1093553072),(7, 1093553072)],[15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1640329607,0,3753292380901,[(5, 820164804)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,848826089095,0,7142035418853,[(21, -3388743037952),(7, 1093553072)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,848552700827,0,7140668477513,[(23, 1366941340),(15, 1366941340)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,848552700827,0,7140668477513,[(15, 6469226602977)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1011895135442,0,8284338908086,[(47, -980054607690),(31, -980054607690)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,848552700827,0,7140668477513,[(15, 1366941340)],[79,95,111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,848279312559,0,7139028147905,[(79, 1640329608),(31, 1640329608)],[95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,848279312559,0,7139028147905,[(79, 6469499991245),(47, 1640329608)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1011621747174,0,8282425190210,[(111, -1143397042305),(95, -1143397042305),(63, 1913717876)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,189724601086,0,1518070196956,[(63, 6934134460137)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,189451212818,0,1705060915362,[(191, 2187106144),(127, 6577364274848)],[255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,822443922624,0,7401721915348,[(63, 1326158489726)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,822170534356,0,7399534809204,[(319, 2187106144),(127, 1515609702544)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,273388268,0,2460494412,[(319, 7756304994493),(191, 1515609702544)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 2460494412),(383, 7399534809204),(255, 1705060915362)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(22, 132, 36493247567336),(21, 28, 7711362254978),(20, 52, -357792161770958),(19, 14, -100303553544647),(18, 52, -86933824437652),(17, 14, -21791889958893),(16, 38, -315112396408999),(15, 10, -31362545456308),(14, 14, -137465341586824),(13, 5, -48028772684379),(12, 14, -118869772400811),(11, 5, -15689474376194),(10, 9, -89459533516957),(9, 4, -41436228597938),(8, 1, -8506026612899),(7, 5, -48035607391079),(6, 2, -18496335550136),(5, 3, -29544739606303),(4, 1, -8506846777703),(3, 2, -18497975879744),(2, 1, -10412947820925),(1, 1, -8507393554239),(0, 1, -9565762061437)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[]⟩,⟨2,15,[]⟩]
def batchB002 : List Choice := [⟨3,31,[]⟩,⟨5,34,[]⟩,⟨7,16,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB007 : List Choice := [⟨21,20,[18]⟩,⟨23,7,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R07160

namespace NOTTKernel.R07160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07160
