import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,7,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003585000223,[],[[453235810323300000,0,1,2],[203928754144100000,0,3,4],[210601933916600000,0,4,5],[96815213636700000,0,5,6],[234333823060000,7,4,5],[2140094420350000000,1,6],[1172521983410000,7,5,6],[5121428890000000,1,0],[5121428890000000,1,1],[5121428890000000,1,2],[5121428890000000,1,3],[5121428890000000,1,4],[5121428890000000,1,5]]⟩
def wire : List Int := (([7,7,-4975992803880,22,0,0,0,217082299367,0,0,1,1,0,216570156478,0,1,0,512142889,2,1,0,216570156478,0,1,0,512142889,3,2,1,216058013589,0,2,2,1024285778,1,1024285778,5,2,1,216058013589,0,1,1,4533382389011,7,3,1,250513271771] ++ [0,2,5,-103365774546,3,-103365774546,13,3,1,215545870700,0,1,5,1536428667,15,4,1,250001128882,0,2,13,-137821032728,7,2048571556,23,4,1,220743379404,0,1,7,2158367110909,31,5,1,220231236515,0,2,23,2560714445,15,148849461835,39,4,1,127039278950,0,1]) ++ ([7,2599915310450,47,5,1,126527136061,0,2,39,2560714445,15,2723389303271,55,5,1,97269386583,0,2,39,2188137003276,23,617369964105,63,6,1,96757243694,0,3,55,3072857334,47,178619354202,31,740843956926,71,4,1,153756028077,0,1,7,1355181111143,79,5,1,153243885188,0,2] ++ ([71,2560714445,15,1451938354837,87,5,1,123986135710,0,2,71,2188137003276,23,1451938354837,95,6,1,123473992821,0,3,87,3072857334,79,178619354202,31,1548695598531,103,5,1,30282035256,0,2,71,2723389303271,39,483786218470,111,6,1,29769892367,0,3,103,3072857334,79,2846863296092,47,580543462164] ++ [119,6,1,512142889,0,3,103,2217906895643,87,740843956926,55,580543462164,127,7,1,0,0,4,119,3585000223,111,208389246569,95,864317949747,63,677300705858])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127],22,127,-4975992803880,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,217082299367,0,1467213350296,[],[0,1,2,3,5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,216570156478,0,1466701207407,[(0, 512142889)],[1,3,5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,216570156478,0,1466701207407,[(0, 512142889)],[2,3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,216058013589,0,1465676921629,[(2, 1024285778),(1, 1024285778)],[3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,216058013589,0,1430709520558,[(1, 4533382389011)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,250513271771,0,1569042696175,[(5, -103365774546),(3, -103365774546)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,215545870700,0,1429173091891,[(5, 1536428667)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,250001128882,0,1566994124619,[(13, -137821032728),(7, 2048571556)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,220743379404,0,1201498426492,[(7, 2158367110909)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,220231236515,0,1418144662784,[(23, 2560714445),(15, 148849461835)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,127039278950,0,695248322373,[(7, 2599915310450)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,126527136061,0,788932708733,[(39, 2560714445),(15, 2723389303271)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,97269386583,0,584128462387,[(39, 2188137003276),(23, 617369964105)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,96757243694,0,677300705858,[(55, 3072857334),(47, 178619354202),(31, 740843956926)],[63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,153756028077,0,1045498018394,[(7, 1355181111143)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,153243885188,0,1042937303949,[(71, 2560714445),(15, 1451938354837)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,123986135710,0,744428957149,[(71, 2188137003276),(23, 1451938354837)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,123473992821,0,864317949747,[(87, 3072857334),(79, 178619354202),(31, 1548695598531)],[95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,30282035256,0,211462103903,[(71, 2723389303271),(39, 483786218470)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,29769892367,0,208389246569,[(103, 3072857334),(79, 2846863296092),(47, 580543462164)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,512142889,0,3585000223,[(103, 2217906895643),(87, 740843956926),(55, 580543462164)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 3585000223),(111, 208389246569),(95, 864317949747),(63, 677300705858)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(21, 78, 41213437737429),(20, 18, 22668170548851),(19, 20, 8727940066669),(18, 6, 84599137914),(17, 20, -14821451625866),(16, 6, 58654048407),(15, 7, -12093474957349),(14, 3, -6635565012615),(13, 20, -10425909299719),(12, 6, 1289151474132),(11, 7, -3273468565692),(10, 3, -2901362414694),(9, 7, -14896272530059),(8, 3, -4226007013317),(7, 4, -11273345507417),(6, 1, -440561843313),(5, 3, -10701108346044),(4, 1, -442098271980),(3, 2, -9948912750426),(2, 1, -4975480660991),(1, 1, -4975480660991),(0, 1, -4975992803880)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,40,44,52,61,82,86,94]
def hB000P00000_2 : List Nat := [103]
def batchB000 : List Choice := [⟨3,107,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,10,[]⟩,⟨7,17,[]⟩,⟨13,4,[]⟩,⟨15,7,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,6,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 21758701107727079272068077968272522962809837797451260269730715296148178722516814392762463015670289825978965335857228732105908043427815677001715557451829614350756763765868125566636090936443460043867939057784509400985782214955006155564197502494497673268890909039883363111765498822758558440299644705330702191127719101299469313173687717024576491045604559447752531865176590591034388440192839632148417099925646309962702961544097409752216036049604897652376015171338510066387267181136575138595788244681167057600712485806271719256476372428263814993670116639734693909)] 8 11943382749680035751278595)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 21758701107727079272068077968272522962809837797451260269730715296148178722516814392762463015670289825978965335857228732105908043427815677001715557451829614350756763765868125566636090936443460043867939057784509400985782214955006155564197502494497673268890909039883363111765498822758558440299644705330702191127719101299469313173687717024576491045604559447752531865176590591034388440192839632148417099925646309962702961544097409752216036049604897652376015171338510066387267181136575138595788244681167057600712485806271719256476372428263814993670116639734693909)] 3 331495463)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 107 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09950

namespace NOTTKernel.R09950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,7,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09950
