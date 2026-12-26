import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,79],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060163078719,[],[[13620939178800000,4,5,6],[672433682240000000000,5,3,6],[1334855974184000000000,5,6,7],[4196362621120000,12,4,6],[183006916533350000000,25,7,20,173],[75203848400000000,1,0],[75203848400000000,1,1],[75203848400000000,1,2],[75203848400000000,1,3],[75203848400000000,1,4],[75203848400000000,1,5],[75203848400000000,1,6],[75203848400000000,1,7]]⟩
def wire : List Int := (([8,4,-26233423946383,27,0,0,0,3720301409385,0,0,1,1,1,4385214706785,0,1,0,-664913297400,2,1,1,3712781024545,0,1,0,7520384840,3,2,1,4377694321945,0,2,2,-1329826594800,1,15040769680,5,2,1,4377694321945,0,1,1,15040769680,7,3,1,4380089980828] ++ ([0,2,5,-7186976649,3,-7186976649,9,2,1,4377598975372,0,1,1,15231462826,11,3,1,4370078590532,0,2,9,22561154520,3,22847194239,13,3,1,4370078590532,0,2,9,22561154520,5,22847194239,15,4,1,4372474249415,0,3,13,-9582635532,11,-9582635532,7,30462925652,23,4] ++ [1,176206974868,0,1,7,16815532023840,31,5,1,168591243455,0,2,23,38078657065,15,21019415029800,39,4,1,4226444160478,0,1,7,614583281400,47,5,1,4218828429065,0,2,39,38078657065,15,768229101750,55,5,1,22561154518,0,2,39,21019415029800,23,768229101750,63,6,1,14945423105])) ++ ([0,3,55,45694388478,47,25223298035760,31,921874922100,73,3,1,6695456293590,0,1,9,-6953571954654,75,4,1,6687935908750,0,2,73,30081539360,11,-9271429272872,77,4,1,6687935908750,0,2,73,30081539360,13,-9271429272872,79,5,1,6690331567633,0,3,77,-11978294415,75,-11978294415,15,-11589286591090] ++ ([95,6,1,2486448561673,0,2,79,25223298035760,31,-13907143909308,111,6,1,6536685747283,0,2,79,921874922100,47,-13907143909308,127,7,1,2332802741323,0,3,111,29427181041720,95,1075520742450,63,-16225001227526,207,6,1,4357528826310,0,1,79,13996816447938,223,7,1,153645820350,0,2,207,29427181041720] ++ [95,16329619189261,239,7,1,4203883005960,0,2,207,1075520742450,111,16329619189261,255,8,1,0,0,3,239,33631064047680,223,1229166562800,127,18662421930584])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,207,223,239,255],27,255,-26233423946383,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3720301409385,0,18737383030517,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,4385214706785,0,20074730010157,[(0, -664913297400)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,207,223,239,255]⟩] [⟨2,3712781024545,0,18729862645677,[(0, 7520384840)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4377694321945,0,20059689240477,[(2, -1329826594800),(1, 15040769680)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4377694321945,0,20059689240477,[(1, 15040769680)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4380089980828,0,20066876217126,[(5, -7186976649),(3, -7186976649)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4377598975372,0,24391689173946,[(1, 15231462826)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4370078590532,0,24369128019426,[(9, 22561154520),(3, 22847194239)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4370078590532,0,24369128019426,[(9, 22561154520),(5, 22847194239)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4372474249415,0,24378710654958,[(13, -9582635532),(11, -9582635532),(7, 30462925652)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,176206974868,0,3251344193286,[(7, 16815532023840)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,168591243455,0,3359295625158,[(23, 38078657065),(15, 21019415029800)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4226444160478,0,23502530121336,[(7, 614583281400)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4218828429065,0,27660718738818,[(39, 38078657065),(15, 768229101750)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,22561154518,0,2483115091536,[(39, 21019415029800),(23, 768229101750)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,14945423105,0,2437420703058,[(55, 45694388478),(47, 25223298035760),(31, 921874922100)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,6695456293590,0,42800187032766,[(9, -6953571954654)],[73,75,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6687935908750,0,42770105493406,[(73, 30081539360),(11, -9271429272872)],[75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,6687935908750,0,42770105493406,[(73, 30081539360),(13, -9271429272872)],[77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6690331567633,0,42782083787821,[(77, -11978294415),(75, -11978294415),(15, -11589286591090)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2486448561673,0,17558785752061,[(79, 25223298035760),(31, -13907143909308)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6536685747283,0,48089602972304,[(79, 921874922100),(47, -13907143909308)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2332802741323,0,18662421930584,[(111, 29427181041720),(95, 1075520742450),(63, -16225001227526)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4357528826310,0,30656347604520,[(79, 13996816447938)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,153645820350,0,1229166562800,[(207, 29427181041720),(95, 16329619189261)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4203883005960,0,33631064047680,[(207, 1075520742450),(111, 16329619189261)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 33631064047680),(223, 1229166562800),(127, 18662421930584)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(26, 162, 949529231449832),(25, 41, -894047906071487),(24, 41, 106360678774183),(23, 15, -348066382812029),(22, 80, -1185046750729264),(21, 26, -986684433316994),(20, 26, -411550752960374),(19, 15, -558018629531099),(18, 3, -106070448648296),(17, 4, -142874760883272),(16, 1, -33836677735611),(15, 28, -125581776469588),(14, 6, -45034489758622),(13, 11, -289515344615007),(12, 3, -79500134190296),(11, 11, -78903010963287),(10, 3, -30897287962976),(9, 8, -216275279209906),(8, 2, -53720993906301),(7, 3, -81253876868405),(6, 1, -26883105780957),(5, 3, -81343884034496),(4, 1, -26883296474103),(3, 2, -54439026630446),(2, 1, -26225903561543),(1, 1, -26898337243783),(0, 1, -26233423946383)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,25,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩]
def batchB010 : List Choice := [⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R01035

namespace NOTTKernel.R01035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,79],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01035
