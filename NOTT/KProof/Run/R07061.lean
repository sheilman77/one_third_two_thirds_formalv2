import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028869407784,[],[[158817205103800000,4,6,7],[41299350192160000,7,7,8],[42818929297460000000,25,8,100,943],[32077119760000000,1,0],[32077119760000000,1,1],[32077119760000000,1,2],[32077119760000000,1,3],[32077119760000000,1,4],[32077119760000000,1,5],[32077119760000000,1,6],[32077119760000000,1,7],[32077119760000000,1,8]]⟩
def wire : List Int := (([9,1,-37708066344237,30,0,0,0,4310762337527,0,0,1,1,1,4307554625551,0,1,0,3207711976,2,1,1,4307554625551,0,1,0,3207711976,3,2,1,4304346913575,0,2,2,6415423952,1,6415423952,5,2,1,5330842262602,0,1,1,-2046575274102,7,3,1,5327634550626] ++ ([0,2,5,9623135928,3,-3069862911153,11,3,1,4301139201599,0,1,3,9623135928,15,4,1,5324426838650,0,2,11,-4093150548204,7,12830847904,21,3,1,5327634550626,0,1,5,9623135928,23,4,1,5324426838650,0,2,21,12830847904,7,12830847904,31,5,1,5436838051990,0,2] ++ [23,-562056066700,15,-562056066700,43,4,1,4297931489623,0,1,11,12830847904,47,5,1,5321219126674,0,2,43,-5116438185255,15,16038559880,63,6,1,5549249265330,0,2,47,-1368180831936,31,-674467280040,95,6,1,3729839363661,0,1,31,10241992129974,127,7,1,3842250577001,0,2,95,-786878493380])) ++ (([63,11948990818303,191,7,1,1862164310835,0,1,63,25809594681465,255,8,1,155165622506,0,2,191,13655989506632,127,29496679635960,261,3,1,5175676640096,0,1,5,465496867518,263,4,1,5172468928120,0,2,261,12830847904,7,620662490024,271,5,1,5169261216144,0,2,263,16038559880,15,775828112530] ++ [277,4,1,5172468928120,0,2,261,12830847904,21,620662490024,279,5,1,5169261216144,0,3,277,16038559880,263,16038559880,23,775828112530,287,6,1,5281672429484,0,3,279,-674467280040,271,-674467280040,31,930993735036,303,6,1,5166053504168,0,2,271,19246271856,47,930993735036,319,7,1,5394083642824]) ++ ([0,3,303,-1596210970592,287,-786878493380,63,1086159357542,351,7,1,3574673741155,0,2,287,11948990818303,95,1086159357542,383,8,1,3687084954495,0,3,351,-899289706720,319,13655989506632,127,1241324980048,447,8,1,1706998688329,0,2,319,29496679635960,191,1241324980048,511,9,1,0,0,3,447,15362988194961] ++ [383,33183764590455,255,1396490602554])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511],30,511,-37708066344237,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4310762337527,0,34409532893220,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4307554625551,0,34406325181244,[(0, 3207711976)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511]⟩] [⟨2,4307554625551,0,34406325181244,[(0, 3207711976)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4304346913575,0,34399909757292,[(2, 6415423952),(1, 6415423952)],[3,7,11,15,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5330842262602,0,39532386502427,[(1, -2046575274102)],[5,7,15,21,23,31,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5327634550626,0,39522763366499,[(5, 9623135928),(3, -3069862911153)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4301139201599,0,34390286621364,[(3, 9623135928)],[11,15,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5324426838650,0,39509932518595,[(11, -4093150548204),(7, 12830847904)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5327634550626,0,39638382291815,[(5, 9623135928)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5324426838650,0,39625551443911,[(21, 12830847904),(7, 12830847904)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5436838051990,0,40187607510611,[(23, -562056066700),(15, -562056066700)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,4297931489623,0,34377455773460,[(11, 12830847904)],[43,47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5321219126674,0,39493893958715,[(43, -5116438185255),(15, 16038559880)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5549249265330,0,40862074790651,[(47, -1368180831936),(31, -674467280040)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3729839363661,0,30106291745134,[(31, 10241992129974)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3842250577001,0,30893170238514,[(95, -786878493380),(63, 11948990818303)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,1862164310835,0,15052480109186,[(63, 25809594681465)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,155165622506,0,1396490602554,[(191, 13655989506632),(127, 29496679635960)],[255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,5175676640096,0,43311572539969,[(5, 465496867518)],[261,263,271,277,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5172468928120,0,43298741692065,[(261, 12830847904),(7, 620662490024)],[263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5169261216144,0,43282703132185,[(263, 16038559880),(15, 775828112530)],[271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,5172468928120,0,43414360617381,[(261, 12830847904),(21, 620662490024)],[277,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,5169261216144,0,43398322057501,[(277, 16038559880),(263, 16038559880),(23, 775828112530)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5281672429484,0,44072789337541,[(279, -674467280040),(271, -674467280040),(31, 930993735036)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5166053504168,0,43263456860329,[(271, 19246271856),(47, 930993735036)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,5394083642824,0,44859667830921,[(303, -1596210970592),(287, -786878493380),(63, 1086159357542)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3574673741155,0,32284474883735,[(287, 11948990818303),(95, 1086159357542)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3687084954495,0,33183764590455,[(351, -899289706720),(319, 13655989506632),(127, 1241324980048)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,1706998688329,0,15362988194961,[(319, 29496679635960),(191, 1241324980048)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 15362988194961),(383, 33183764590455),(255, 1396490602554)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(29, 239, 741995035985831),(28, 76, -953991496999572),(27, 122, -3498016308075132),(26, 37, -1063976683211131),(25, 60, -2479819697975292),(24, 16, -643168479769800),(23, 28, -1129670502815964),(22, 10, -394853162780358),(21, 2, -78394254471352),(20, 9, -359550118634875),(19, 4, -158689541730228),(18, 1, -39285937038845),(17, 41, -79259656496725),(16, 16, -263833776862648),(15, 25, -771338702639189),(14, 9, -278653357525529),(13, 16, -676787291766088),(12, 7, -290308533726881),(11, 2, -75351978448954),(10, 9, -370831286695295),(9, 4, -160968910388178),(8, 1, -39741810770435),(7, 5, -204803871706817),(6, 2, -75377640144762),(5, 3, -121278423009359),(4, 1, -39751433906363),(3, 2, -75396886416618),(2, 1, -37704858632261),(1, 1, -37704858632261),(0, 1, -37708066344237)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,3,[1,2]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07061

namespace NOTTKernel.R07061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07061

namespace NOTTKernel.R07061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07061

namespace NOTTKernel.R07061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07061

namespace NOTTKernel.R07061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07061

namespace NOTTKernel.R07061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07061

namespace NOTTKernel.R07061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07061
