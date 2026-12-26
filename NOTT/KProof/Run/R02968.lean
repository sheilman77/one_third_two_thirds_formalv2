import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,27,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001014372319,[],[[413472005155200000,0,2,3],[547967408037200000,0,3,4],[2789493963080000000,1,6],[1069100648470000000,1,7],[1267965400000000,1,0],[1267965400000000,1,1],[1267965400000000,1,2],[1267965400000000,1,3],[1267965400000000,1,4],[1267965400000000,1,5]]⟩
def wire : List Int := (([8,2,-6544715879034,23,0,0,0,386620240395,0,0,1,1,0,386493443855,0,1,0,126796540,2,1,1,386493443855,0,1,0,126796540,3,2,1,386366647315,0,2,2,253593080,1,253593080,5,2,1,386366647315,0,1,1,253593080,7,3,1,386239850775] ++ [0,2,5,380389620,3,380389620,9,2,1,386366647315,0,1,1,4134973644632,11,3,1,386239850775,0,2,9,380389620,3,4135100441172,13,3,1,386239850775,0,2,9,380389620,5,380389620,15,4,1,386113054235,0,3,13,507186160,11,507186160,7,507186160,19,3]) ++ ([1,386239850775,0,1,3,5480054469992,23,4,1,386113054235,0,2,19,507186160,7,5480181266532,27,4,1,386113054235,0,2,19,4135227237712,11,507186160,31,5,1,385986257695,0,3,27,633982700,23,633982700,15,633982700,39,4,1,386113054235,0,1,7,507186160,47,5] ++ ([1,385986257695,0,2,39,633982700,15,633982700,55,5,1,385986257695,0,2,39,5480308063072,23,633982700,63,6,1,385859461155,0,3,55,760779240,47,760779240,31,760779240,91,5,1,107163657927,0,1,27,1394746981540,95,6,1,107036861387,0,2,91,760779240,31,1673696377848] ++ [127,7,1,106910064847,0,2,95,887575780,63,1952645774156,191,7,1,278949396308,0,1,63,748370453929,255,8,1,0,0,2,191,2231595170464,127,855280518776])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,191,255],23,255,-6544715879034,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,386620240395,0,2531766420504,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,191,255]⟩] [⟨1,386493443855,0,2531639623964,[(0, 126796540)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,386493443855,0,2531639623964,[(0, 126796540)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,191,255]⟩] (HAppend.hAppend [⟨3,386366647315,0,2531386030884,[(2, 253593080),(1, 253593080)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,386366647315,0,2531386030884,[(1, 253593080)],[5,7,13,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,386239850775,0,2531005641264,[(5, 380389620),(3, 380389620)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,386366647315,0,2252563431116,[(1, 4134973644632)],[9,11,13,15,27,31,47,63,91,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,386239850775,0,2252183041496,[(9, 380389620),(3, 4135100441172)],[11,15,27,31,47,63,91,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,386239850775,0,2531005641264,[(9, 380389620),(5, 380389620)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,386113054235,0,2530498455104,[(13, 507186160),(11, 507186160),(7, 507186160)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,386239850775,0,2531005641264,[(3, 5480054469992)],[19,23,27,31,55,63,91,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,386113054235,0,2530498455104,[(19, 507186160),(7, 5480181266532)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,386113054235,0,2251675855336,[(19, 4135227237712),(11, 507186160)],[27,31,63,91,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,385986257695,0,2529864472404,[(27, 633982700),(23, 633982700),(15, 633982700)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,386113054235,0,2809321054872,[(7, 507186160)],[39,47,55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,385986257695,0,2808687072172,[(39, 633982700),(15, 633982700)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,385986257695,0,2808687072172,[(39, 5480308063072),(23, 633982700)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,385859461155,0,2807926292932,[(55, 760779240),(47, 760779240),(31, 760779240)],[63,127,191,255]⟩] (List.replicate 27 (default : Site))) (HAppend.hAppend [⟨18,107163657927,0,856928873796,[(27, 1394746981540)],[91,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,107036861387,0,856168094556,[(91, 760779240),(31, 1673696377848)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,106910064847,0,855280518776,[(95, 887575780),(63, 1952645774156)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,278949396308,0,2231595170464,[(63, 748370453929)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 2231595170464),(127, 855280518776)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,191]⟩
def initial : Sparse.Cells := [(22, 97, 15444208367227),(21, 37, -78419787941549),(20, 60, -40021856124952),(19, 23, -6180669274742),(18, 5, 5889443758034),(17, 37, -106109494736922),(16, 8, -8505118804496),(15, 11, -55432073034066),(14, 3, -19630343740902),(13, 18, -42200451730240),(12, 5, -1084291149666),(11, 5, -5318869166310),(10, 2, -2128562038844),(9, 8, -35808703102864),(8, 2, -8953190148036),(7, 3, -7227705144726),(6, 1, -2409615437862),(5, 3, -19631865299382),(4, 1, -6544335489414),(3, 2, -13088670978828),(2, 1, -6544589082494),(1, 1, -6544589082494),(0, 1, -6544715879034)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,52,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,65,[]⟩,⟨7,16,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩]
def batchB006 : List Choice := [⟨13,14,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R02968

namespace NOTTKernel.R02968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,27,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02968
