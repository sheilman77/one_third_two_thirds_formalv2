import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨32760000000000,327711731727481920,[1,1,1,2,1,3,2,5,3,8,5,13,8,21,21],[[7080698903094180000000,0,5,6],[8192358413419908000000,15],[110362250323962000000000,1,7],[139664659352400000000,1,0],[139664659352400000000,1,1],[139664659352400000000,1,2],[139664659352400000000,1,3],[139664659352400000000,1,4],[139664659352400000000,1,5],[139664659352400000000,1,6],[1,33,5,0,245770752402597240000000000],[1,34,5,1,245770752402597240000000000],[1,33,7,0,245770752402597240000000000],[1,34,7,1,81923584134199080000000000],[1,33,15,0,245770752402597240000000000],[1,34,15,1,49154150480519448000000000],[1,33,23,0,245770752402597240000000000],[1,34,23,1,81923584134199080000000000],[1,33,31,0,491541504805194480000000000],[1,34,31,1,61442688100649310000000000],[1,33,47,0,245770752402597240000000000],[1,34,47,1,49154150480519448000000000],[1,33,63,0,737312257207791720000000000],[1,34,63,1,56716327477522440000000000],[1,33,95,0,491541504805194480000000000],[1,34,95,1,61442688100649310000000000],[1,33,127,0,1228853762012986200000000000],[1,34,127,1,58516845810142200000000000],[1,33,255,0,1228853762012986200000000000],[1,34,255,1,58516845810142200000000000]]⟩
def wire : List Int := ([8,7,-1395238962862,15,0,0,0,339865393588,0,0,1,1,0,339439066789,0,1,0,426326799,2,1,0,339439066789,0,1,0,426326799,3,2,1,339012739990,0,2,2,852653598,1,852653598,5,2,1,339012739990,-7502159719249,1,1,852653598,7,3,1,338586413191] ++ ([-2500719906417,2,5,1278980397,3,1278980397,11,3,1,338586413191,0,1,3,1278980397,15,4,1,338160086392,-1500431943850,2,11,1705307196,7,1705307196,23,4,1,338160086392,-2500719906417,1,7,1705307196,31,5,1,337733759593,-1875539929813,2,23,2131633995,15,2131633995,47,5,1,337733759593,-1500431943850,1] ++ [15,2131633995,63,6,1,337307432794,-1731267627519,2,47,2557960794,31,2557960794,95,6,1,337307432794,-1875539929813,1,31,2163943462349,127,7,1,336881105995,-1786228504584,2,95,2984287593,63,2984287593,255,8,1,0,-1786228504584,1,127,2695048847960]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,95,127,255],15,255,-1395238962862,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,339865393588,0,2706985998332,[],[0,1,2,3,5,7,11,15,23,31,47,63,95,127,255]⟩] (HAppend.hAppend [⟨1,339439066789,0,2706559671533,[(0, 426326799)],[1,3,5,7,11,15,23,31,47,63,95,127,255]⟩] [⟨2,339439066789,0,2706559671533,[(0, 426326799)],[2,3,7,11,15,23,31,47,63,95,127,255]⟩])) (HAppend.hAppend [⟨3,339012739990,0,2705707017935,[(2, 852653598),(1, 852653598)],[3,7,11,15,23,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,339012739990,-7502159719249,2705707017935,[(1, 852653598)],[5,7,15,23,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,338586413191,-2500719906417,2704428037538,[(5, 1278980397),(3, 1278980397)],[7,15,23,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,338586413191,0,2704428037538,[(3, 1278980397)],[11,15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,338160086392,-1500431943850,2702722730342,[(11, 1705307196),(7, 1705307196)],[15,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,338160086392,-2500719906417,2702722730342,[(7, 1705307196)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,337733759593,-1875539929813,2700591096347,[(23, 2131633995),(15, 2131633995)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,337733759593,-1500431943850,2700591096347,[(15, 2131633995)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,337307432794,-1731267627519,2698033135553,[(47, 2557960794),(31, 2557960794)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,337307432794,-1875539929813,2698033135553,[(31, 2163943462349)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,336881105995,-1786228504584,2695048847960,[(95, 2984287593),(63, 2984287593)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,-1786228504584,0,[(127, 2695048847960)],[255]⟩])))))).toArray,[3,5,7,11,15,23,31,47,63,95,127]⟩
def initial : Sparse.Cells := [(14, 21, 7326973161046),(13, 21, -49269052646114),(12, 8, -8803524226728),(11, 13, -40528198458826),(10, 5, -14446380023635),(9, 8, -26115071925520),(8, 3, -11675086803867),(7, 5, -14457038193610),(6, 2, -2785362004136),(5, 3, -11680202725455),(4, 1, -8896119701714),(3, 2, -2787919964930),(2, 1, -1394812636063),(1, 1, -1394812636063),(0, 1, -1395238962862)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,57,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09769

namespace NOTTKernel.R09769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09769

namespace NOTTKernel.R09769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09769

namespace NOTTKernel.R09769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09769

namespace NOTTKernel.R09769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09769

namespace NOTTKernel.R09769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09769

namespace NOTTKernel.R09769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09769
