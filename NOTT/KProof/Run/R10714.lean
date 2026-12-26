import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039833805707,[],[[28547474472000000,7,5,6],[26323687006330000,7,6,7],[22586269442420000,7,7,8],[225425690792400000,6,8],[44259784120000000,1,0],[44259784120000000,1,1],[44259784120000000,1,2],[44259784120000000,1,3],[44259784120000000,1,4],[44259784120000000,1,5],[44259784120000000,1,6],[44259784120000000,1,7],[44259784120000000,1,8]]⟩
def wire : List Int := (([9,7,-21266932933868,28,0,0,0,2294090713628,0,0,1,1,0,2289664735216,0,1,0,4425978412,2,1,0,2289664735216,0,1,0,4425978412,3,2,1,3056266376233,0,2,2,-1533203282034,1,-1533203282034,5,2,1,2285238756804,0,1,1,8851956824,7,3,1,3051840397821] ++ ([0,2,5,-2299804923051,3,13277935236,15,4,1,3701689659952,0,1,7,-2599397048524,31,5,1,4406811159542,0,1,15,-3525607497950,63,6,1,838090255929,0,1,31,21412325421678,95,6,1,3970488687155,0,1,31,2617934834322,127,7,1,401767783542,0,2,95,24981046325291,63,3054257306709] ++ [143,5,1,3509623710940,0,1,15,960329745060,159,6,1,4214745210530,0,2,143,-4230728997540,31,1152395694072,191,7,1,646024306917,0,2,159,24981046325291,63,1344461643084,223,7,1,3778422738143,0,2,159,3054257306709,95,1344461643084,255,8,1,209701834530,0,3,223,28549767228904,191,3490579779096])) ++ ([127,1536527592096,259,3,1,2846564541703,0,1,3,629105503590,263,4,1,2842138563291,0,2,259,17703913648,7,838807338120,271,5,1,3491987825422,0,2,263,-3249246310655,15,1048509172650,287,6,1,4197109325012,0,2,271,-4230728997540,31,1258211007180,319,7,1,628388421399,0,2,287,24981046325291] ++ ([63,1467912841710,351,7,1,3760786852625,0,2,287,3054257306709,95,1467912841710,383,8,1,192065949012,0,3,351,28549767228904,319,3490579779096,127,1677614676240,399,6,1,3299921876410,0,2,271,1152395694072,143,1258211007180,415,7,1,4005043376000,0,3,399,-4935850497130,287,1344461643084,159,1467912841710,447,8] ++ [1,436322472387,0,3,415,28549767228904,319,1536527592096,191,1677614676240,479,8,1,3568720903613,0,3,415,3490579779096,351,1536527592096,223,1677614676240,511,9,1,0,0,4,479,32118488132517,447,3926902251483,383,1728593541108,255,1887316510770])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,259,263,271,287,319,351,383,399,415,447,479,511],28,511,-21266932933868,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2294090713628,0,19461259411446,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,259,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2289664735216,0,19456833433034,[(0, 4425978412)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,259,263,271,287,319,351,383,399,415,447,479,511]⟩] [⟨2,2289664735216,0,20227861052463,[(0, 4425978412)],[2,3,7,15,31,63,95,127,143,159,191,223,255,259,263,271,287,319,351,383,399,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3056266376233,0,21761064334497,[(2, -1533203282034),(1, -1533203282034)],[3,7,15,31,63,95,127,143,159,191,223,255,259,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2285238756804,0,19447981476210,[(1, 8851956824)],[5,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3051840397821,0,21747786399261,[(5, -2299804923051),(3, 13277935236)],[7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3701689659952,0,24347183447785,[(7, -2599397048524)],[15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4406811159542,0,27872790945735,[(15, -3525607497950)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,838090255929,0,6460465524057,[(31, 21412325421678)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3970488687155,0,28387254542639,[(31, 2617934834322)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,401767783542,0,3406208217348,[(95, 24981046325291),(63, 3054257306709)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3509623710940,0,26128213617617,[(15, 960329745060)],[143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4214745210530,0,30358942615157,[(143, -4230728997540),(31, 1152395694072)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,646024306917,0,5377896289866,[(159, 24981046325291),(63, 1344461643084)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3778422738143,0,30437083739674,[(159, 3054257306709),(95, 1344461643084)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,209701834530,0,1887316510770,[(223, 28549767228904),(191, 3490579779096),(127, 1536527592096)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,2846564541703,0,22737948250948,[(3, 629105503590)],[259,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,2842138563291,0,22720244337300,[(259, 17703913648),(7, 838807338120)],[263,271,287,319,351,383,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3491987825422,0,25969490647955,[(263, -3249246310655),(15, 1048509172650)],[271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4197109325012,0,30200219645495,[(271, -4230728997540),(31, 1258211007180)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,628388421399,0,5219173320204,[(287, 24981046325291),(63, 1467912841710)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3760786852625,0,30278360770012,[(287, 3054257306709),(95, 1467912841710)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,192065949012,0,1728593541108,[(351, 28549767228904),(319, 3490579779096),(127, 1677614676240)],[383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3299921876410,0,27540818983257,[(271, 1152395694072),(143, 1258211007180)],[399,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4005043376000,0,32476669480387,[(399, -4935850497130),(287, 1344461643084),(159, 1467912841710)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,436322472387,0,3926902251483,[(415, 28549767228904),(319, 1536527592096),(191, 1677614676240)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3568720903613,0,32118488132517,[(415, 3490579779096),(351, 1536527592096),(223, 1677614676240)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 32118488132517),(447, 3926902251483),(383, 1728593541108),(255, 1887316510770)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,259,263,271,287,319,351,383,399,415,447,479]⟩
def initial : Sparse.Cells := [(27, 160, 685945482616580),(26, 51, -1235720520525635),(25, 51, -48541515090981),(24, 28, -781901777562552),(23, 11, -261958651721890),(22, 34, 17177560973616),(21, 14, -360120425747534),(20, 14, -62542574781064),(19, 11, -318481460983816),(18, 8, -200916923859423),(17, 5, -110899704152335),(16, 2, -44333209467800),(15, 24, 10647271019428),(14, 9, -228044469405741),(13, 9, -40100563532181),(12, 6, -170763864512600),(11, 3, -74035526436583),(10, 6, -18789984667226),(9, 3, -79639533662647),(8, 3, -23256361900579),(7, 3, -87493338165613),(6, 3, -76916515671763),(5, 3, -69118324526191),(4, 1, -21253654998632),(3, 2, -45591420474980),(2, 1, -21262506955456),(1, 1, -21262506955456),(0, 1, -21266932933868)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10714

namespace NOTTKernel.R10714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10714

namespace NOTTKernel.R10714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10714

namespace NOTTKernel.R10714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10714

namespace NOTTKernel.R10714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10714

namespace NOTTKernel.R10714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10714

namespace NOTTKernel.R10714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10714
