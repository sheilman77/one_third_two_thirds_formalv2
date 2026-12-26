import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001906326568,[],[[628407155371200000,0,1,2],[163708355018400000,0,3,4],[170335162275300000,0,5,6],[375493273351000000,27,8688],[2382908210000000,1,0],[2382908210000000,1,1],[2382908210000000,1,2],[2382908210000000,1,3],[2382908210000000,1,4],[2382908210000000,1,5],[2382908210000000,1,6],[2382908210000000,1,7]]⟩
def wire : List Int := (([8,6,-6485154537247,24,0,0,0,377399599919,-2252959640106,0,1,1,0,377161309098,-2252959640106,1,0,238290821,2,1,1,377161309098,0,1,0,238290821,3,2,1,376923018277,0,2,2,476581642,1,476581642,5,2,1,376923018277,-2252959640106,1,1,6284548135354,7,3,1,376684727456] ++ [0,2,5,714872463,3,714872463,9,2,1,376923018277,-2252959640106,1,1,476581642,11,3,1,376684727456,0,2,9,714872463,3,714872463,13,3,1,376684727456,-2252959640106,2,9,6284786426175,5,714872463,15,4,1,376446436635,0,3,13,953163284,11,953163284,7,953163284,23,4]) ++ ([1,376446436635,0,1,7,1638036713468,31,5,1,376208145814,0,2,23,1191454105,15,1191454105,39,4,1,376446436635,0,1,7,953163284,47,5,1,376208145814,0,2,39,1191454105,15,1191454105,55,5,1,376208145814,0,2,39,1638275004289,23,1191454105,63,6,1,375969854993] ++ ([0,3,55,1429744926,47,1429744926,31,1429744926,87,5,1,376208145814,0,1,23,1704543076858,95,6,1,375969854993,0,2,87,1429744926,31,1704781367679,119,6,1,375969854993,0,2,87,1429744926,55,1429744926,127,7,1,375731564172,0,3,119,1668035747,95,1668035747,63,1668035747] ++ [215,6,1,476581642,0,1,87,2254389385032,223,7,1,238290821,0,2,215,1668035747,95,2630120949204,247,7,1,238290821,0,2,215,1668035747,119,2630120949204,255,8,1,0,0,3,247,1906326568,223,1906326568,127,3005852513376])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255],24,255,-6485154537247,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,377399599919,-2252959640106,3012524656364,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] [⟨1,377161309098,-2252959640106,3012286365543,[(0, 238290821)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,377161309098,0,3012286365543,[(0, 238290821)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨3,376923018277,0,3011809783901,[(2, 476581642),(1, 476581642)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,376923018277,-2252959640106,3011809783901,[(1, 6284548135354)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,376684727456,0,3011094911438,[(5, 714872463),(3, 714872463)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,376923018277,-2252959640106,3011809783901,[(1, 476581642)],[9,11,13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,376684727456,0,3011094911438,[(9, 714872463),(3, 714872463)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,376684727456,-2252959640106,3011094911438,[(9, 6284786426175),(5, 714872463)],[13,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,376446436635,0,3010141748154,[(13, 953163284),(11, 953163284),(7, 953163284)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,376446436635,0,2634648474803,[(7, 1638036713468)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,376208145814,0,3008950294049,[(23, 1191454105),(15, 1191454105)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,376446436635,0,3010141748154,[(7, 953163284)],[39,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,376208145814,0,3008950294049,[(39, 1191454105),(15, 1191454105)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,376208145814,0,2633457020698,[(39, 1638275004289),(23, 1191454105)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,375969854993,0,3007520549123,[(55, 1429744926),(47, 1429744926),(31, 1429744926)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,376208145814,0,2257963747347,[(23, 1704543076858)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,375969854993,0,2632027275772,[(87, 1429744926),(31, 1704781367679)],[95,127,223,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,375969854993,0,2632027275772,[(87, 1429744926),(55, 1429744926)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,375731564172,0,3005852513376,[(119, 1668035747),(95, 1668035747),(63, 1668035747)],[127,255]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨20,476581642,0,3574362315,[(87, 2254389385032)],[215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,238290821,0,1906326568,[(215, 1668035747),(95, 2630120949204)],[223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨22,238290821,0,1906326568,[(215, 1668035747),(119, 2630120949204)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(247, 1906326568),(223, 1906326568),(127, 3005852513376)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(23, 80, 26804173134411),(22, 12, 7674564963897),(21, 17, 14818177867042),(20, 3, 3623804702823),(19, 51, -149042331349176),(18, 9, -19625332389003),(17, 14, -25632324231878),(16, 3, -3139363452273),(15, 28, -103869744551392),(14, 6, -16498836641064),(13, 11, -46161095709404),(12, 3, -13164243333399),(11, 11, -41249845058852),(10, 3, -8252992682847),(9, 8, -33009958371160),(8, 2, -4905225757430),(7, 3, -19451174376963),(6, 1, -8737399304890),(5, 3, -13167102823251),(4, 1, -2453327751178),(3, 2, -12968879329568),(2, 1, -6484916246426),(1, 1, -8737875886532),(0, 1, -8738114177353)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,123,[]⟩]
def batchB001 : List Choice := [⟨3,62,[]⟩,⟨5,10,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,28,[]⟩,⟨11,14,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 111117512547949135551237961240211422728708471755871931929094946150883085774477104378588963917327809686448679216638787343925631553794466548009318615575059166751083254923826430678258840844289606124001876438510675365402799661020285588852503088663775069018113929172123719576672869499824466656459377839768618850766957712452132324986298209422620953634583367806699472735332573063711474612641412722626287881768039769942371968042436353570490854022778172766051550919566786763930611234881873000721339450612344059768350315643262448279351189114289986024857686472704795321035338524689980295078991087581714750797612099192980502271031313844247227964562583191575)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 16, 78848149543379601679336956173412099626838728975353681831934705835122940357250908404724778767861824767002141091237482263011275946235922994776703260828786678574779023484037033784645727363841203507197798069852719885419621710503182806363072776302789916186947294737535393337296024558802475351703856279163147606872283069560840164095312707401435288898172735020424265725456159955588612921329793777076475480721380367903345333563256456909323748458557927035340988372045092531266286012556857755000185630121841839916877472668511113114067184935734473942077764632599)] 1 63),(Sparse.frame 127 [(2251799813685248, 19, 111117512547949135551237961240211422728708471755871931929094946150883085774477104378588963917327809686448679216638787343925631553794466548009318615575059166751083254923826430678258840844289606124001876438510675365402799661020285588852503088663775069018113929172123719576672869499824466656459377839768618850766957712452132324986298209422620953634583367806699472735332573063711474612641412722626287881768039769942371968042436353570490854022778172766051550919566786763930611234881873000721339450612344059768350315643262448279351189114289986024857686472704795321035338524689980295078991087581714750797612099192980502271031313844247227964562583191575)] 8 9524350807201242383677451)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 123 :=
  Sparse.segment view sB000P00000_1 96 [] [] 27 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R06025

namespace NOTTKernel.R06025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06025
