import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,45],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009613208121,[],[[163091607564000000,0,4,5],[60374260502000000,4,1,2],[34555053237650000,7,2,3],[2154917997787000000000,5,3,5],[13019606414230000000,1,6],[854330671810000000000,5,5,6],[13733154460000000,1,0],[13733154460000000,1,1],[13733154460000000,1,2],[13733154460000000,1,3],[13733154460000000,1,4],[13733154460000000,1,5]]⟩
def wire : List Int := (([7,2,-10082676447448,20,0,0,0,1354152995743,0,0,1,1,0,4410515987952,0,1,0,-3056362992209,2,1,1,705084613632,0,1,0,649068382111,3,2,1,3761447605841,0,2,2,-6112725984418,1,1298136764222,5,2,1,654561643894,0,1,1,7511908688116,7,3,1,5493261783] ++ [0,2,5,1947205146333,3,11267863032174,9,2,1,3554812000697,0,1,1,1711407974510,11,3,1,2905743618586,0,2,9,1947205146333,3,2567111961765,13,3,1,653188328449,0,2,9,8704871016744,5,4119946335,15,4,1,4119946338,0,3,13,2596273528444,11,11606494688992,7,5493261780,19,3]) ++ ([1,3760074290395,0,1,3,4119946338,23,4,1,4119946337,0,2,19,15023817376232,7,5493261784,27,4,1,2904370303140,0,2,19,3422815949020,11,5493261784,31,5,1,2746630892,0,3,27,14508118361240,23,6866577225,15,6866577230,45,4,1,1098071667170,0,1,13,-148617279244,47,5] ++ [1,449003285059,0,2,45,3245341910555,15,-593500617965,63,6,1,447629969613,0,2,47,8239892676,31,-2669300032326,109,5,1,650441697557,0,1,45,2238149848065,111,6,1,1373315446,0,2,109,3894410292666,47,2685779817678,127,7,1,0,0,2,111,9613208122,63,3133409787291]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127],20,127,-10082676447448,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1354152995743,0,6280675023841,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127]⟩] [⟨1,4410515987952,0,9935583428423,[(0, -3056362992209)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,705084613632,0,5631606641730,[(0, 649068382111)],[2,3,7,11,15,19,23,27,31,47,63,111,127]⟩] [⟨3,3761447605841,0,11744332626148,[(2, -6112725984418),(1, 1298136764222)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,654561643894,0,2423674740307,[(1, 7511908688116)],[5,7,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5493261783,0,476469593974,[(5, 1947205146333),(3, 11267863032174)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3554812000697,0,11772120877383,[(1, 1711407974510)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2905743618586,0,12077471021187,[(9, 1947205146333),(3, 2567111961765)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,653188328449,0,3067249860639,[(9, 8704871016744),(5, 4119946335)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4119946338,0,470976332195,[(13, 2596273528444),(11, 11606494688992),(7, 5493261780)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3760074290395,0,15494793708422,[(3, 4119946338)],[19,23,27,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,4119946337,0,470976332190,[(19, 15023817376232),(7, 5493261784)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2904370303140,0,14972228116205,[(19, 3422815949020),(11, 5493261784)],[27,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2746630892,0,464109754965,[(27, 14508118361240),(23, 6866577225),(15, 6866577230)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,1098071667170,0,5940734936355,[(13, -148617279244)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,449003285059,0,2695393025800,[(45, 3245341910555),(15, -593500617965)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,447629969613,0,3133409787291,[(47, 8239892676),(31, -2669300032326)],[63,127]⟩] (List.replicate 45 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,650441697557,0,3904023500788,[(45, 2238149848065)],[109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,1373315446,0,9613208122,[(109, 3894410292666),(47, 2685779817678)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 9613208122),(63, 3133409787291)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111]⟩
def initial : Sparse.Cells := [(19, 40, 45351896950269),(18, 12, 14997449980509),(17, 2, -4166706115967),(16, 28, -57496385571852),(15, 10, -15482462665636),(14, 2, -8643005812097),(13, 18, 5951078748892),(12, 5, -52250324269596),(11, 5, -5846318560748),(10, 2, -27378996832514),(9, 8, -8582135730929),(8, 2, -8345771253609),(7, 3, -31733439120474),(6, 1, -11427631465147),(5, 3, -8531436266050),(4, 1, -5627130751541),(3, 2, -27387236725190),(2, 1, -9433608065337),(1, 1, -13139039439657),(0, 1, -10082676447448)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,62,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R03008

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03008

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03008

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03008

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03008

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03008

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R03008

namespace NOTTKernel.R03008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,45],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03008
