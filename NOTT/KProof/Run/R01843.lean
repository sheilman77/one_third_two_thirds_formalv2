import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,18],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006424327225,[],[[348346689951600000,0,2,3],[537824600733400000,0,3,4],[73206647711800000,0,5,6],[196149273780000000,1,5],[3884412107190000000,1,6],[9177610320000000,1,0],[9177610320000000,1,1],[9177610320000000,1,2],[9177610320000000,1,3],[9177610320000000,1,4]]⟩
def wire : List Int := ((([7,2,-6613185768048,35,0,0,0,412644943257,0,0,1,1,0,411727182225,0,1,0,917761032,2,1,1,411727182225,0,1,0,917761032,3,2,1,410809421193,0,2,2,1835522064,1,1835522064,5,2,1,410809421193,0,1,1,1835522064,7,3,1,409891660161] ++ [0,2,5,2753283096,3,2753283096,9,2,1,410809421193,0,1,1,3485302421580,11,3,1,409891660161,0,2,9,2753283096,3,3486220182612,13,3,1,409891660161,0,2,9,2753283096,5,2753283096,15,4,1,408973899129,0,3,13,3671044128,11,3671044128,7,3671044128,18,2]) ++ ([1,410809421193,0,1,2,5380081529398,19,3,1,409891660161,0,2,18,2753283096,3,5380999290430,23,4,1,408973899129,0,2,19,3671044128,7,5381917051462,27,4,1,408973899129,0,2,19,3487137943644,11,3671044128,31,5,1,408056138097,0,3,27,4588805160,23,4588805160,15,4588805160] ++ [34,2,1,392112254847,0,1,2,39229854756,35,3,1,391194493815,0,2,34,2753283096,3,58844782134,39,4,1,390276732783,0,2,35,3671044128,7,78459709512,43,4,1,390276732783,0,2,35,3487137943644,11,78459709512,47,5,1,389358971751,0,3,43,4588805160,39,4588805160])) ++ (([15,98074636890,50,3,1,391194493815,0,2,34,5380999290430,18,58844782134,51,4,1,390276732783,0,3,50,3671044128,35,5381917051462,19,78459709512,55,5,1,389358971751,0,3,51,4588805160,39,5382834812494,23,98074636890,59,5,1,389358971751,0,3,51,3488055704676,43,4588805160,27,98074636890] ++ [63,6,1,388441210719,0,4,59,5506566192,55,5506566192,47,5506566192,31,117689564268,82,3,1,22368210474,0,1,18,1897390109275,83,4,1,21450449442,0,2,82,3671044128,19,2285831319994,87,5,1,20532688410,0,2,83,4588805160,23,2674272530713,91,5,1,20532688410,0,2]) ++ ([83,3488055704676,27,2674272530713,95,6,1,19614927378,0,3,91,5506566192,87,5506566192,31,3062713741432,114,4,1,2753283096,0,2,82,78459709512,50,1553764842876,115,5,1,1835522064,0,3,114,4588805160,83,98074636890,51,1942206053595,119,6,1,917761032,0,3,115,5506566192,87,117689564268] ++ [55,2330647264314,123,6,1,917761032,0,3,115,3488973465708,91,117689564268,59,2330647264314,127,7,1,0,0,4,123,6424327224,119,6424327224,95,137304491646,63,2719088475033])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,82,83,87,91,95,114,115,119,123,127],35,127,-6613185768048,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,412644943257,0,2775755789397,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,82,83,87,91,95,114,115,119,123,127]⟩] (HAppend.hAppend [⟨1,411727182225,0,2793535194711,[(0, 917761032)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,411727182225,0,2774838028365,[(0, 917761032)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,82,83,87,91,95,114,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,410809421193,0,2791699672647,[(2, 1835522064),(1, 1835522064)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,410809421193,0,2810396838993,[(1, 1835522064)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,409891660161,0,2807643555897,[(5, 2753283096),(3, 2753283096)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,410809421193,0,2422873389306,[(1, 3485302421580)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,409891660161,0,2420120106210,[(9, 2753283096),(3, 3486220182612)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,409891660161,0,2826340722243,[(9, 2753283096),(5, 2753283096)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,408973899129,0,2822669678115,[(13, 3671044128),(11, 3671044128),(7, 3671044128)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,410809421193,0,1629129323586,[(2, 5380081529398)],[18,19,23,27,31,50,51,55,59,63,82,83,87,91,95,114,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨11,409891660161,0,2032596656523,[(18, 2753283096),(3, 5380999290430)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,408973899129,0,2435146228428,[(19, 3671044128),(7, 5381917051462)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,408973899129,0,2435146228428,[(19, 3487137943644),(11, 3671044128)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,408056138097,0,2836778039301,[(27, 4588805160),(23, 4588805160),(15, 4588805160)],[31,63,95,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,392112254847,0,2735608173609,[(2, 39229854756)],[34,35,39,43,47,50,51,55,59,63,114,115,119,123,127]⟩] [⟨16,391194493815,0,2732854890513,[(34, 2753283096),(3, 58844782134)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,390276732783,0,2729183846385,[(35, 3671044128),(7, 78459709512)],[39,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,390276732783,0,2341660396698,[(35, 3487137943644),(11, 78459709512)],[43,47,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,389358971751,0,2724595041225,[(43, 4588805160),(39, 4588805160),(15, 98074636890)],[47,63,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨20,391194493815,0,1570284541452,[(34, 5380999290430),(18, 58844782134)],[50,51,55,59,63,114,115,119,123,127]⟩] [⟨21,390276732783,0,1954136947011,[(50, 3671044128),(35, 5381917051462),(19, 78459709512)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,389358971751,0,2337071591538,[(51, 4588805160),(39, 5382834812494),(23, 98074636890)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,389358971751,0,2337071591538,[(51, 3488055704676),(43, 4588805160),(27, 98074636890)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,388441210719,0,2719088475033,[(59, 5506566192),(55, 5506566192),(47, 5506566192),(31, 117689564268)],[63,127]⟩]) (HAppend.hAppend (List.replicate 18 (default : Site)) [⟨25,22368210474,0,94979408088,[(18, 1897390109275)],[82,83,87,91,95,114,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,21450449442,0,110005530306,[(82, 3671044128),(19, 2285831319994)],[83,87,91,95,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨27,20532688410,0,124113891492,[(83, 4588805160),(23, 2674272530713)],[87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,20532688410,0,124113891492,[(83, 3488055704676),(27, 2674272530713)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨29,19614927378,0,137304491646,[(91, 5506566192),(87, 5506566192),(31, 3062713741432)],[95,127]⟩] (List.replicate 18 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,2753283096,0,16519698576,[(82, 78459709512),(50, 1553764842876)],[114,115,119,123,127]⟩] [⟨31,1835522064,0,11930893416,[(114, 4588805160),(83, 98074636890),(51, 1942206053595)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,917761032,0,6424327224,[(115, 5506566192),(87, 117689564268),(55, 2330647264314)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨33,917761032,0,6424327224,[(115, 3488973465708),(91, 117689564268),(59, 2330647264314)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨34,0,0,0,[(123, 6424327224),(119, 6424327224),(95, 137304491646),(63, 2719088475033)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,82,83,87,91,95,114,115,119,123]⟩
def initial : Sparse.Cells := [(34, 210, 304379160172768),(33, 45, 141544731807183),(32, 45, 49327673416971),(31, 15, 11928926869106),(30, 3, 1485812469607),(29, 40, 56409806244954),(28, 10, 31247417527913),(27, 10, 12547486554755),(26, 4, 3838069052201),(25, 1, 665203631657),(24, 80, -166500498414980),(23, 20, -1756055504416),(22, 20, -23021179428730),(21, 8, -9338668044502),(20, 2, -2365380557314),(19, 20, -95657944748520),(18, 6, -18349304222352),(17, 6, -39250105619448),(16, 3, -19673460274800),(15, 1, -6573038152260),(14, 20, -48749503990194),(13, 6, -2588509527270),(12, 6, -7354572902364),(11, 3, -3688299583566),(10, 1, -1232186477618),(9, 8, -38898197663760),(8, 2, -9731891504196),(7, 3, -9372636907020),(6, 1, -3126965585436),(5, 3, -19823037605568),(4, 1, -6610432484952),(3, 2, -13220864969904),(2, 1, -6612268007016),(1, 1, -6612268007016),(0, 1, -6613185768048)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,68,[]⟩]
def batchB001 : List Choice := [⟨3,30,[]⟩,⟨5,45,[23]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,10,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,16,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨82,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨114,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R01843

namespace NOTTKernel.R01843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,18],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01843
