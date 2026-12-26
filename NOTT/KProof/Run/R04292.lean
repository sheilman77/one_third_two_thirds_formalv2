import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022513701184,[],[[149334410920100000,4,3,4],[42533279454000000,7,4,5],[26202464667270000000,1,7],[1635895691320000000000,5,5,7],[28142126480000000,1,0],[28142126480000000,1,1],[28142126480000000,1,2],[28142126480000000,1,3],[28142126480000000,1,4],[28142126480000000,1,5],[28142126480000000,1,6]]⟩
def wire : List Int := (([8,2,-22633338468062,30,0,0,0,2639945955261,0,0,1,1,0,2745847193763,0,1,0,-105901238502,2,1,1,2637131742613,0,1,0,2814212648,3,2,1,5436093333265,0,2,2,-5597923181304,1,-5380492279004,5,2,1,2743032981115,0,1,1,5628425296,7,3,1,5541994571767] ++ ([0,2,5,-8396884771956,3,-317703715506,9,2,1,1140973420765,0,1,1,3209747545996,11,3,1,3831219560267,0,2,9,-8070738418506,3,4814621318994,13,3,1,1138159208117,0,2,9,8442637944,5,4814621318994,15,4,1,3937120798769,0,3,13,-11195846362608,11,-423604954008,7,6419495091992,23,4] ++ [1,1613316410941,0,1,7,15714712643304,31,5,1,8442637943,0,2,23,8024368864990,15,19643390804130,35,3,1,6414815683377,0,1,3,-2936167050336,39,4,1,6520716921879,0,2,35,-423604954008,7,-3914889400448,43,4,1,4809941910379,0,2,35,6419495091992,11,-3914889400448,47,5,1,4915843148881])) ++ (([0,3,43,-529506192510,39,8024368864990,15,-4893611750560,55,5,1,2592038761053,0,2,39,19643390804130,23,-4893611750560,63,6,1,987164988055,0,3,55,9629242637988,47,23572068964956,31,-5872334100672,75,4,1,3828405347619,0,1,11,11256850592,79,5,1,3934306586121,0,2,75,-529506192510,15,14071063240] ++ [95,6,1,5628425295,0,2,79,23572068964956,31,16885275888,107,5,1,4807127697731,0,2,75,-4893611750560,43,14071063240,111,6,1,4913028936233,0,3,107,-635407431012,79,-5872334100672,47,16885275888,127,7,1,984350775407,0,3,111,27500747125782,95,-6851056450784,63,19699488536,167,5,1,5536366146472]) ++ ([0,1,39,4921753877035,175,6,1,3931492373474,0,2,167,9629242637988,47,5906104652442,183,6,1,1607687985646,0,2,167,23572068964956,55,5906104652442,191,7,1,2814212648,0,3,183,11234116410986,175,27500747125782,63,6890455427849,239,7,1,3928678160826,0,2,175,19699488536,111,6890455427849,255,8] ++ [1,0,0,3,239,31429425286608,191,22513701184,127,7874806203256])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255],30,255,-22633338468062,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2639945955261,0,12600468415320,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,2745847193763,0,12706369653822,[(0, -105901238502)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩] [⟨2,2637131742613,0,18864089639844,[(0, 2814212648)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5436093333265,0,24462012821148,[(2, -5597923181304),(1, -5380492279004)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2743032981115,0,14302800788876,[(1, 5628425296)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5541994571767,0,24779716536654,[(5, -8396884771956),(3, -317703715506)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1140973420765,0,9496622107826,[(1, 3209747545996)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3831219560267,0,20260420878482,[(9, -8070738418506),(3, 4814621318994)],[11,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1138159208117,0,9488179469882,[(9, 8442637944),(5, 4814621318994)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3937120798769,0,20684025832490,[(13, -11195846362608),(11, -423604954008),(7, 6419495091992)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1613316410941,0,9065003893350,[(7, 15714712643304)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,8442637943,0,1040635028360,[(23, 8024368864990),(15, 19643390804130)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6414815683377,0,35761997617143,[(3, -2936167050336)],[35,39,43,47,55,63,107,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6520716921879,0,36185602571151,[(35, -423604954008),(7, -3914889400448)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4809941910379,0,29955531901479,[(35, 6419495091992),(11, -3914889400448)],[43,47,63,107,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4915843148881,0,30485038093989,[(43, -529506192510),(39, 8024368864990),(15, -4893611750560)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2592038761053,0,16542211767021,[(39, 19643390804130),(23, -4893611750560)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,987164988055,0,6912969129033,[(55, 9629242637988),(47, 23572068964956),(31, -5872334100672)],[63,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨18,3828405347619,0,24066312524918,[(11, 11256850592)],[75,79,95,107,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3934306586121,0,24595818717428,[(75, -529506192510),(15, 14071063240)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5628425295,0,1023749752472,[(79, 23572068964956),(31, 16885275888)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,4807127697731,0,34740145898026,[(75, -4893611750560),(43, 14071063240)],[107,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,4913028936233,0,35375553329038,[(107, -635407431012),(79, -5872334100672),(47, 16885275888)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,984350775407,0,7874806203256,[(111, 27500747125782),(95, -6851056450784),(63, 19699488536)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5536366146472,0,34828699077126,[(39, 4921753877035)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3931492373474,0,27523260826966,[(167, 9629242637988),(47, 5906104652442)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1607687985646,0,11256630112170,[(167, 23572068964956),(55, 5906104652442)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2814212648,0,22513701184,[(183, 11234116410986),(175, 27500747125782),(63, 6890455427849)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,3928678160826,0,31429425286608,[(175, 19699488536),(111, 6890455427849)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 31429425286608),(191, 22513701184),(127, 7874806203256)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(29, 229, 985196176157071),(28, 60, -1310864015643892),(27, 73, 199777846293871),(26, 13, -93568823855829),(25, 23, -488185334370435),(24, 5, -138317705153665),(23, 96, -547108067388396),(22, 37, -1078078620340198),(21, 8, -224341235650766),(20, 22, -84587186314634),(19, 11, -280038658949262),(18, 3, -74285396811596),(17, 37, -251975543546082),(16, 8, -120360300746480),(15, 18, -504323726150666),(14, 5, -135445358903690),(13, 5, -162926474538840),(12, 2, -62220513522958),(11, 11, -64027024014656),(10, 3, -40969944976610),(9, 8, -204277312066056),(8, 2, -37440039484898),(7, 3, -74319167363372),(6, 1, -19529492160568),(5, 3, -88114082906522),(4, 1, -22733611281268),(3, 2, -56348179422286),(2, 1, -22630524255414),(1, 1, -22739239706564),(0, 1, -22633338468062)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,13,[]⟩,⟨7,11,[]⟩,⟨9,22,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,11,[]⟩,⟨31,11,[1,2]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R04292

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04292

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04292

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04292

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04292

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04292

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R04292

namespace NOTTKernel.R04292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04292
