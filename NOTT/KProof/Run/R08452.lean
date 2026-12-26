import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055310557320,[],[[173957203672100000,4,4,5],[36033014535720000,7,5,6],[18085645464510000000,1,7],[1801650726786000000000,5,6,7],[1053825056135000,13,3,5,6],[69138196650000000,1,0],[69138196650000000,1,1],[69138196650000000,1,2],[69138196650000000,1,3],[69138196650000000,1,4],[69138196650000000,1,5],[69138196650000000,1,6]]⟩
def wire : List Int := (([8,7,-13872561562728,29,0,0,0,1856961284103,0,0,1,1,0,1850047464438,0,1,0,6913819665,2,1,0,1850047464438,0,1,0,6913819665,3,2,1,1843133644773,0,2,2,13827639330,1,13827639330,5,2,1,4667025792119,0,1,1,-5633956655362,7,3,1,4786752816728] ++ ([0,2,5,-359181073827,3,-8830857515865,11,3,1,782394768973,0,1,3,3182216627400,15,4,1,3726013940928,0,2,11,-11774476687820,7,4242955503200,21,3,1,2793899091460,0,1,5,5619380101977,23,4,1,2913626116069,0,2,21,-478908098436,7,7492506802636,31,5,1,1852887240269,0,2] ++ [23,5303694379000,15,9365633503295,39,4,1,2947693215789,0,1,7,7356238403756,47,5,1,1886954339989,0,2,39,5303694379000,15,9195298004695,55,5,1,1074566515130,0,2,39,9365633503295,23,9195298004695,63,6,1,13827639330,0,3,55,6364433254800,47,11238760203954,31,11034357605634,69,3,1,4660111972454])) ++ (([0,1,5,20741458995,71,4,1,4779838997063,0,2,69,-478908098436,7,27655278660,79,5,1,3719100121263,0,2,71,5303694379000,15,34569098325,85,4,1,2786985271795,0,2,69,7492506802636,21,27655278660,87,5,1,2906712296404,0,3,85,-598635123045,71,9365633503295,23,34569098325,95,6] ++ [1,1845973420604,0,3,87,6364433254800,79,11238760203954,31,41482917990,103,5,1,2940779396124,0,2,71,9195298004695,39,34569098325,111,6,1,1880040520324,0,3,103,6364433254800,79,11034357605634,47,41482917990,119,6,1,1067652695465,0,3,103,11238760203954,87,11034357605634,55,41482917990,127,7,1,6913819665]) ++ ([0,4,119,7425172130600,111,13111886904613,95,12873417206573,63,48396737655,215,6,1,2899798476739,0,1,87,41482917990,223,7,1,1839059600939,0,2,215,7425172130600,95,48396737655,247,7,1,1060738875800,0,2,215,12873417206573,119,48396737655,255,8,1,0,0,3,247,8485911006400,223,14712476807512] ++ [127,55310557320])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,215,223,247,255],29,255,-13872561562728,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1856961284103,0,11932179802479,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1850047464438,0,11925265982814,[(0, 6913819665)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,1850047464438,0,11925265982814,[(0, 6913819665)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,1843133644773,0,11911438343484,[(2, 13827639330),(1, 13827639330)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4667025792119,0,20803910558011,[(1, -5633956655362)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4786752816728,0,23155945357106,[(5, -359181073827),(3, -8830857515865)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,782394768973,0,8729221716084,[(3, 3182216627400)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3726013940928,0,20503698403904,[(11, -11774476687820),(7, 4242955503200)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2793899091460,0,15184530456034,[(5, 5619380101977)],[21,23,31,55,63,85,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2913626116069,0,15663438554470,[(21, -478908098436),(7, 7492506802636)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1852887240269,0,11138064900609,[(23, 5303694379000),(15, 9365633503295)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2947693215789,0,15833774053070,[(7, 7356238403756)],[39,47,55,63,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1886954339989,0,11342467498929,[(39, 5303694379000),(15, 9195298004695)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1074566515130,0,6468140549775,[(39, 9365633503295),(23, 9195298004695)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,13827639330,0,103707294975,[(55, 6364433254800),(47, 11238760203954),(31, 11034357605634)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4660111972454,0,25408711973145,[(5, 20741458995)],[69,71,79,85,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4779838997063,0,27880473796849,[(69, -478908098436),(7, 27655278660)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3719100121263,0,24167487967847,[(71, 5303694379000),(15, 34569098325)],[79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2786985271795,0,17916205170509,[(69, 7492506802636),(21, 27655278660)],[85,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2906712296404,0,18514840293554,[(85, -598635123045),(71, 9365633503295),(23, 34569098325)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1845973420604,0,12928727763893,[(87, 6364433254800),(79, 11238760203954),(31, 41482917990)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2940779396124,0,18719242891874,[(71, 9195298004695),(39, 34569098325)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1880040520324,0,13167197461933,[(103, 6364433254800),(79, 11034357605634),(47, 41482917990)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1067652695465,0,7480482687920,[(103, 11238760203954),(87, 11034357605634),(55, 41482917990)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6913819665,0,55310557320,[(119, 7425172130600),(111, 13111886904613),(95, 12873417206573),(63, 48396737655)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2899798476739,0,21359328212973,[(87, 41482917990)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1839059600939,0,14712476807512,[(215, 7425172130600),(95, 48396737655)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,1060738875800,0,8485911006400,[(215, 12873417206573),(119, 48396737655)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 8485911006400),(223, 14712476807512),(127, 55310557320)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(28, 172, 930847248032164),(27, 34, -70416924122300),(26, 38, -269632987058130),(25, 10, -131225254426050),(24, 100, 417771010577538),(23, 24, -69087363465700),(22, 24, -186923401827255),(21, 7, -91369472099759),(20, 28, -214014562592420),(19, 10, -131640083605950),(18, 2, -25838925154582),(17, 9, -161094757435863),(16, 4, -85098945913334),(15, 1, -19478862939430),(14, 24, 33289718130037),(13, 7, -35383085669939),(12, 8, -78651286869859),(11, 3, -43155425500180),(10, 9, -86446242196103),(9, 4, -57105752698424),(8, 1, -13880224296448),(7, 5, -97383434530154),(6, 2, -21339206952666),(5, 3, -65224140711448),(4, 1, -19499604398425),(3, 2, -27703640207466),(2, 1, -13865647743063),(1, 1, -13865647743063),(0, 1, -13872561562728)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08452

namespace NOTTKernel.R08452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08452

namespace NOTTKernel.R08452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08452

namespace NOTTKernel.R08452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08452

namespace NOTTKernel.R08452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08452

namespace NOTTKernel.R08452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08452

namespace NOTTKernel.R08452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08452
