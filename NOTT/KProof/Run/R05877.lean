import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,143],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055428692490,[],[[362607574916700000,4,6,7],[1267278106417000000000,5,3,7],[2268039645270000000000,5,7,8],[239904428198000,12,5,7],[2598702070948000000,27,9418],[61587436100000000,1,0],[61587436100000000,1,1],[61587436100000000,1,2],[61587436100000000,1,3],[61587436100000000,1,4],[61587436100000000,1,5],[61587436100000000,1,6],[61587436100000000,1,7],[61587436100000000,1,8]]⟩
def wire : List Int := (([9,6,-23089548156911,33,0,0,0,2654130763436,-15592212425688,0,1,1,0,3915250126243,-15592212425688,1,0,-1261119362807,2,1,1,2647972019826,0,1,0,6158743610,3,2,1,3909091382633,0,2,2,-2522238725614,1,12317487220,5,2,1,3909091382633,-15592212425688,1,1,12317487220,7,3,1,3902932639023] ++ ([0,2,5,18476230830,3,18476230830,9,2,1,1374535169799,-15592212425688,1,1,5081429912888,11,3,1,3900394385999,0,2,9,-7577577648600,3,26090989902,13,3,1,1368376426189,-15592212425688,2,9,18476230830,5,7622144869332,15,4,1,3894235642389,0,3,13,-10103436864800,11,24634974440,7,34787986536,23,4] ++ [1,4160752209953,0,1,7,-1031278283720,31,5,1,4152055213319,0,2,23,43484983170,15,-1289097854650,39,4,1,3656869467215,0,1,7,984252687232,47,5,1,3648172470581,0,2,39,43484983170,15,1230315859040,55,5,1,3914689038145,0,2,39,-1289097854650,23,1230315859040,63,6,1,3905992041511])) ++ (([0,3,55,52181979804,47,-1546917425580,31,1476379030848,87,5,1,264539402637,0,1,23,19481064036580,95,6,1,255842406003,0,2,87,52181979804,31,23377276843896,119,6,1,18476230829,0,2,87,1476379030848,55,23377276843896,127,7,1,9779234195,0,3,119,60878976438,95,1722442202656,63,27273489651212] ++ [139,4,1,4227436321092,0,1,11,-1308167740372,143,5,1,4221277577482,0,2,139,30793718050,15,-1635209675465,159,6,1,4479097148412,0,2,143,-1546917425580,31,-1962251610558,175,6,1,3975214405674,0,2,143,1476379030848,47,-1962251610558,191,7,1,4233033976604,0,3,175,-1804736996510,159,1722442202656]) ++ ([63,-2289293545651,223,7,1,582884341096,0,2,159,27273489651212,95,-2289293545651,255,8,1,336821169288,0,3,223,1968505374464,191,31169702458528,127,-2616335480744,399,6,1,3884456408194,0,1,143,2020927015728,415,7,1,4142275979124,0,2,399,-1804736996510,159,2357748185016,431,7,1,3638393236386,0,2] ++ [399,1722442202656,175,2357748185016,447,8,1,3896212807316,0,3,431,-2062556567440,415,1968505374464,191,2694569354304,479,8,1,246063171808,0,2,415,31169702458528,223,2694569354304,511,9,1,0,0,3,479,2214568546272,447,35065915265844,255,3031390523592])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511],33,511,-23089548156911,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2654130763436,-15592212425688,17904495051820,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,3915250126243,-15592212425688,19222145513668,[(0, -1261119362807)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2647972019826,0,17898336308210,[(0, 6158743610)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3909091382633,0,20420575033824,[(2, -2522238725614),(1, 12317487220)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3909091382633,-15592212425688,20420575033824,[(1, 12317487220)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3902932639023,0,20402098802994,[(5, 18476230830),(3, 18476230830)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1374535169799,-15592212425688,14140715600780,[(1, 5081429912888)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3900394385999,0,24250311209190,[(9, -7577577648600),(3, 26090989902)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1368376426189,-15592212425688,14122239369950,[(9, 18476230830),(5, 7622144869332)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3894235642389,0,24225676234750,[(13, -10103436864800),(11, 24634974440),(7, 34787986536)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4160752209953,0,21433377086714,[(7, -1031278283720)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,4152055213319,0,25514774089400,[(23, 43484983170),(15, -1289097854650)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,3656869467215,0,22564113008532,[(7, 984252687232)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3648172470581,0,26141627268480,[(39, 43484983170),(15, 1230315859040)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3914689038145,0,23853210863182,[(39, -1289097854650),(23, 1230315859040)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,3905992041511,0,27688544694060,[(55, 52181979804),(47, -1546917425580),(31, 1476379030848)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,264539402637,0,1952313050134,[(23, 19481064036580)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,255842406003,0,2137497245504,[(87, 52181979804),(31, 23377276843896)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,18476230829,0,475934019286,[(87, 1476379030848),(55, 23377276843896)],[119,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,9779234195,0,415055042848,[(119, 60878976438),(95, 1722442202656),(63, 27273489651212)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,4227436321092,0,30666503844258,[(11, -1308167740372)],[139,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4221277577482,0,30635710126208,[(139, 30793718050),(15, -1635209675465)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4479097148412,0,32182627551788,[(143, -1546917425580),(31, -1962251610558)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,3975214405674,0,32396355985610,[(143, 1476379030848),(47, -1962251610558)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4233033976604,0,34201092982120,[(175, -1804736996510),(159, 1722442202656),(63, -2289293545651)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,582884341096,0,4909137900576,[(159, 27273489651212),(95, -2289293545651)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,336821169288,0,3031390523592,[(223, 1968505374464),(191, 31169702458528),(127, -2616335480744)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨27,3884456408194,0,31579534008290,[(143, 2020927015728)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4142275979124,0,33384271004800,[(399, -1804736996510),(159, 2357748185016)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3638393236386,0,33003358698404,[(399, 1722442202656),(175, 2357748185016)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3896212807316,0,35065915265844,[(431, -2062556567440),(415, 1968505374464),(191, 2694569354304)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,246063171808,0,2214568546272,[(415, 31169702458528),(223, 2694569354304)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 2214568546272),(447, 35065915265844),(255, 3031390523592)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(32, 366, 2212515589016730),(31, 69, 123814307460283),(30, 138, -3456694415930454),(29, 33, -781786305400473),(28, 33, -880043440234383),(27, 11, -278383296089015),(26, 159, 71503067856533),(25, 36, -121746930191702),(24, 72, -1985769974437278),(23, 22, -574220333611026),(22, 22, -633678497254110),(21, 11, -300613493262023),(20, 3, -80663114668155),(19, 51, -2631688491263),(18, 9, -22955965896057),(17, 14, -56035095625142),(16, 3, -18877542252841),(15, 28, -711960438829126),(14, 6, -148771221799136),(13, 11, -268262241972193),(12, 3, -71274141449725),(11, 11, -294464144594569),(10, 3, -77320734362581),(9, 8, -206961082344298),(8, 2, -67151391390542),(7, 3, -76738611447039),(6, 1, -34861450032518),(5, 3, -74226899511421),(4, 1, -39930562458186),(3, 2, -49943978171413),(2, 1, -23083389413301),(1, 1, -39942879945406),(0, 1, -38681760582599)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,29,[]⟩,⟨7,7,[]⟩,⟨9,12,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩]
def batchB011 : List Choice := [⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨87,55,[1,2,3,20,30,31,42]⟩,⟨95,4,[]⟩,⟨119,3,[]⟩,⟨127,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R05877

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05877

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05877

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05877

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05877

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05877

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R05877

namespace NOTTKernel.R05877
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,143],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05877
