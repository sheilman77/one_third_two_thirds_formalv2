import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035622885215,[],[[12668544227750000,7,3,4],[32736888846580000,7,4,5],[27657595138700000,7,5,6],[269369717869800000,6,6],[50889836020000000,1,0],[50889836020000000,1,1],[50889836020000000,1,2],[50889836020000000,1,3],[50889836020000000,1,4],[50889836020000000,1,5],[50889836020000000,1,6]]⟩
def wire : List Int := (([7,3,-21098403413692,30,0,0,0,2729320063908,0,0,1,1,1,4475849817380,0,1,0,-1746529753472,2,1,1,2724231080306,0,1,0,5088983602,3,2,1,4470760833778,0,2,2,-3493059506944,1,10177967204,5,2,1,4470760833778,0,1,1,10177967204,7,3,1,4780548516957] ++ ([0,2,5,-929363049537,3,-929363049537,15,4,1,3193728443800,0,1,7,6347280292628,23,4,1,1954949699191,0,1,7,11302395271064,31,5,1,368129626034,0,2,23,7934100365785,15,14127994088830,33,2,1,4291260677394,0,1,1,369178279972,35,3,1,4286171693792,0,2,33,15266950806] ++ [3,553767419958,37,3,1,4286171693792,0,2,33,15266950806,5,553767419958,39,4,1,4595959376971,0,3,37,-1239150732716,35,-1239150732716,7,738356559944,47,5,1,3009139303814,0,2,39,7934100365785,15,922945699930,55,5,1,1770360559205,0,2,39,14127994088830,23,922945699930,63,6,1,183540486048])) ++ (([0,3,55,9520920438942,47,16953592906596,31,1107534839916,65,2,1,4292309331332,0,1,1,367080972096,67,3,1,4287220347730,0,2,65,15266950806,3,550621458144,69,3,1,4287220347730,0,2,65,15266950806,5,550621458144,71,4,1,4597008030909,0,3,69,-1239150732716,67,-1239150732716,7,734161944192] ++ [79,5,1,3010187957752,0,2,71,7934100365785,15,917702430240,87,5,1,1771409213143,0,2,71,14127994088830,23,917702430240,95,6,1,184589139986,0,3,87,9520920438942,79,16953592906596,31,1101242916288,97,3,1,4107720191346,0,2,65,553767419958,33,550621458144,99,4,1,4102631207744,0,3]) ++ ([97,20355934408,67,738356559944,35,734161944192,101,4,1,4102631207744,0,3,97,20355934408,69,738356559944,37,734161944192,103,5,1,4412418890923,0,4,101,-1548938415895,99,-1548938415895,71,922945699930,39,917702430240,111,6,1,2825598817766,0,3,103,9520920438942,79,1107534839916,47,1101242916288,119,6,1,1586820073157] ++ [0,3,103,16953592906596,87,1107534839916,55,1101242916288,127,7,1,0,0,4,119,11107740512099,111,19779191724362,95,1292123979902,63,1284783402336])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,65,67,69,71,79,87,95,97,99,101,103,111,119,127],30,127,-21098403413692,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2729320063908,0,17211480306222,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,65,67,69,71,79,87,95,97,99,101,103,111,119,127]⟩] (HAppend.hAppend [⟨1,4475849817380,0,20709628796768,[(0, -1746529753472)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,65,67,69,71,79,87,95,97,99,101,103,111,119,127]⟩] [⟨2,2724231080306,0,17206391322620,[(0, 5088983602)],[2,3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4470760833778,0,20699450829564,[(2, -3493059506944),(1, 10177967204)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4470760833778,0,20699450829564,[(1, 10177967204)],[5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4780548516957,0,21628813879101,[(5, -929363049537),(3, -929363049537)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3193728443800,0,16520312331082,[(7, 6347280292628)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1954949699191,0,10326418608037,[(7, 11302395271064)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,368129626034,0,2392318242252,[(23, 7934100365785),(15, 14127994088830)],[31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4291260677394,0,23709814148198,[(1, 369178279972)],[33,35,37,39,47,55,63,97,99,101,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4286171693792,0,23694547197392,[(33, 15266950806),(3, 553767419958)],[35,39,47,55,63,99,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,4286171693792,0,23694547197392,[(33, 15266950806),(5, 553767419958)],[37,39,47,55,63,101,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4595959376971,0,24933697930108,[(37, -1239150732716),(35, -1239150732716),(7, 738356559944)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3009139303814,0,18238376308932,[(39, 7934100365785),(15, 922945699930)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1770360559205,0,10805703841278,[(39, 14127994088830),(23, 922945699930)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,183540486048,0,1284783402336,[(55, 9520920438942),(47, 16953592906596),(31, 1107534839916)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4292309331332,0,23717154725764,[(1, 367080972096)],[65,67,69,71,79,87,95,97,99,101,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4287220347730,0,23701887774958,[(65, 15266950806),(3, 550621458144)],[67,71,79,87,95,99,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,4287220347730,0,23701887774958,[(65, 15266950806),(5, 550621458144)],[69,71,79,87,95,101,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4597008030909,0,24941038507674,[(69, -1239150732716),(67, -1239150732716),(7, 734161944192)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3010187957752,0,18245716886498,[(71, 7934100365785),(15, 917702430240)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1771409213143,0,10813044418844,[(71, 14127994088830),(23, 917702430240)],[87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,184589139986,0,1292123979902,[(87, 9520920438942),(79, 16953592906596),(31, 1101242916288)],[95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,4107720191346,0,26532750937208,[(65, 553767419958),(33, 550621458144)],[97,99,101,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4102631207744,0,26512395002800,[(97, 20355934408),(67, 738356559944),(35, 734161944192)],[99,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,4102631207744,0,26512395002800,[(97, 20355934408),(69, 738356559944),(37, 734161944192)],[101,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4412418890923,0,28061333418695,[(101, -1548938415895),(99, -1548938415895),(71, 922945699930),(39, 917702430240)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2825598817766,0,19779191724362,[(103, 9520920438942),(79, 1107534839916),(47, 1101242916288)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1586820073157,0,11107740512099,[(103, 16953592906596),(87, 1107534839916),(55, 1101242916288)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(119, 11107740512099),(111, 19779191724362),(95, 1292123979902),(63, 1284783402336)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,65,67,69,71,79,87,95,97,99,101,103,111,119]⟩
def initial : Sparse.Cells := [(29, 160, 503250073512586),(28, 52, -390271798722464),(27, 52, -742084962191420),(26, 30, -695365768518852),(25, 6, -130351664029536),(24, 8, -176947504521366),(23, 2, -43849218204158),(22, 28, -21394346214487),(21, 11, -113926159438628),(20, 11, -178342654158296),(19, 8, -190566431767615),(18, 2, -44746718986078),(17, 3, -68782471464968),(16, 1, -22477852195068),(15, 28, -21272702357679),(14, 11, -113884213281108),(13, 11, -178300708000776),(12, 8, -190540215419165),(11, 2, -44741475716388),(10, 3, -68774082233464),(9, 1, -22475754887192),(8, 6, -26952636916209),(7, 3, -39136787672373),(6, 3, -54002132607681),(5, 3, -73043973485565),(4, 1, -22834755199960),(3, 2, -47421129136994),(2, 1, -21093314430090),(1, 1, -22844933167164),(0, 1, -21098403413692)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,2,[1]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨97,0,[]⟩,⟨99,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07623

namespace NOTTKernel.R07623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07623

namespace NOTTKernel.R07623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07623

namespace NOTTKernel.R07623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07623

namespace NOTTKernel.R07623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07623

namespace NOTTKernel.R07623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07623

namespace NOTTKernel.R07623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07623
