import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004321675323,[],[[557402068848600000,0,1,2],[426827200271300000,0,3,4],[1583246909900000000,1,6],[6173821890000000,1,0],[6173821890000000,1,1],[6173821890000000,1,2],[6173821890000000,1,3],[6173821890000000,1,4],[6173821890000000,1,5]]⟩
def wire : List Int := (([7,7,-4625970362366,17,0,0,0,162028984124,0,0,1,1,0,161411601935,0,1,0,617382189,2,1,0,161411601935,0,1,0,617382189,3,2,1,160794219746,0,2,2,1234764378,1,1234764378,5,2,1,160794219746,0,1,1,5575255452864,7,3,1,160176837557] ++ [0,2,5,1852146567,3,1852146567,13,3,1,160176837557,0,1,5,1852146567,15,4,1,159559455368,0,2,13,2469528756,7,2469528756,19,3,1,160176837557,0,1,3,4270124149280,23,4,1,159559455368,0,2,19,2469528756,7,4270741531469,31,5,1,158942073179,0,2]) ++ ([23,3086910945,15,3086910945,47,5,1,158942073179,0,1,15,3086910945,63,6,1,158324690990,0,2,47,3704293134,31,3704293134,83,4,1,1852146567,0,1,19,633298763960,87,5,1,1234764378,0,2,83,3086910945,23,791623454950,95,6,1,617382189,0,2,87,3704293134] ++ [31,949948145940,127,7,1,0,0,2,95,4321675323,63,1108272836930]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,83,87,95,127],17,127,-4625970362366,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,162028984124,0,963530554098,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,83,87,95,127]⟩] (HAppend.hAppend [⟨1,161411601935,0,962913171909,[(0, 617382189)],[1,3,5,7,13,15,19,23,31,47,63,83,87,95,127]⟩] [⟨2,161411601935,0,962913171909,[(0, 617382189)],[2,3,7,15,19,23,31,47,63,83,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,160794219746,0,961678407531,[(2, 1234764378),(1, 1234764378)],[3,7,15,19,23,31,47,63,83,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,160794219746,0,961678407531,[(1, 5575255452864)],[5,7,13,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,160176837557,0,959826260964,[(5, 1852146567),(3, 1852146567)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,160176837557,0,959826260964,[(5, 1852146567)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,159559455368,0,957356732208,[(13, 2469528756),(7, 2469528756)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,160176837557,0,644411643362,[(3, 4270124149280)],[19,23,31,63,83,87,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,159559455368,0,799649423407,[(19, 2469528756),(7, 4270741531469)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,158942073179,0,954269821263,[(23, 3086910945),(15, 3086910945)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,158942073179,0,1111977130064,[(15, 3086910945)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,158324690990,0,1108272836930,[(47, 3704293134),(31, 3704293134)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨13,1852146567,0,11112879402,[(19, 633298763960)],[83,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1234764378,0,8025968457,[(83, 3086910945),(23, 791623454950)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,617382189,0,4321675323,[(87, 3704293134),(31, 949948145940)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 4321675323),(63, 1108272836930)],[127]⟩])))))).toArray,[3,5,7,13,15,19,23,31,47,63,83,87,95]⟩
def initial : Sparse.Cells := [(16, 29, 17146885037927),(15, 16, 13427797269835),(14, 7, 8339298491193),(13, 2, 558609394882),(12, 13, -10757605917166),(11, 4, -7318797141152),(10, 9, -3486964586756),(9, 5, 3816397999671),(8, 2, -707988133038),(7, 4, -7331144784932),(6, 1, 951754619254),(5, 3, -8292777519210),(4, 1, 949902472687),(3, 2, -9248236431598),(2, 1, -4625352980177),(1, 1, -4625352980177),(0, 1, -4625970362366)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,28,29,30,39,41,51,52,59,61,62,63,73,77,87,88,89]
def hB000P00000_2 : List Nat := [98,100,101,102,103,104,114,118,121,125,136,137,138,147,149,150,151,152,164]
def batchB000 : List Choice := [⟨3,167,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,7,[]⟩,⟨7,16,[10]⟩,⟨13,3,[]⟩,⟨15,5,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 12, 21124821393521221585863641903303257917862519411003507485387705048633065588682369025137947129489675477287715046823747746041604249913033330146435675519119520096439053678479813569199891648330538210351626821873727771406313151522930722007173977321273763040058432050365251999107373128645598468905796626309156267868030490515851710569176113618111095511396681439796559384259731754008016035913744)] 4 403789854723)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(281474976710656, 3, 361841978004736750988330619386610903708120628680269535618132468138991542586940115390130259800080)] 1 63),(Sparse.frame 125 [(2251799813685248, 9, 29207156920441644266380588019440564770653569461783009175901832616443090953761728235073797296200594523624685105225364910842197870335600003619950420686040504262156976981416408262807222483094238284693269668820746966624090261713576362691053899057254128928371651204049190470513161030365566038115134453675417616)] 1 47),(Sparse.frame 126 [(562949953421312, 12, 170823815068531946479201180844557578809259983491708115621589413933211272618165355992188834234601560191993988939606868093662989524647874164292799854626057911336348127483258275631952347867530751971253984151331121883267058458730814230440505376457174930740402014197206950418325343047939232696515247909449113168258868212467045555519093935043865508868427498395052211952440339716354967596281106645008)] 2 96271),(Sparse.frame 127 [(281474976710656, 12, 21124821393521221585863641903303257917862519411003507485387705048633065588682369025137947129489675477287715046823747746041604249913033330146435675519119520096439053678479813569199891648330538210351626821873727771406313151522930722007173977321273763040058432050365251999107373128645598468905796626309156267868030490515851710569176113618111095511396681439796559384259731754008016035913744)] 3 197163015)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 167 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 71 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09918

namespace NOTTKernel.R09918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09918
