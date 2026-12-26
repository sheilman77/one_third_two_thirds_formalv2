import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031511978584,[],[[60551683701700000,4,4,5],[39948854728050000,7,5,6],[21426591281590000000,1,7],[1856165341969000000000,5,6,7],[1404712217373000,13,3,5,6],[39389973230000000,1,0],[39389973230000000,1,1],[39389973230000000,1,2],[39389973230000000,1,3],[39389973230000000,1,4],[39389973230000000,1,5],[39389973230000000,1,6]]⟩
def wire : List Int := (([8,2,-16719828744151,30,0,0,0,2170232109418,0,0,1,1,0,2166293112095,0,1,0,3938997323,2,1,1,2166293112095,0,1,0,3938997323,3,2,1,2206435740507,0,2,2,-80285256824,1,-80285256824,5,2,1,5011448241007,0,1,1,-5690310257824,7,3,1,5095672495154] ++ ([0,2,5,-252672762441,3,-8667710263941,9,2,1,757641897399,0,1,1,2817302429392,11,3,1,797784525811,0,2,9,-120427885236,3,4225953644088,13,3,1,3602797026311,0,2,9,-8535465386736,5,4225953644088,15,4,1,3687021280458,0,3,13,-336897016588,11,-11556947018588,7,5634604858784,19,3] ++ [1,1552898280433,0,1,3,1960612380222,23,4,1,4442135035080,0,2,19,-11556947018588,7,2614149840296,27,4,1,144247065737,0,2,19,5634604858784,11,2614149840296,31,5,1,3033483820384,0,3,27,-14446183773235,23,7043256073480,15,3267687300370,39,4,1,2070066669416,0,1,7,12102423302952,47,5])) ++ (([1,661415454720,0,2,39,7043256073480,15,15128029128690,55,5,1,1416529209342,0,2,39,3267687300370,23,15128029128690,63,6,1,7877994646,0,3,55,8451907288176,47,3921224760444,31,18153634954428,69,3,1,5290064032551,0,1,5,-835847374632,71,4,1,5374288286698,0,2,69,-336897016588,7,-1114463166176] ++ [77,4,1,3881412817855,0,2,69,5634604858784,13,-1114463166176,79,5,1,3965637072002,0,3,77,-421121270735,71,7043256073480,15,-1393078957720,87,5,1,4720750826624,0,2,71,3267687300370,23,-1393078957720,95,6,1,3312099611928,0,3,87,8451907288176,79,3921224760444,31,-1671694749264,103,5,1,2348682460960]) ++ ([0,2,71,15128029128690,39,-1393078957720,111,6,1,940031246264,0,3,103,8451907288176,79,18153634954428,47,-1671694749264,119,6,1,1695145000886,0,3,103,3921224760444,87,18153634954428,55,-1671694749264,127,7,1,286493786190,0,4,119,9860558502872,111,4574762220518,95,21179240780166,63,-1950310540808,247,7,1,1408651214696] ++ [0,1,119,2005456503330,255,8,1,0,0,2,247,11269209717568,127,2291950289520])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255],30,255,-16719828744151,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2170232109418,0,9364054311680,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,2166293112095,0,9360115314357,[(0, 3938997323)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] [⟨2,2166293112095,0,10808909157465,[(0, 3938997323)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2206435740507,0,10889194414289,[(2, -80285256824),(1, -80285256824)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5011448241007,0,23155871123147,[(1, -5690310257824)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5095672495154,0,23408543885588,[(5, -252672762441),(3, -8667710263941)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,757641897399,0,6542812884965,[(1, 2817302429392)],[9,11,13,15,27,31,47,63,77,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,797784525811,0,6663240770201,[(9, -120427885236),(3, 4225953644088)],[11,15,27,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3602797026311,0,19053996621258,[(9, -8535465386736),(5, 4225953644088)],[13,15,31,47,63,77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3687021280458,0,19390893637846,[(13, -336897016588),(11, -11556947018588),(7, 5634604858784)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1552898280433,0,9683695788689,[(3, 1960612380222)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,4442135035080,0,23921576165578,[(19, -11556947018588),(7, 2614149840296)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,144247065737,0,4049090929905,[(19, 5634604858784),(11, 2614149840296)],[27,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3033483820384,0,18495274703140,[(27, -14446183773235),(23, 7043256073480),(15, 3267687300370)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2070066669416,0,11306120582636,[(7, 12102423302952)],[39,47,55,63,103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,661415454720,0,4262864509156,[(39, 7043256073480),(15, 15128029128690)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1416529209342,0,8793547036888,[(39, 3267687300370),(23, 15128029128690)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,7877994646,0,341639748712,[(55, 8451907288176),(47, 3921224760444),(31, 18153634954428)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,5290064032551,0,30109751910316,[(5, -835847374632)],[69,71,77,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5374288286698,0,30446648926904,[(69, -336897016588),(7, -1114463166176)],[71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3881412817855,0,24599226193731,[(69, 5634604858784),(13, -1114463166176)],[77,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3965637072002,0,25020347464466,[(77, -421121270735),(71, 7043256073480),(15, -1393078957720)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4720750826624,0,30306143746820,[(71, 3267687300370),(23, -1393078957720)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3312099611928,0,23471191069686,[(87, 8451907288176),(79, 3921224760444),(31, -1671694749264)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2348682460960,0,15318619798214,[(71, 15128029128690),(39, -1393078957720)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,940031246264,0,6866712510038,[(103, 8451907288176),(79, 18153634954428),(47, -1671694749264)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1695145000886,0,12152508792392,[(103, 3921224760444),(87, 18153634954428),(55, -1671694749264)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,286493786190,0,2291950289520,[(119, 9860558502872),(111, 4574762220518),(95, 21179240780166),(63, -1950310540808)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨28,1408651214696,0,11269209717568,[(119, 2005456503330)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 11269209717568),(127, 2291950289520)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(29, 160, 481637380069388),(28, 24, -139164999713250),(27, 136, 38636107186286),(26, 24, -187295955793170),(25, 33, -152298667897335),(24, 7, -81455470948502),(23, 42, -776056139324298),(22, 9, -212932835849226),(21, 15, -316995837095715),(20, 3, -60450667917588),(19, 4, -100508977196679),(18, 1, -23242047379284),(17, 37, -50700309902009),(16, 8, -70365378914290),(15, 11, -66926592944866),(14, 3, -37279373393423),(13, 18, -350922497892849),(12, 5, -49718923930204),(11, 5, -118529213065427),(10, 2, -29671125246860),(9, 8, -171801220801403),(8, 2, -40614299064736),(7, 3, -39159457921800),(6, 1, -13898587317436),(5, 3, -73586643302279),(4, 1, -22406200004652),(3, 2, -33592350007304),(2, 1, -16715889746828),(1, 1, -16715889746828),(0, 1, -16719828744151)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,18,[]⟩,⟨11,8,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩]
def batchB018 : List Choice := [⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB018)⟩
end NOTTKernel.R02531

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02531

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02531

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02531

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02531

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02531

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB018)
end NOTTKernel.R02531

namespace NOTTKernel.R02531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02531
