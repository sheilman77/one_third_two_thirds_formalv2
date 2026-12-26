import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004428648423,[],[[889477149443500000,0,4,5],[35564217057700000,0,6,7],[749586334987000000,27,8688],[5535810530000000,1,0],[5535810530000000,1,1],[5535810530000000,1,2],[5535810530000000,1,3],[5535810530000000,1,4],[5535810530000000,1,5],[5535810530000000,1,6],[5535810530000000,1,7]]⟩
def wire : List Int := (([8,6,-9625221008151,25,0,0,0,754014983411,-4497518009922,0,1,1,0,753461402358,-4497518009922,1,0,553581053,2,1,1,753461402358,0,1,0,553581053,3,2,1,752907821305,0,2,2,1107162106,1,1107162106,5,2,1,752907821305,-4497518009922,1,1,1107162106,7,3,1,752354240252] ++ ([0,2,5,1660743159,3,1660743159,9,2,1,752907821305,-4497518009922,1,1,1107162106,11,3,1,752354240252,0,2,9,1660743159,3,1660743159,13,3,1,752354240252,-4497518009922,2,9,1660743159,5,1660743159,15,4,1,751800659199,0,3,13,2214324212,11,2214324212,7,2214324212,23,4] ++ [1,751800659199,0,1,7,2214324212,31,5,1,751247078146,0,2,23,2767905265,15,2767905265,39,4,1,751800659199,0,1,7,8896985818647,47,5,1,751247078146,0,2,39,2767905265,15,8897539399700,55,5,1,751247078146,0,2,39,2767905265,23,2767905265,63,6,1,750693497093])) ++ ([0,3,55,3321486318,47,3321486318,31,3321486318,75,4,1,751800659199,0,1,11,2214324212,79,5,1,751247078146,0,2,75,2767905265,15,2767905265,95,6,1,750693497093,0,2,79,3321486318,31,3321486318,111,6,1,750693497093,0,2,79,8898092980753,47,3321486318,127,7] ++ ([1,750139916040,0,3,111,3875067371,95,3875067371,63,3875067371,175,6,1,1107162106,0,1,47,4856481666817,191,7,1,553581053,0,2,175,3875067371,63,5606621582857,239,7,1,553581053,0,2,175,3875067371,111,5250979412280,255,8,1,0,0,3,239,4428648424,191,4428648424] ++ [127,6001119328320])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255],25,255,-9625221008151,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,754014983411,-4497518009922,5622675433394,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] [⟨1,753461402358,-4497518009922,5622121852341,[(0, 553581053)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,753461402358,0,5622121852341,[(0, 553581053)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,752907821305,0,5621014690235,[(2, 1107162106),(1, 1107162106)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,752907821305,-4497518009922,5621014690235,[(1, 1107162106)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,752354240252,0,5619353947076,[(5, 1660743159),(3, 1660743159)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,752907821305,-4497518009922,5621014690235,[(1, 1107162106)],[9,11,13,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,752354240252,0,5619353947076,[(9, 1660743159),(3, 1660743159)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,752354240252,-4497518009922,5619353947076,[(9, 1660743159),(5, 1660743159)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,751800659199,0,5617139622864,[(13, 2214324212),(11, 2214324212),(7, 2214324212)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,751800659199,0,5617139622864,[(7, 2214324212)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,751247078146,0,5614371717599,[(23, 2767905265),(15, 2767905265)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,751800659199,0,4867553287877,[(7, 8896985818647)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,751247078146,0,4864785382612,[(39, 2767905265),(15, 8897539399700)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,751247078146,0,5614371717599,[(39, 2767905265),(23, 2767905265)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,750693497093,0,5611050231281,[(55, 3321486318),(47, 3321486318),(31, 3321486318)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,751800659199,0,6011083787274,[(11, 2214324212)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,751247078146,0,6008315882009,[(75, 2767905265),(15, 2767905265)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,750693497093,0,6004994395691,[(79, 3321486318),(31, 3321486318)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,750693497093,0,5255408060704,[(79, 8898092980753),(47, 3321486318)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,750139916040,0,6001119328320,[(111, 3875067371),(95, 3875067371),(63, 3875067371)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,1107162106,0,8303715795,[(47, 4856481666817)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,553581053,0,4428648424,[(175, 3875067371),(63, 5606621582857)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,553581053,0,4428648424,[(175, 3875067371),(111, 5250979412280)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 4428648424),(191, 4428648424),(127, 6001119328320)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(24, 144, 263790910426994),(23, 33, 145227732513831),(22, 39, 57851842971959),(21, 11, 45477694557856),(20, 72, -371688119384364),(19, 22, -15814134855266),(18, 22, -211499107732836),(17, 11, -105786090215916),(16, 3, -28859055592863),(15, 28, -144653881646974),(14, 6, -31017189270831),(13, 11, -7943603777131),(12, 3, -2174741109558),(11, 11, -105786090215916),(10, 3, -28859055592863),(9, 8, -76957481580968),(8, 2, -28238835063510),(7, 3, -28865698565499),(6, 1, -14121078274914),(5, 3, -28865698565499),(4, 1, -14121078274914),(3, 2, -19247120529984),(2, 1, -9624667427098),(1, 1, -14122185437020),(0, 1, -14122739018073)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,57,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩]
def batchB002 : List Choice := [⟨5,76,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,73,[63]⟩]
def batchB005 : List Choice := [⟨11,23,[]⟩,⟨13,19,[]⟩,⟨15,8,[]⟩,⟨23,13,[1,7]⟩,⟨31,6,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def batchB021 : List Choice := [⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB021)))⟩
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB021)))
end NOTTKernel.R05724

namespace NOTTKernel.R05724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05724
