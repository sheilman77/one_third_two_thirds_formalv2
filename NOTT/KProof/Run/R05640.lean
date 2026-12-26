import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077159405128,[],[[35865438636180000,7,5,6],[2015250080741000000000,5,6,7],[1413456136382000,12,3,6],[2984749919259000000,27,8688],[96449256410000000,1,0],[96449256410000000,1,1],[96449256410000000,1,2],[96449256410000000,1,3],[96449256410000000,1,4],[96449256410000000,1,5],[96449256410000000,1,6],[96449256410000000,1,7]]⟩
def wire : List Int := (([8,6,-22001036710103,30,0,0,0,3061909324386,-17908499515554,0,1,1,0,3052264398745,-17908499515554,1,0,9644925641,2,1,1,3052264398745,0,1,0,9644925641,3,2,1,3042619473104,0,2,2,19289851282,1,19289851282,5,2,1,5949305031148,-17908499515554,1,1,-5794081264806,7,3,1,5939660105507] ++ ([0,2,5,28934776923,3,-8691121897209,9,2,1,1629163336722,-17908499515554,1,1,2846202124046,11,3,1,1619518411081,0,2,9,28934776923,3,4269303186069,13,3,1,4526203969125,-17908499515554,2,9,-8691121897209,5,4269303186069,15,4,1,4516559043484,0,3,13,38579702564,11,-11588162529612,7,5692404248092,23,4] ++ [1,5930015179866,0,1,7,38579702564,31,5,1,4506914117843,0,2,23,7115505310115,15,48224628205,39,4,1,1452035838946,0,1,7,17950497066244,47,5,1,28934776923,0,2,39,7115505310115,15,22438121332805,55,5,1,1442390913305,0,2,39,48224628205,23,22438121332805,63,6,1,19289851282])) ++ (([0,3,55,8538606372138,47,57869553846,31,26925745599366,69,3,1,6909159944025,-17908499515554,1,5,-2879564738631,71,4,1,6899515018384,0,2,69,38579702564,7,-3839419651508,77,4,1,5486058882002,-17908499515554,2,69,5692404248092,13,-3839419651508,79,5,1,5476413956361,0,3,77,48224628205,71,7115505310115,15,-4799274564385] ++ [87,5,1,6889870092743,0,2,71,48224628205,23,-4799274564385,95,6,1,5466769030720,0,3,87,8538606372138,79,57869553846,31,-5759129477262,103,5,1,2411890751823,0,2,71,22438121332805,39,-4799274564385,111,6,1,988789689800,0,3,103,8538606372138,79,26925745599366,47,-5759129477262,119,6,1,2402245826182]) ++ ([0,3,103,57869553846,87,26925745599366,55,-5759129477262,127,7,1,979144764159,0,4,119,9961707434161,111,67514479487,95,31413369865927,63,-6718984390139,215,6,1,5910725328584,0,1,87,5874868584954,223,7,1,4487624266561,0,2,215,9961707434161,95,6854013349113,247,7,1,1423101062023,0,2,215,31413369865927] ++ [119,6854013349113,255,8,1,0,0,3,247,11384808496184,223,35900994132488,127,7833158113272])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255],30,255,-22001036710103,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3061909324386,-17908499515554,14906783906782,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,3052264398745,-17908499515554,14897138981141,[(0, 9644925641)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,3052264398745,0,16310595117523,[(0, 9644925641)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3042619473104,0,16291305266241,[(2, 19289851282),(1, 19289851282)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5949305031148,-17908499515554,26266980430261,[(1, -5794081264806)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5939660105507,0,26238045653338,[(5, 28934776923),(3, -8691121897209)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1629163336722,-17908499515554,12050936857095,[(1, 2846202124046)],[9,11,13,15,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1619518411081,0,12022002080172,[(9, 28934776923),(3, 4269303186069)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4526203969125,-17908499515554,23648744312348,[(9, -8691121897209),(5, 4269303186069)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4516559043484,0,23610164609784,[(13, 38579702564),(11, -11588162529612),(7, 5692404248092)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5930015179866,0,32090901428076,[(7, 38579702564)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4506914117843,0,28039919322499,[(23, 7115505310115),(15, 48224628205)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1452035838946,0,8287548587094,[(7, 17950497066244)],[39,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,28934776923,0,1172043276979,[(39, 7115505310115),(15, 22438121332805)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1442390913305,0,9652780095271,[(39, 48224628205),(23, 22438121332805)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,19289851282,0,1114173723133,[(55, 8538606372138),(47, 57869553846),(31, 26925745599366)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6909159944025,-17908499515554,38915980000266,[(5, -2879564738631)],[69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6899515018384,0,38877400297702,[(69, 38579702564),(7, -3839419651508)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,5486058882002,-17908499515554,34874642820330,[(69, 5692404248092),(13, -3839419651508)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5476413956361,0,34826418192125,[(77, 48224628205),(71, 7115505310115),(15, -4799274564385)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,6889870092743,0,44720611146799,[(71, 48224628205),(23, -4799274564385)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5466769030720,0,39246527979199,[(87, 8538606372138),(79, 57869553846),(31, -5759129477262)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2411890751823,0,16439278964897,[(71, 22438121332805),(39, -4799274564385)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,988789689800,0,7900672592759,[(103, 8538606372138),(79, 26925745599366),(47, -5759129477262)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2402245826182,0,17794865547433,[(103, 57869553846),(87, 26925745599366),(55, -5759129477262)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,979144764159,0,7833158113272,[(119, 9961707434161),(111, 67514479487),(95, 31413369865927),(63, -6718984390139)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5910725328584,0,42798178362111,[(87, 5874868584954)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4487624266561,0,35900994132488,[(215, 9961707434161),(95, 6854013349113)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,1423101062023,0,11384808496184,[(215, 31413369865927),(119, 6854013349113)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 11384808496184),(223, 35900994132488),(127, 7833158113272)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(29, 181, 1377118248316561),(28, 27, -64215524356257),(27, 40, -851862376478456),(26, 7, -193275794884070),(25, 114, -343213470458222),(24, 20, -227913585515936),(23, 33, -175332568834162),(22, 7, -91104536069308),(21, 33, -954500974154242),(20, 7, -234399874978748),(19, 15, -437586593797728),(18, 3, -137729452810309),(17, 4, -131227702972982),(16, 1, -48573537303453),(15, 28, -35438111111872),(14, 6, -56739703676792),(13, 11, -46947443312700),(12, 3, -35231494734391),(11, 11, -279802369040540),(10, 3, -88967246825431),(9, 8, -212567435171094),(8, 2, -87169480451932),(7, 3, -54521852377715),(6, 1, -37053689175970),(5, 3, -89082985933123),(4, 1, -45693972564822),(3, 2, -43944203866360),(2, 1, -21991391784462),(1, 1, -39899891300016),(0, 1, -39909536225657)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,12,[]⟩,⟨7,6,[]⟩,⟨9,48,[]⟩,⟨11,5,[]⟩]
def batchB006 : List Choice := [⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,12,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨69,2,[]⟩,⟨71,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R05640

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05640

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05640

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05640

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05640

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05640

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R05640

namespace NOTTKernel.R05640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05640
