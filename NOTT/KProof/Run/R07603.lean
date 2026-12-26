import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016949537584,[],[[111579784758200000,2,1,2],[119547071362100000,4,4,5],[22583241324780000,7,5,6],[20830137635730000,7,6,7],[111579784758200000000,25,7,20,173],[21186921980000000,1,0],[21186921980000000,1,1],[21186921980000000,1,2],[21186921980000000,1,3],[21186921980000000,1,4],[21186921980000000,1,5],[21186921980000000,1,6],[21186921980000000,1,7]]⟩
def wire : List Int := (([8,1,-15574269937089,28,0,0,0,2248545232745,0,0,1,1,1,2246426540547,0,1,0,2118692198,2,1,1,14830845383,0,1,0,2233714387362,3,2,1,12712153185,0,2,2,4237384396,1,4467428774724,5,2,1,5080666882402,0,1,1,-5668480683710,7,3,1,2846952495040] ++ ([0,2,5,6701143162086,3,-8502721025565,15,4,1,3493170533922,0,1,7,-2584872155528,21,3,1,3796047208632,0,1,5,3853859021310,23,4,1,1562332821270,0,2,21,8934857549448,7,5138478695080,31,5,1,2208550860152,0,2,23,-3231090194410,15,6423098368850,47,5,1,1779861691788,0,1] ++ [15,8566544210670,63,6,1,495242018018,0,2,47,7707718042620,31,10279853052804,79,5,1,3148629139693,0,1,15,1722706971145,95,6,1,1864009465923,0,2,79,7707718042620,31,2067248365374,111,6,1,1435320297559,0,2,79,10279853052804,47,2067248365374,127,7,1,150700623789,0,3,111,8992337716390])) ++ ([95,11993161894938,63,2411789759603,133,3,1,4929966258613,0,1,5,452101871367,135,4,1,2696251871251,0,2,133,8934857549448,7,602802495156,143,5,1,3342469910133,0,2,135,-3231090194410,15,753503118945,149,4,1,3645346584843,0,2,133,5138478695080,21,602802495156,151,5,1,1411632197481,0,3] ++ ([149,11168571936810,135,6423098368850,23,753503118945,159,6,1,2057850236363,0,3,151,-3877308233292,143,7707718042620,31,904203742734,175,6,1,1629161067999,0,2,143,10279853052804,47,904203742734,191,7,1,344541394229,0,3,175,8992337716390,159,11993161894938,63,1054904366523,207,6,1,2997928515904,0,2,143,2067248365374] ++ [79,904203742734,223,7,1,1713308842134,0,3,207,8992337716390,159,2411789759603,95,1054904366523,239,7,1,1284619673770,0,3,207,11993161894938,175,2411789759603,111,1054904366523,255,8,1,0,0,4,239,10276957390160,223,13706470737072,191,2756331153832,127,1205604990312])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239,255],28,255,-15574269937089,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2248545232745,0,9539867049582,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2246426540547,0,11769344052548,[(0, 2118692198)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239,255]⟩] [⟨2,14830845383,0,7306152662220,[(0, 2233714387362)],[2,3,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,12712153185,0,7301915277824,[(2, 4237384396),(1, 4467428774724)],[3,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5080666882402,0,22505779465475,[(1, -5668480683710)],[5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2846952495040,0,15804636303389,[(5, 6701143162086),(3, -8502721025565)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3493170533922,0,19891657003205,[(7, -2584872155528)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,3796047208632,0,19601015157757,[(5, 3853859021310)],[21,23,31,63,95,127,149,151,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1562332821270,0,10666157608309,[(21, 8934857549448),(7, 5138478695080)],[23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,2208550860152,0,13897247802719,[(23, -3231090194410),(15, 6423098368850)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,1779861691788,0,11325112792535,[(15, 8566544210670)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,495242018018,0,3617394749915,[(47, 7707718042620),(31, 10279853052804)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3148629139693,0,20477795759506,[(15, 1722706971145)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1864009465923,0,13198766885250,[(79, 7707718042620),(31, 2067248365374)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1435320297559,0,10197942706702,[(79, 10279853052804),(47, 2067248365374)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,150700623789,0,1205604990312,[(111, 8992337716390),(95, 11993161894938),(63, 2411789759603)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,4929966258613,0,26230140733776,[(5, 452101871367)],[133,135,143,149,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,2696251871251,0,17295283184328,[(133, 8934857549448),(7, 602802495156)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3342469910133,0,22028521923026,[(135, -3231090194410),(15, 753503118945)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3645346584843,0,22040756752288,[(133, 5138478695080),(21, 602802495156)],[149,151,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,1411632197481,0,10872184815478,[(149, 11168571936810),(135, 6423098368850),(23, 753503118945)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2057850236363,0,14749493048770,[(151, -3877308233292),(143, 7707718042620),(31, 904203742734)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1629161067999,0,11748668870222,[(143, 10279853052804),(47, 904203742734)],[175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,344541394229,0,2756331153832,[(175, 8992337716390),(159, 11993161894938),(63, 1054904366523)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2997928515904,0,22270119285098,[(143, 2067248365374),(79, 904203742734)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1713308842134,0,13706470737072,[(207, 8992337716390),(159, 2411789759603),(95, 1054904366523)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1284619673770,0,10276957390160,[(207, 11993161894938),(175, 2411789759603),(111, 1054904366523)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 10276957390160),(223, 13706470737072),(191, 2756331153832),(127, 1205604990312)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(27, 140, 230429789158224),(26, 26, -194823016837272),(25, 44, -472653665732934),(24, 10, -181824793036465),(23, 44, -86661245423724),(22, 10, -103805048505880),(21, 24, -321787569118694),(20, 10, -96444159150696),(19, 2, -32434021774289),(18, 7, -140435675815993),(17, 4, -66031236475461),(16, 1, -20788530057234),(15, 26, -38342187939894),(14, 6, -59572118039475),(13, 10, -127396678637377),(12, 3, -58572467006292),(11, 10, -49376934106792),(10, 3, -38040955287717),(9, 7, -106418104316563),(8, 4, -49022450725746),(7, 1, -17386772907291),(6, 3, -63740587919727),(5, 3, -55985971453143),(4, 1, -21240631928601),(3, 2, -24441040635498),(2, 1, -13340555549727),(1, 1, -15572151244891),(0, 1, -15574269937089)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,12,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,4,[2,3]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07603

namespace NOTTKernel.R07603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07603

namespace NOTTKernel.R07603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07603

namespace NOTTKernel.R07603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07603

namespace NOTTKernel.R07603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07603

namespace NOTTKernel.R07603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07603

namespace NOTTKernel.R07603
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07603
