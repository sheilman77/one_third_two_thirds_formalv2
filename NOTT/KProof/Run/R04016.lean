import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,159],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068947192502,[],[[25420489112600000,3,5,6,5],[48728975544370000,7,6,7],[26068515294930000000,1,8],[2273706824110000000000,5,7,8],[76607991670000000,1,0],[76607991670000000,1,1],[76607991670000000,1,2],[76607991670000000,1,3],[76607991670000000,1,4],[76607991670000000,1,5],[76607991670000000,1,6],[76607991670000000,1,7]]⟩
def wire : List Int := (([9,2,-25630457420384,31,0,0,0,2668137922827,0,0,1,1,0,2660477123660,0,1,0,7660799167,2,1,1,2684118178535,0,1,0,-15980255708,3,2,1,2676457379368,0,2,2,15321598334,1,-31960511416,5,2,1,2652816324493,0,1,1,15321598334,7,3,1,2668796580201] ++ ([0,2,5,-47940767124,3,22982397501,9,2,1,2652816324493,0,1,1,15321598334,11,3,1,2668796580201,0,2,9,-47940767124,3,22982397501,13,3,1,2645155525326,0,2,9,22982397501,5,22982397501,15,4,1,6146001292300,0,3,13,-14003383067896,11,-13908818848396,7,-13908818848396,23,4] ++ [1,2661135781034,0,1,7,30643196668,31,5,1,6138340493133,0,2,23,-17386023560495,15,38303995835,34,2,1,2398611433368,0,1,2,571013490334,35,3,1,2390950634201,0,2,34,22982397501,3,856520235501,39,4,1,2383289835034,0,2,35,30643196668,7,1142026980668,43,4,1,2383289835034])) ++ (([0,2,35,30643196668,11,1142026980668,47,5,1,5860494547133,0,3,43,-17386023560495,39,-17386023560495,15,1427533725835,55,5,1,2375629035867,0,2,39,38303995835,23,1427533725835,63,6,1,5852833747966,0,3,55,-20863228272594,47,45964795002,31,1713040471002,95,6,1,300828343500,0,1,31,35025072897798] ++ [127,7,1,15321598333,0,2,95,1998547216169,63,40862585047431,143,5,1,6463824399350,0,1,15,-1589115535250,159,6,1,6456163600183,0,2,143,45964795002,31,-1906938642300,175,6,1,6178317654183,0,2,143,1713040471002,47,-1906938642300,191,7,1,6170656855016,0,3,175,53625594169,159,1998547216169]) ++ ([63,-2224761749350,223,7,1,618651450550,0,2,159,40862585047431,95,-2224761749350,255,8,1,333144705383,0,3,223,2284053961336,191,46700097197064,127,-2542584856400,415,7,1,6123018894800,0,1,159,2332012937681,447,8,1,5837512149633,0,2,415,2284053961336,191,2665157643064,479,8,1,285506745167,0,2] ++ [415,46700097197064,223,2665157643064,511,9,1,0,0,3,479,2569560706503,447,52537609346697,255,2998302348447])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511],31,511,-25630457420384,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2668137922827,0,20098998872564,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2660477123660,0,20091338073397,[(0, 7660799167)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2684118178535,0,20162261238022,[(0, -15980255708)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2676457379368,0,20146939639688,[(2, 15321598334),(1, -31960511416)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2652816324493,0,20076016475063,[(1, 15321598334)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2668796580201,0,20123957242187,[(5, -47940767124),(3, 22982397501)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2652816324493,0,23537240931454,[(1, 15321598334)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2668796580201,0,23608822753453,[(9, -47940767124),(3, 22982397501)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2645155525326,0,23514258533953,[(9, 22982397501),(5, 22982397501)],[13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6146001292300,0,37517641601849,[(13, -14003383067896),(11, -13908818848396),(7, -13908818848396)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2661135781034,0,20093314045519,[(7, 30643196668)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6138340493133,0,37479337606014,[(23, -17386023560495),(15, 38303995835)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2398611433368,0,20547003856888,[(2, 571013490334)],[34,35,39,43,47,55,63,127,175,191,255,447,511]⟩] (HAppend.hAppend [⟨13,2390950634201,0,20524021459387,[(34, 22982397501),(3, 856520235501)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2383289835034,0,20493378262719,[(35, 30643196668),(7, 1142026980668)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,2383289835034,0,23978243773985,[(35, 30643196668),(11, 1142026980668)],[43,47,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,5860494547133,0,41364267334480,[(43, -17386023560495),(39, -17386023560495),(15, 1427533725835)],[47,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2375629035867,0,20455074266884,[(39, 38303995835),(23, 1427533725835)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5852833747966,0,41318302539478,[(55, -20863228272594),(47, 45964795002),(31, 1713040471002)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,300828343500,0,2454264708216,[(31, 35025072897798)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,15321598333,0,455717492047,[(95, 1998547216169),(63, 40862585047431)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6463824399350,0,46143268192000,[(15, -1589115535250)],[143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,6456163600183,0,46097303396998,[(143, 45964795002),(31, -1906938642300)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6178317654183,0,49752025139680,[(143, 1713040471002),(47, -1906938642300)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6170656855016,0,49698399545511,[(175, 53625594169),(159, 1998547216169),(63, -2224761749350)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,618651450550,0,5234718349567,[(159, 40862585047431),(95, -2224761749350)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,333144705383,0,2998302348447,[(223, 2284053961336),(191, 46700097197064),(127, -2542584856400)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨27,6123018894800,0,49269657903567,[(159, 2332012937681)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,5837512149633,0,52537609346697,[(415, 2284053961336),(191, 2665157643064)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,285506745167,0,2569560706503,[(415, 46700097197064),(223, 2665157643064)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 2569560706503),(447, 52537609346697),(255, 2998302348447)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(30, 323, 2389069388340475),(29, 49, 114052633982413),(28, 106, -4125786858307952),(27, 19, -750506944276990),(26, 168, 202193752758389),(25, 30, -102696997776733),(24, 87, -3650545654242914),(23, 28, -1163203188456760),(22, 19, -794815190092929),(21, 8, -329132237169724),(20, 51, -46321842530212),(19, 11, -59798544342143),(18, 40, -1643010719463168),(17, 9, -220293557663911),(16, 20, -809636502209052),(15, 6, -148002588201034),(14, 6, -148002588201034),(13, 3, -74625274527646),(12, 1, -25075424185758),(11, 11, -445074346217921),(10, 3, -76803394615392),(9, 8, -316419312887724),(8, 2, -51168985250764),(7, 3, -76895324205396),(6, 1, -25607475022883),(5, 3, -76895324205396),(4, 1, -25607475022883),(3, 2, -51285873210391),(2, 1, -25646437676092),(1, 1, -25622796621217),(0, 1, -25630457420384)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04016

namespace NOTTKernel.R04016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04016

namespace NOTTKernel.R04016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04016

namespace NOTTKernel.R04016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04016

namespace NOTTKernel.R04016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04016

namespace NOTTKernel.R04016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04016

namespace NOTTKernel.R04016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,159],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04016
