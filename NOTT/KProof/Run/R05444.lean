import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011868471384,[],[[119484025503600000,4,3,4],[44025798724820000,7,4,5],[30103064455170000000,1,7],[1393756985888000000000,5,5,7],[14835589230000000,1,0],[14835589230000000,1,1],[14835589230000000,1,2],[14835589230000000,1,3],[14835589230000000,1,4],[14835589230000000,1,5],[14835589230000000,1,6]]⟩
def wire : List Int := (([8,2,-26300738611142,25,0,0,0,3020691357976,0,0,1,1,0,3106192169620,0,1,0,-85500811644,2,1,1,3019207799053,0,1,0,1483558923,3,2,1,5592726823891,0,2,2,-5147038049676,1,-4973069308542,5,2,1,3104708610697,0,1,1,2967117846,7,3,1,5678227635535] ++ ([0,2,5,-7720557074514,3,-256502434932,9,2,1,1822883985095,0,1,1,2566616369050,11,3,1,4309418639366,0,2,9,-7459603962813,3,3849924553575,13,3,1,1821400426172,0,2,9,4450676769,5,3849924553575,15,4,1,4394919451010,0,3,13,-10294076099352,11,-342003246576,7,5133232738100,23,4] ++ [1,1287758861294,0,1,7,17561875096964,31,5,1,4450676769,0,2,23,6416540922625,15,21952343871205,35,3,1,7206309165674,0,1,3,-4840747025349,39,4,1,7291809977318,0,2,35,-342003246576,7,-6454329367132,43,4,1,5923000981149,0,2,35,5133232738100,11,-6454329367132,47,5,1,6008501792793])) ++ ([0,3,43,-427504058220,39,6416540922625,15,-8067911708915,55,5,1,2901341203077,0,2,39,21952343871205,23,-8067911708915,63,6,1,1618033018552,0,3,55,7699849107150,47,26342812645446,31,-9681494050698,95,6,1,2967117846,0,1,31,8901353538,127,7,1,1616549459629,0,2,95,-11295076392481,63,10384912461] ++ ([167,5,1,5675260517689,0,1,39,8082747298145,175,6,1,4391952333164,0,2,167,7699849107150,47,9699296757774,183,6,1,1284791743448,0,2,167,26342812645446,55,9699296757774,191,7,1,1483558923,0,3,183,8983157291675,175,30733281419687,63,11315846217403,255,8,1,0,0,2,191,11868471384] ++ [127,12932395677032])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255],25,255,-26300738611142,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3020691357976,0,15790054644117,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,3106192169620,0,15875555455761,[(0, -85500811644)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,3019207799053,0,20221096173070,[(0, 1483558923)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,5592726823891,0,25368134222746,[(2, -5147038049676),(1, -4973069308542)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3104708610697,0,17154412963517,[(1, 2967117846)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5678227635535,0,25624636657678,[(5, -7720557074514),(3, -256502434932)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1822883985095,0,13308939086711,[(1, 2566616369050)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4309418639366,0,23256561262718,[(9, -7459603962813),(3, 3849924553575)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1821400426172,0,13304488409942,[(9, 4450676769),(5, 3849924553575)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4394919451010,0,23598564509294,[(13, -10294076099352),(11, -342003246576),(7, 5133232738100)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1287758861294,0,8062761560714,[(7, 17561875096964)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4450676769,0,1646220638089,[(23, 6416540922625),(15, 21952343871205)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7206309165674,0,40304663145462,[(3, -4840747025349)],[35,39,43,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7291809977318,0,40646666392038,[(35, -342003246576),(7, -6454329367132)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5923000981149,0,37243023276013,[(35, 5133232738100),(11, -6454329367132)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6008501792793,0,37670527334233,[(43, -427504058220),(39, 6416540922625),(15, -8067911708915)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2901341203077,0,18694322520833,[(39, 21952343871205),(23, -8067911708915)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1618033018552,0,11327714688787,[(55, 7699849107150),(47, 26342812645446),(31, -9681494050698)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,2967117846,0,1637319284551,[(31, 8901353538)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1616549459629,0,12932395677032,[(95, -11295076392481),(63, 10384912461)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend [⟨20,5675260517689,0,35337838408505,[(39, 8082747298145)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4391952333164,0,30745149891071,[(167, 7699849107150),(47, 9699296757774)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1284791743448,0,8995025763059,[(167, 26342812645446),(55, 9699296757774)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,1483558923,0,11868471384,[(183, 8983157291675),(175, 30733281419687),(63, 11315846217403)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 11868471384),(127, 12932395677032)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(24, 121, 129242479804940),(23, 73, 152618447072710),(22, 13, -89369705904242),(21, 23, -565349836734274),(20, 5, -149542790070285),(19, 48, -644997358176338),(18, 11, -86140921842843),(17, 37, -434994837777261),(16, 8, -149135353123379),(15, 18, -628893633839671),(14, 5, -167968598251739),(13, 5, -189956526561010),(12, 2, -72487095883921),(11, 11, -86238836731761),(10, 3, -44736810791649),(9, 8, -236370399677627),(8, 2, -46348520128332),(7, 3, -86384979742622),(6, 1, -23819623053736),(5, 3, -97422436082541),(4, 1, -26383272304940),(3, 2, -62805601833223),(2, 1, -26299255052219),(1, 1, -26386239422786),(0, 1, -26300738611142)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,21,[]⟩,⟨3,20,[]⟩,⟨5,36,[]⟩]
def batchB003 : List Choice := [⟨7,23,[]⟩,⟨9,29,[]⟩,⟨11,13,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,19,[10]⟩,⟨31,9,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R05444

namespace NOTTKernel.R05444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05444
