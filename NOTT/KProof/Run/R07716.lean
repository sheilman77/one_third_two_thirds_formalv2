import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032738465259,[],[[49314672236340000,7,5,6],[514073668553000000000,5,6,8],[6853277636600000,26,7,20000,163707],[220869677754050000000,26,8,20,177],[36376072510000000,1,0],[36376072510000000,1,1],[36376072510000000,1,2],[36376072510000000,1,3],[36376072510000000,1,4],[36376072510000000,1,5],[36376072510000000,1,6],[36376072510000000,1,7],[36376072510000000,1,8]]⟩
def wire : List Int := (([9,1,-38781160828049,22,0,0,0,4587197573071,0,0,1,1,1,4583559965820,0,1,0,3637607251,2,1,1,4583559965820,0,1,0,3637607251,3,2,1,4579922358569,0,2,2,7275214502,1,7275214502,5,2,1,4579922358569,0,1,1,7275214502,7,3,1,4576284751318] ++ [0,2,5,10912821753,3,10912821753,15,4,1,6312436991055,0,1,7,-6944608958948,23,4,1,4572647144067,0,1,7,14550429004,31,5,1,6308799383804,0,2,23,-8680761198685,15,18188036255,47,5,1,151615981736,0,1,15,30804105046595,63,6,1,147978374485,0,2,47,21825643506]) ++ ([31,36964926055914,79,5,1,10212119270332,0,1,15,-19498411396385,95,6,1,10208481663081,0,2,79,21825643506,31,-23398093675662,111,6,1,4051298261013,0,2,79,36964926055914,47,-23398093675662,127,7,1,4047660653762,0,3,111,25463250757,95,43125747065233,63,-27297775954939,151,5,1,4431943984084,0,1] ++ ([23,703515799915,159,6,1,6168096223821,0,2,151,-10416913438422,31,844218959898,191,7,1,7275214502,0,2,159,43125747065233,63,984922119881,223,7,1,10067778503098,0,2,159,-27297775954939,95,984922119881,255,8,1,3906957493779,0,3,223,49286568074552,191,-31197458234216,127,1125625279864,383,8,1,140703159983] ++ [0,1,127,31255659950232,511,9,1,0,0,2,383,1266328439847,255,35162617444011])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511],22,511,-38781160828049,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4587197573071,0,28853228704335,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] [⟨1,4583559965820,0,28849591097084,[(0, 3637607251)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,4583559965820,0,28849591097084,[(0, 3637607251)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (HAppend.hAppend [⟨3,4579922358569,0,28842315882582,[(2, 7275214502),(1, 7275214502)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4579922358569,0,28842315882582,[(1, 7275214502)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4576284751318,0,28831403060829,[(5, 10912821753),(3, 10912821753)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6312436991055,0,35776012019777,[(7, -6944608958948)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4572647144067,0,33234246186905,[(7, 14550429004)],[23,31,63,95,127,151,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6308799383804,0,41915007385590,[(23, -8680761198685),(15, 18188036255)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,151615981736,0,4971906973182,[(15, 30804105046595)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,147978374485,0,4950081329676,[(47, 21825643506),(31, 36964926055914)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10212119270332,0,69512377696750,[(15, -19498411396385)],[79,95,111,127,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10208481663081,0,75647735455312,[(79, 21825643506),(31, -23398093675662)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,4051298261013,0,32547451640836,[(79, 36964926055914),(47, -23398093675662)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4047660653762,0,32521988390079,[(111, 25463250757),(95, 43125747065233),(63, -27297775954939)],[127,255,383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,4431943984084,0,36673992836606,[(23, 703515799915)],[151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6168096223821,0,47090906275028,[(151, -10416913438422),(31, 844218959898)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,7275214502,0,3965159209795,[(159, 43125747065233),(63, 984922119881)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,10067778503098,0,84449185518563,[(159, -27297775954939),(95, 984922119881)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3906957493779,0,35162617444011,[(223, 49286568074552),(191, -31197458234216),(127, 1125625279864)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨20,140703159983,0,1266328439847,[(127, 31255659950232)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 1266328439847),(255, 35162617444011)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(21, 84, 297467331827256),(20, 24, -24308176603332),(19, 60, -1818373420766400),(18, 18, -1271722882050114),(17, 18, -124825507150170),(16, 9, -419643139607130),(15, 3, -114123806866872),(14, 24, -774444015408900),(13, 6, -199606086769560),(12, 9, -615264057927462),(11, 3, -195607066619628),(10, 9, -102178390209066),(9, 3, -44699517290688),(8, 6, -279333906184380),(7, 3, -116234354266617),(6, 3, -137111832430473),(5, 3, -116278005553629),(4, 1, -38770248006296),(3, 2, -77540496012592),(2, 1, -38777523220798),(1, 1, -38777523220798),(0, 1, -38781160828049)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,18,[]⟩,⟨3,17,[]⟩,⟨5,17,[]⟩,⟨7,16,[]⟩]
def batchB005 : List Choice := [⟨15,16,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07716

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07716

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07716

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07716

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07716

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07716

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07716

namespace NOTTKernel.R07716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07716
