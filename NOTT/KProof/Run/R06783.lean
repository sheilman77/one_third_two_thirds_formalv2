import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008542977255,[],[[726306573791300000,0,0,1],[7776768079170000,7,0,1],[9796287270850000,7,3,4],[201951919169000000000,5,4,6],[38883840395850000000,25,6,20,157],[12204253220000000,1,0],[12204253220000000,1,1],[12204253220000000,1,2],[12204253220000000,1,3],[12204253220000000,1,4],[12204253220000000,1,5],[12204253220000000,1,6]]⟩
def wire : List Int := (([7,1,-7988792007995,21,0,0,0,979511355777,0,0,1,1,1,7322551931,0,1,0,972188803846,2,1,1,1755967738372,0,1,0,6486609355318,3,2,1,1229217573812,0,2,2,1053500329120,1,-2443790043762,5,2,1,6102126609,0,1,1,2440850644,7,3,1,1227997148490] ++ [0,2,5,-3665685065643,3,3661275966,11,3,1,4881701289,0,1,3,3673007617569,15,4,1,3661275967,0,2,11,4881701288,7,4897343490092,19,3,1,1803722037237,0,1,3,-1723513390275,23,4,1,1802501611915,0,2,19,4881701288,7,-2298017853700,27,4,1,579386164714,0,2]) ++ ([19,4897343490092,11,-2298017853700,31,5,1,578165739392,0,3,27,6102126610,23,6121679362615,15,-2872522317125,37,3,1,4881701287,0,1,5,3661275966,39,4,1,1226776723168,0,2,37,-4887580087524,7,4881701288,47,5,1,2440850645,0,2,39,6121679362615,15,6102126610,55,5,1,1801281186593] ++ ([0,2,39,-2872522317125,23,6102126610,63,6,1,576945314070,0,3,55,7346015235138,47,-3447026780550,31,7322551932,87,5,1,1225556297845,0,1,23,2884726570350,95,6,1,1220425322,0,2,87,7346015235138,31,3461671884420,119,6,1,1224335872523,0,2,87,7322551932,55,3461671884420,127,7] ++ [1,0,0,3,119,8570351107661,95,8542977254,63,4038617198490])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,87,95,119,127],21,127,-7988792007995,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,979511355777,0,2803980623487,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,87,95,119,127]⟩] [⟨1,7322551931,0,1831791819641,[(0, 972188803846)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,1755967738372,0,5329082192526,[(0, 6486609355318)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] [⟨3,1229217573812,0,4275581863406,[(2, 1053500329120),(1, -2443790043762)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6102126609,0,1829350968997,[(1, 2440850644)],[5,7,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1227997148490,0,5495036034641,[(5, -3665685065643),(3, 3661275966)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4881701289,0,602574245837,[(3, 3673007617569)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3661275967,0,597692544549,[(11, 4881701288),(7, 4897343490092)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,1803722037237,0,8373660478376,[(3, -1723513390275)],[19,23,27,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,1802501611915,0,9591894224289,[(19, 4881701288),(7, -2298017853700)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,579386164714,0,3476316988284,[(19, 4897343490092),(11, -2298017853700)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,578165739392,0,3470214861674,[(27, 6102126610),(23, 6121679362615),(15, -2872522317125)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨12,4881701287,0,1825689693031,[(5, 3661275966)],[37,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1226776723168,0,6713269780555,[(37, -4887580087524),(7, 4881701288)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2440850645,0,591590417940,[(39, 6121679362615),(15, 6102126610)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1801281186593,0,11384632433628,[(39, -2872522317125),(23, 6102126610)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,576945314070,0,4038617198490,[(55, 7346015235138),(47, -3447026780550),(31, 7322551932)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,1225556297845,0,7354558212392,[(23, 2884726570350)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1220425322,0,8542977254,[(87, 7346015235138),(31, 3461671884420)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,1224335872523,0,8570351107661,[(87, 7322551932),(55, 3461671884420)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 8570351107661),(95, 8542977254),(63, 4038617198490)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(20, 65, 74850569773381),(19, 14, -79953308462595),(18, 19, 15079944927032),(17, 5, -26398360097476),(16, 32, -109659049117816),(15, 9, -84746608084559),(14, 9, -16390675318535),(13, 4, -32465036499883),(12, 1, -7010501077539),(11, 14, -43715177533062),(10, 4, -10720511415564),(9, 5, -40821992949226),(8, 2, -13356102352018),(7, 5, -8442866902162),(6, 2, -2563060336330),(5, 3, -20581600438684),(4, 1, -7014162353505),(3, 2, -9909075571468),(2, 1, -1502182652677),(1, 1, -7016603204149),(0, 1, -7988792007995)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,127,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,16,[]⟩,⟨5,31,[]⟩,⟨7,6,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,6,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def batchB018 : List Choice := [⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB018))⟩
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 127518841017165836011254935857677620149779320388339398149360692650530656038110240744886946733301377119286166779361263415113861721555889110619363095948574800725458478124867568542824301771136721406740387406610835526906861960816081710519040258552978653986758377646432385280854269486174936382780714917724369195702186137488535130937027522230447183313096151665033584262900518292542747074238465113474533693696236829460916682299632481144506326390064401394023133764725582480313746283805493485524857917891062118024967049398190122701064297361461552449665895980903271267135446972394771436358875375940986806603609387655787030919268246888593931256222491271188)] 9 14551691705632587985786509313)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 14, 246759823026255261239601072831124623153675216684536444378526794266955663857749910881265039004288640246013939081943221237505597856331477912734290505648013924340123995252845621427402264685927761331506181534945230318503120943538568986073737143805091547814327014587646893542114403673526802466708371804606347383655429637082067499887021948966662887230055982262722826979319867833819637800913503364547851119554456151249740773656762929504607629450477161234074874553249507512721043632353300)] 4 403890579471),(Sparse.frame 127 [(2251799813685248, 19, 127518841017165836011254935857677620149779320388339398149360692650530656038110240744886946733301377119286166779361263415113861721555889110619363095948574800725458478124867568542824301771136721406740387406610835526906861960816081710519040258552978653986758377646432385280854269486174936382780714917724369195702186137488535130937027522230447183313096151665033584262900518292542747074238465113474533693696236829460916682299632481144506326390064401394023133764725582480313746283805493485524857917891062118024967049398190122701064297361461552449665895980903271267135446972394771436358875375940986806603609387655787030919268246888593931256222491271188)] 6 1694039873037555719)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 127 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB018))
end NOTTKernel.R06783

namespace NOTTKernel.R06783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06783
