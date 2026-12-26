import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,141],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082317883950,[],[[23587652642500000,7,6,7],[26503811673000000000,1,8],[2358765264250000000000,5,7,8],[2641234735750000,12,5,7],[91464315500000000,1,0],[91464315500000000,1,1],[91464315500000000,1,2],[91464315500000000,1,3],[91464315500000000,1,4],[91464315500000000,1,5],[91464315500000000,1,6],[91464315500000000,1,7]]⟩
def wire : List Int := (([9,6,-23496682046185,28,0,0,0,2723552619699,0,0,1,1,0,2714406188149,0,1,0,9146431550,2,1,1,2714406188149,0,1,0,9146431550,3,2,1,2705259756599,0,2,2,18292863100,1,18292863100,5,2,1,2705259756599,0,1,1,18292863100,7,3,1,2696113325049] ++ ([0,2,5,27439294650,3,27439294650,9,2,1,2705259756599,0,1,1,18292863100,11,3,1,2696113325049,0,2,9,27439294650,3,27439294650,13,3,1,5641149695729,0,2,9,-8807669817390,5,-8807669817390,15,4,1,5632003264179,0,3,13,36585726200,11,-11743559756520,7,-11743559756520,23,4] ++ [1,2686966893499,0,1,7,36585726200,31,5,1,5622856832629,0,2,23,-14679449695650,15,45732157750,55,5,1,36585726199,0,1,23,13251905836500,63,6,1,2972475665329,0,2,55,-17615339634780,31,15902287003800,95,6,1,2668674030400,0,1,31,17725096813374,127,7,1,18292863100,0,2])) ++ ([95,18552668171100,63,20679279615603,141,4,1,5914472735679,0,1,13,-1093292159800,143,5,1,5905326304129,0,2,141,45732157750,15,-1366615199750,159,6,1,5896179872579,0,2,143,54878589300,31,-1639938239700,191,7,1,3245798705279,0,2,159,18552668171100,63,-1913261279650,223,7,1,2941997070350,0,2] ++ ([159,20679279615603,95,-1913261279650,255,8,1,291615903050,0,3,223,21203049338400,191,23633462417832,127,-2186584319600,397,5,1,5622856832629,0,1,141,1458079515250,399,6,1,5613710401079,0,2,397,54878589300,143,1749695418300,415,7,1,5604563969529,0,2,399,64025020850,159,2041311321350,447,8,1,2954182802229] ++ [0,2,415,21203049338400,191,2332927224400,479,8,1,2650381167300,0,2,415,23633462417832,223,2332927224400,511,9,1,0,0,3,479,23853430505700,447,26587645220061,255,2624543127450])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,397,399,415,447,479,511],28,511,-23496682046185,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2723552619699,0,16845268940673,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,397,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2714406188149,0,16836122509123,[(0, 9146431550)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,397,399,415,447,479,511]⟩] [⟨2,2714406188149,0,16836122509123,[(0, 9146431550)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2705259756599,0,16817829646023,[(2, 18292863100),(1, 18292863100)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2705259756599,0,16817829646023,[(1, 18292863100)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,397,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2696113325049,0,16790390351373,[(5, 27439294650),(3, 27439294650)],[7,15,23,31,55,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2705259756599,0,25045335488204,[(1, 18292863100)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,397,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2696113325049,0,25017896193554,[(9, 27439294650),(3, 27439294650)],[11,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5641149695729,0,36798041676274,[(9, -8807669817390),(5, -8807669817390)],[13,15,31,63,95,127,141,143,159,191,223,255,397,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5632003264179,0,36761455950074,[(13, 36585726200),(11, -11743559756520),(7, -11743559756520)],[15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2686966893499,0,16753804625173,[(7, 36585726200)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5622856832629,0,36715723792324,[(23, -14679449695650),(15, 45732157750)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,36585726199,0,3501898788673,[(23, 13251905836500)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2972475665329,0,21117238423453,[(55, -17615339634780),(31, 15902287003800)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2668674030400,0,18990626978950,[(31, 17725096813374)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,18292863100,0,437958807850,[(95, 18552668171100),(63, 20679279615603)],[127,255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨16,5914472735679,0,44607482828503,[(13, -1093292159800)],[141,143,159,191,223,255,397,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,5905326304129,0,44561750670753,[(141, 45732157750),(15, -1366615199750)],[143,159,191,223,255,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5896179872579,0,44506872081453,[(143, 54878589300),(31, -1639938239700)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3245798705279,0,26258005545282,[(159, 18552668171100),(63, -1913261279650)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2941997070350,0,23827592465850,[(159, 20679279615603),(95, -1913261279650)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,291615903050,0,2624543127450,[(223, 21203049338400),(191, 23633462417832),(127, -2186584319600)],[255,511]⟩] (HAppend.hAppend (List.replicate 141 (default : Site)) [⟨22,5622856832629,0,47605796533682,[(141, 1458079515250)],[397,399,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,5613710401079,0,47550917944382,[(397, 54878589300),(143, 1749695418300)],[399,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5604563969529,0,47486892923532,[(399, 64025020850),(159, 2041311321350)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2954182802229,0,26587645220061,[(415, 21203049338400),(191, 2332927224400)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2650381167300,0,23853430505700,[(415, 23633462417832),(223, 2332927224400)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 23853430505700),(447, 26587645220061),(255, 2624543127450)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,397,399,415,447,479]⟩
def initial : Sparse.Cells := [(27, 225, 1982983858741989),(26, 65, -802776809852462),(25, 68, -1029737146466240),(24, 33, -1115902613205045),(23, 12, -399392238771180),(22, 2, -63824250426950),(21, 92, 215606989500643),(20, 32, -541432127616673),(19, 35, -695187614282395),(18, 21, -760146212432415),(17, 10, -353174699705830),(16, 2, -66740409457450),(15, 25, 1222575936791),(14, 11, -194504913035771),(13, 14, -297861775527980),(12, 3, -30459935682555),(11, 11, -389480977982885),(10, 3, -70215653192055),(9, 8, -275592832965880),(8, 2, -64553825137850),(7, 3, -70325410370655),(6, 1, -23469242751535),(5, 3, -70325410370655),(4, 1, -23469242751535),(3, 2, -46938485503070),(2, 1, -23487535614635),(1, 1, -23487535614635),(0, 1, -23496682046185)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨397,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06459

namespace NOTTKernel.R06459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06459

namespace NOTTKernel.R06459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06459

namespace NOTTKernel.R06459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06459

namespace NOTTKernel.R06459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06459

namespace NOTTKernel.R06459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06459

namespace NOTTKernel.R06459
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,141],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06459
