import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002341515259,[],[[327469655917800000,0,1,2],[232173388419900000,0,3,4],[276831394010800000,0,4,5],[144344981792500000,0,5,6],[9590289929450000000,25,6,20,157],[3345021800000000,1,0],[3345021800000000,1,1],[3345021800000000,1,2],[3345021800000000,1,3],[3345021800000000,1,4],[3345021800000000,1,5],[3345021800000000,1,6]]⟩
def wire : List Int := (([7,1,-4791220455731,17,0,0,0,194147313849,0,0,1,1,1,193812811669,0,1,0,334502180,2,1,1,193812811669,0,1,0,334502180,3,2,1,193478309489,0,2,2,669004360,1,669004360,5,2,1,193478309489,0,1,1,3275365563538,7,3,1,193143807309] ++ [0,2,5,1003506540,3,1003506540,13,3,1,193143807309,0,1,5,1003506540,15,4,1,192809305129,0,2,13,1338008720,7,1338008720,23,4,1,192809305129,0,1,7,2323071892919,31,5,1,192474802949,0,2,23,1672510900,15,1672510900,35,3,1,193143807309,0,1]) ++ ([3,2769317446648,39,4,1,192809305129,0,2,35,1338008720,7,2769651948828,47,5,1,192474802949,0,2,39,1672510900,15,2769986451008,55,5,1,192474802949,0,2,39,2323406395099,23,1672510900,63,6,1,192140300769,0,3,55,2007013080,47,2007013080,31,2007013080,95,6,1,334502180] ++ [0,1,31,2596291622539,127,7,1,0,0,2,95,2341515260,63,1344982105383]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,95,127],17,127,-4791220455731,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,194147313849,0,1352006651163,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,193812811669,0,1351672148983,[(0, 334502180)],[1,3,5,7,13,15,23,31,35,39,47,55,63,95,127]⟩] [⟨2,193812811669,0,1351672148983,[(0, 334502180)],[2,3,7,15,23,31,35,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,193478309489,0,1351003144623,[(2, 669004360),(1, 669004360)],[3,7,15,23,31,35,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,193478309489,0,1351003144623,[(1, 3275365563538)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,193143807309,0,1349999638083,[(5, 1003506540),(3, 1003506540)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,193143807309,0,1349999638083,[(5, 1003506540)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,192809305129,0,1348661629363,[(13, 1338008720),(7, 1338008720)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,192809305129,0,1348661629363,[(7, 2323071892919)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,192474802949,0,1346989118463,[(23, 1672510900),(15, 1672510900)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,193143807309,0,1349999638083,[(3, 2769317446648)],[35,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,192809305129,0,1348661629363,[(35, 1338008720),(7, 2769651948828)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,192474802949,0,1346989118463,[(39, 1672510900),(15, 2769986451008)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,192474802949,0,1346989118463,[(39, 2323406395099),(23, 1672510900)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,192140300769,0,1344982105383,[(55, 2007013080),(47, 2007013080),(31, 2007013080)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,334502180,0,2341515260,[(31, 2596291622539)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 2341515260),(63, 1344982105383)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,23,31,35,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(16, 31, 9428211885000),(15, 7, 1459912226687),(14, 24, -24327661477699),(13, 8, 675210508240),(12, 9, -8336911168773),(11, 5, -6823110909937),(10, 2, -4041799005086),(9, 7, -16714129131086),(8, 3, -4123728090018),(7, 4, -12602108617368),(6, 1, -1514516883473),(5, 3, -11092943768775),(4, 1, -1515520390013),(3, 2, -9580433898382),(2, 1, -4790885953551),(1, 1, -4790885953551),(0, 1, -4791220455731)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,71,[]⟩]
def hB001P00000_1 : List Nat := [1,58,59,69,94]
def hB001P00000_2 : List Nat := [113,114]
def batchB001 : List Choice := [⟨2,127,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,39,[29]⟩,⟨5,21,[]⟩,⟨7,12,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩,⟨23,2,[]⟩]
def batchB008 : List Choice := [⟨31,1,[]⟩,⟨35,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 1765206776700317912010973151022564652213642349522074234429755434905260310598668147527651594747867209705927128894833337552070342532046060541021756851759837776279194381393723792741533203443585676066065481852483861958194864831753846620194096572655648506958670727925272220837620849926265133332606194097918518434357853342877826506924260113305291279885527060842663226715260507092177575933730292425500062863534451377325170704)] 8 5896097032089093309208578)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(562949953421312, 6, 972879299564820248326404251439906202721258402076738352121423781072046713830859159753590961287605473683578927749975265240922836846487957358608081050781824529002255681525277715867619979603233296400)] 1 31),(Sparse.frame 125 [(2251799813685248, 6, 74482367752886817289861274755052231141169238389254199928667021306956257579174289303660365699062918603173470163388649988783621385098305637971986434137438264760553028308660949502826556725991487804806545424)] 1 31),(Sparse.frame 126 [(1125899906842624, 12, 2199728374094781051241942674042518901003161837296608961152874875321863798041890753512990798428276941910622045206699315361293386966691625485903449214597357748749926675113837822392715253370775935636518953341751872787430987445967900416111201096041062645394727011544803529514731926091362313436896209108770255295620035038841293752958515800557077126374021434917633959188613766475463439133214172165372862480)] 3 146864151),(Sparse.frame 127 [(281474976710656, 13, 1765206776700317912010973151022564652213642349522074234429755434905260310598668147527651594747867209705927128894833337552070342532046060541021756851759837776279194381393723792741533203443585676066065481852483861958194864831753846620194096572655648506958670727925272220837620849926265133332606194097918518434357853342877826506924260113305291279885527060842663226715260507092177575933730292425500062863534451377325170704)] 6 1405739076635621383)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 127 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R07495

namespace NOTTKernel.R07495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07495
