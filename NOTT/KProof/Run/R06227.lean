import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,127,127,511],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001280235913,[],[[910911509416900000,0,1,2],[44470612480200000,0,9,10],[446178781029000000,27,10840],[1163850830000000,1,0],[1163850830000000,1,1],[1163850830000000,1,2],[1163850830000000,1,3],[1163850830000000,1,4],[1163850830000000,1,5],[1163850830000000,1,6],[1163850830000000,1,7],[1163850830000000,1,8],[1163850830000000,1,9],[1163850830000000,1,10]]⟩
def wire : List Int := (([11,6,-8034110673446,30,0,0,0,447459016942,-4015609029261,0,1,1,0,447342631859,-4015609029261,1,0,116385083,2,1,1,447342631859,0,1,0,116385083,3,2,1,447226246776,0,2,2,232770166,1,232770166,5,2,1,447226246776,-4015609029261,1,1,9109347864335,7,3,1,447109861693] ++ ([0,2,5,349155249,3,349155249,9,2,1,447226246776,-4015609029261,1,1,232770166,11,3,1,447109861693,0,2,9,349155249,3,349155249,13,3,1,447109861693,-4015609029261,2,9,9109464249418,5,349155249,15,4,1,446993476610,0,3,13,465540332,11,465540332,7,465540332,23,4] ++ [1,446993476610,0,1,7,465540332,31,5,1,446877091527,0,2,23,581925415,15,581925415,39,4,1,446993476610,0,1,7,465540332,47,5,1,446877091527,0,2,39,581925415,15,581925415,55,5,1,446877091527,0,2,39,581925415,23,581925415,63,6,1,446760706444])) ++ ([0,3,55,698310498,47,698310498,31,698310498,95,6,1,446760706444,0,1,31,698310498,127,7,1,446644321361,0,2,95,814695581,63,814695581,159,6,1,446760706444,0,1,31,698310498,191,7,1,446644321361,0,2,159,814695581,63,814695581,223,7,1,446644321361] ++ ([0,2,159,814695581,95,814695581,255,8,1,446527936278,0,3,223,931080664,191,931080664,127,931080664,383,8,1,446527936278,0,1,127,931080664,511,9,1,446411551195,0,2,383,1047465747,255,1047465747,639,8,1,446527936278,0,1,127,931080664,767,9,1,446411551195] ++ [0,2,639,1047465747,255,1047465747,895,9,1,446411551195,0,2,639,1047465747,383,1047465747,1023,10,1,446295166112,0,3,895,1163850830,767,1163850830,511,1163850830,1535,10,1,116385083,0,1,511,4907657785922,2047,11,1,0,0,2,1535,1280235913,1023,4909246827232])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047],30,2047,-8034110673446,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,447459016942,-4015609029261,4914175350570,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] (HAppend.hAppend [⟨1,447342631859,-4015609029261,4914058965487,[(0, 116385083)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] [⟨2,447342631859,0,4914058965487,[(0, 116385083)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,447226246776,0,4913826195321,[(2, 232770166),(1, 232770166)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,447226246776,-4015609029261,4913826195321,[(1, 9109347864335)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,447109861693,0,4913477040072,[(5, 349155249),(3, 349155249)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,447226246776,-4015609029261,4913826195321,[(1, 232770166)],[9,11,13,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,447109861693,0,4913477040072,[(9, 349155249),(3, 349155249)],[11,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,447109861693,-4015609029261,4913477040072,[(9, 9109464249418),(5, 349155249)],[13,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,446993476610,0,4913011499740,[(13, 465540332),(11, 465540332),(7, 465540332)],[15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,446993476610,0,4913011499740,[(7, 465540332)],[23,31,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,446877091527,0,4912429574325,[(23, 581925415),(15, 581925415)],[31,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535,2047]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,446993476610,0,4913011499740,[(7, 465540332)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,1535,2047]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,446877091527,0,4912429574325,[(39, 581925415),(15, 581925415)],[47,63,127,191,255,383,511,639,767,895,1023,1535,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,446877091527,0,4912429574325,[(39, 581925415),(23, 581925415)],[55,63,127,191,255,383,511,639,767,895,1023,1535,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,446760706444,0,4911731263827,[(55, 698310498),(47, 698310498),(31, 698310498)],[63,127,191,255,383,511,639,767,895,1023,1535,2047]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,446760706444,0,4911731263827,[(31, 698310498)],[95,127,223,255,383,511,639,767,895,1023,1535,2047]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,446644321361,0,4910916568246,[(95, 814695581),(63, 814695581)],[127,255,383,511,639,767,895,1023,1535,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,446760706444,0,4911731263827,[(31, 698310498)],[159,191,223,255,511,767,1023,1535,2047]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,446644321361,0,4910916568246,[(159, 814695581),(63, 814695581)],[191,255,511,767,1023,1535,2047]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,446644321361,0,4910916568246,[(159, 814695581),(95, 814695581)],[223,255,511,767,1023,1535,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,446527936278,0,4909985487582,[(223, 931080664),(191, 931080664),(127, 931080664)],[255,511,767,1023,1535,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,446527936278,0,4909985487582,[(127, 931080664)],[383,511,895,1023,1535,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) (HAppend.hAppend [⟨23,446411551195,0,4908938021835,[(383, 1047465747),(255, 1047465747)],[511,1023,1535,2047]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,446527936278,0,4911458143809,[(127, 931080664)],[639,767,895,1023,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨25,446411551195,0,4910410678062,[(639, 1047465747),(255, 1047465747)],[767,1023,2047]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,446411551195,0,4910410678062,[(639, 1047465747),(383, 1047465747)],[895,1023,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,446295166112,0,4909246827232,[(895, 1163850830),(767, 1163850830),(511, 1163850830)],[1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨28,116385083,0,1280235913,[(511, 4907657785922)],[1535,2047]⟩]) (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨29,0,0,0,[(1535, 1280235913),(1023, 4909246827232)],[2047]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1535]⟩
def initial : Sparse.Cells := [(29, 495, 77578767555274),(28, 139, 21606792036779),(27, 356, -1691897847768004),(26, 78, -371196898250726),(25, 139, -660557640206379),(24, 39, -185639300289496),(23, 139, -660557640206379),(22, 39, -185639300289496),(21, 100, -475063937655716),(20, 22, -103805820851332),(19, 39, -185675612435392),(18, 11, -51911872077057),(17, 39, -185675612435392),(16, 11, -51911872077057),(15, 28, -133795513485994),(14, 6, -29975959194868),(13, 11, -51919553492535),(12, 3, -14989725373679),(11, 11, -51919553492535),(10, 3, -14989725373679),(9, 8, -36936229298421),(8, 2, -5879812596080),(7, 3, -24100237088844),(6, 1, -12049370547458),(5, 3, -14991121994675),(4, 1, -2940255453289),(3, 2, -16067523036394),(2, 1, -8033994288363),(1, 1, -12049603317624),(0, 1, -12049719702707)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,92,[]⟩]
def batchB001 : List Choice := [⟨3,25,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩,⟨511,0,[]⟩,⟨639,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1535,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06227

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06227

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06227

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06227

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06227

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06227

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06227

namespace NOTTKernel.R06227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,127,127,511],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06227
