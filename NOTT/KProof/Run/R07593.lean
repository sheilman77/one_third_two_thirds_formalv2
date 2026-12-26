import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001816597854,[],[[349288322690000000,0,0,1],[419231619672600000,0,1,2],[77465884323800000,0,3,4],[138175413375300000,0,4,5],[1582872592640000000,1,5],[4031064280000,7,4,5],[3027663090000000,1,0],[3027663090000000,1,1],[3027663090000000,1,2],[3027663090000000,1,3],[3027663090000000,1,4]]⟩
def wire : List Int := (([6,1,-4455606306901,16,0,0,0,159801090808,0,0,1,1,1,159498324499,0,1,0,302766309,2,1,1,159498324499,0,1,0,3493185993209,3,2,1,159195558190,0,2,2,605532618,1,605532618,5,2,1,159295750293,0,1,1,4192721345138,7,3,1,158992983984] ++ [0,2,5,908298927,3,607722618,15,4,1,158690217675,0,1,7,1211065236,21,3,1,158489685454,0,1,5,777077037755,23,4,1,158186919145,0,2,21,1211065236,7,777883102594,31,5,1,157884152836,0,2,23,1513831545,15,4030324195,37,3,1,1411597457,0,1]) ++ ([5,1855406592261,39,4,1,1108831148,0,2,37,1211065236,7,2013290745097,47,5,1,806064839,0,2,39,1513831545,15,2171174897933,53,4,1,605532618,0,2,37,777883102594,21,631536611344,55,5,1,302766309,0,3,53,1513831545,39,778689167433,23,789420764180,63,6,1,0] ++ [0,3,55,1816597854,47,4836389034,31,947304917016]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,37,39,47,53,55,63],16,63,-4455606306901,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,159801090808,0,954062327992,[],[0,1,2,3,5,7,15,21,23,31,37,39,47,53,55,63]⟩] (HAppend.hAppend [⟨1,159498324499,0,953759561683,[(0, 302766309)],[1,3,5,7,15,21,23,31,37,39,47,53,55,63]⟩] [⟨2,159498324499,0,953759561683,[(0, 3493185993209)],[2,3,7,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,159195558190,0,953154029065,[(2, 605532618),(1, 605532618)],[3,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,159295750293,0,953454605374,[(1, 4192721345138)],[5,7,15,21,23,31,37,39,47,53,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,158992983984,0,952546306447,[(5, 908298927),(3, 607722618)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,158690217675,0,951335241211,[(7, 1211065236)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,158489685454,0,634867040743,[(5, 777077037755)],[21,23,31,53,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,158186919145,0,791237362034,[(21, 1211065236),(7, 777883102594)],[23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,157884152836,0,947304917016,[(23, 1513831545),(15, 4030324195)],[31,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1411597457,0,7561285815,[(5, 1855406592261)],[37,39,47,53,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,1108831148,0,6350220579,[(37, 1211065236),(7, 2013290745097)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,806064839,0,4836389034,[(39, 1513831545),(15, 2171174897933)],[47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,605532618,0,3330429399,[(37, 777883102594),(21, 631536611344)],[53,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,302766309,0,1816597854,[(53, 1513831545),(39, 778689167433),(23, 789420764180)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,0,0,[(55, 1816597854),(47, 4836389034),(31, 947304917016)],[63]⟩])))))).toArray,[1,2,3,5,7,15,21,23,31,37,39,47,53,55]⟩
def initial : Sparse.Cells := [(15, 24, 9925052556910),(14, 10, 8921526774563),(13, 2, 3516738953046),(12, 7, 2803178432343),(11, 4, 1956936456995),(10, 1, 1592824396807),(9, 7, -8482807770886),(8, 4, -2827616025020),(7, 1, 514494842301),(6, 3, -5673338044631),(5, 3, -5676971240339),(4, 1, -262582195454),(3, 2, -5416512789048),(2, 1, -962420313692),(1, 1, -4455303540592),(0, 1, -4455606306901)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,95,[1,11,42,43,44,56,67,78,89,91]⟩]
def batchB001 : List Choice := [⟨2,35,[8,22,29,31,34]⟩]
def batchB002 : List Choice := [⟨3,67,[1,2,17,20,22,30,32,34,35,37,40,41,43,53,55,59,60,62,65,66]⟩,⟨5,3,[]⟩,⟨7,9,[8]⟩,⟨15,5,[4]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩]
def batchB013 : List Choice := [⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB013))
end NOTTKernel.R07593

namespace NOTTKernel.R07593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07593
