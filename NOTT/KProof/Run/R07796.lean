import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004200634656,[],[[336017569546100000,0,6,7],[571284773060000000,0,7,8],[46348828696950000000,26,8,20,177],[4667371840000000,1,0],[4667371840000000,1,1],[4667371840000000,1,2],[4667371840000000,1,3],[4667371840000000,1,4],[4667371840000000,1,5],[4667371840000000,1,6],[4667371840000000,1,7],[4667371840000000,1,8]]⟩
def wire : List Int := (([9,1,-11258126643054,20,0,0,0,931177208595,0,0,1,1,1,930710471411,0,1,0,466737184,2,1,1,930710471411,0,1,0,466737184,3,2,1,930243734227,0,2,2,933474368,1,933474368,5,2,1,930243734227,0,1,1,933474368,7,3,1,929776997043] ++ [0,2,5,1400211552,3,1400211552,15,4,1,929310259859,0,1,7,1866948736,23,4,1,929310259859,0,1,7,1866948736,31,5,1,928843522675,0,2,23,2333685920,15,2333685920,47,5,1,928843522675,0,1,15,2333685920,63,6,1,928376785491,0,2,47,2800423104]) ++ ([31,2800423104,95,6,1,928376785491,0,1,31,2800423104,127,7,1,927910048307,0,2,95,3267160288,63,3267160288,175,6,1,928376785491,0,1,47,3362976118565,191,7,1,927910048307,0,2,175,3267160288,63,3363442855749,255,8,1,927443311123,0,2,191,3733897472,127,3733897472] ++ [319,7,1,933474368,0,1,63,12204950908461,383,8,1,466737184,0,2,319,3733897472,127,13132394219584,447,8,1,466737184,0,2,319,3363909592933,191,7419546488984,511,9,1,0,0,3,447,4200634656,383,4200634656,255,8346989800107]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,319,383,447,511],20,511,-11258126643054,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,931177208595,0,8363792338731,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] [⟨1,930710471411,0,8363325601547,[(0, 466737184)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,930710471411,0,8363325601547,[(0, 466737184)],[2,3,7,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] [⟨3,930243734227,0,8362392127179,[(2, 933474368),(1, 933474368)],[3,7,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,930243734227,0,8362392127179,[(1, 933474368)],[5,7,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,929776997043,0,8360991915627,[(5, 1400211552),(3, 1400211552)],[7,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,929310259859,0,8359124966891,[(7, 1866948736)],[15,31,47,63,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,929310259859,0,8359124966891,[(7, 1866948736)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,928843522675,0,8356791280971,[(23, 2333685920),(15, 2333685920)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,928843522675,0,8356791280971,[(15, 2333685920)],[47,63,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,928376785491,0,8353990857867,[(47, 2800423104),(31, 2800423104)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,928376785491,0,8353990857867,[(31, 2800423104)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,927910048307,0,8350723697579,[(95, 3267160288),(63, 3267160288)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,928376785491,0,7427014283928,[(47, 3362976118565)],[175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,927910048307,0,7423747123640,[(175, 3267160288),(63, 3363442855749)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,927443311123,0,8346989800107,[(191, 3733897472),(127, 3733897472)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,933474368,0,7934532128,[(63, 12204950908461)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,466737184,0,4200634656,[(319, 3733897472),(127, 13132394219584)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,466737184,0,4200634656,[(319, 3363909592933),(191, 7419546488984)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 4200634656),(383, 4200634656),(255, 8346989800107)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(19, 72, 32618178990600),(18, 21, 33300788243352),(17, 24, 36953280058917),(16, 9, 8609631716439),(15, 27, -263193642474078),(14, 12, -94618587677292),(13, 3, -23664448400187),(12, 15, -168675870028530),(11, 6, -67489950973140),(10, 9, -101234926459710),(9, 3, -33753376755882),(8, 6, -67506753511764),(7, 3, -33760377813642),(6, 3, -33760377813642),(5, 3, -33765978659850),(4, 1, -11256726431502),(3, 2, -22513452863004),(2, 1, -11257659905870),(1, 1, -11257659905870),(0, 1, -11258126643054)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,66,[]⟩]
def batchB001 : List Choice := [⟨2,55,[]⟩]
def batchB002 : List Choice := [⟨3,44,[]⟩,⟨5,44,[]⟩]
def batchB004 : List Choice := [⟨7,34,[]⟩,⟨15,19,[]⟩,⟨23,16,[]⟩,⟨31,10,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩]
def batchB010 : List Choice := [⟨95,4,[3]⟩,⟨127,3,[2]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB010)))⟩
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB010)))
end NOTTKernel.R07796

namespace NOTTKernel.R07796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07796
