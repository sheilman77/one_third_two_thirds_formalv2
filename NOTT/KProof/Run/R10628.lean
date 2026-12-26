import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3240000000000,32403460693024440,[1,1,1,2,1,3,3,3,3,6,3,9,3,9,6,24,3,12,9,45],[[515654780036148000000,0,5,6],[157030983665568000000,0,7,8],[10907056343304000000,2,1,2],[267482675177460000000,31],[6907802350726800000000,32,8,200,1849,9245,3],[3845214471600000000,1,0],[3845214471600000000,1,1],[3845214471600000000,1,2],[3845214471600000000,1,3],[3845214471600000000,1,4],[3845214471600000000,1,5],[3845214471600000000,1,6],[3845214471600000000,1,7],[3845214471600000000,1,8],[1,34,3,1,12036720382985700000000000],[1,34,5,1,24073440765971400000000000]]⟩
def wire : List Int := (([9,7,-4434618227766,20,0,0,0,427475667645,0,0,1,1,0,427356988186,0,1,0,118679459,2,1,0,360029479894,0,1,0,67446187751,3,2,1,359910800435,-3715037155243,2,2,237358918,1,134892375502,5,2,1,494565817019,-7430074310485,1,1,-134417657666,7,3,1,427119629268] ++ [0,2,5,202338563253,3,-201626486499,15,4,1,427000949809,0,1,7,474717836,31,5,1,426882270350,0,1,15,593397295,47,5,1,426882270350,0,1,15,593397295,63,6,1,426763590891,0,2,47,712076754,31,712076754,95,6,1,426763590891,0,1,31,1592239175631]) ++ ([127,7,1,426644911432,0,2,95,830756213,63,830756213,159,6,1,426763590891,0,1,31,712076754,191,7,1,426644911432,0,2,159,830756213,63,830756213,223,7,1,426644911432,0,2,159,1592357855090,95,830756213,255,8,1,426526231973,0,3,223,949435672,191,949435672] ++ [127,949435672,351,7,1,237358918,0,1,95,3470347153643,383,8,1,118679459,0,2,351,949435672,127,3896873385616,479,8,1,118679459,0,2,351,949435672,223,3412209855784,511,9,1,0,0,3,479,1068115131,383,1068115131,255,3838736087757]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511],20,511,-4434618227766,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,427475667645,0,3708353531697,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] [⟨1,427356988186,0,3775562360530,[(0, 118679459)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,360029479894,0,3640907343946,[(0, 67446187751)],[2,3,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] [⟨3,359910800435,-3715037155243,3640669985028,[(2, 237358918),(1, 134892375502)],[3,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,494565817019,-7430074310485,4044635034780,[(1, -134417657666)],[5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,427119629268,0,3842296471527,[(5, 202338563253),(3, -201626486499)],[7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,427000949809,0,3841821753691,[(7, 474717836)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,426882270350,0,3841228356396,[(15, 593397295)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,426882270350,0,3841228356396,[(15, 593397295)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,426763590891,0,3840516279642,[(47, 712076754),(31, 712076754)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,426763590891,0,3414108727128,[(31, 1592239175631)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,426644911432,0,3839685523429,[(95, 830756213),(63, 830756213)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,426763590891,0,3840516279642,[(31, 712076754)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,426644911432,0,3839685523429,[(159, 830756213),(63, 830756213)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,426644911432,0,3413277970915,[(159, 1592357855090),(95, 830756213)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,426526231973,0,3838736087757,[(223, 949435672),(191, 949435672),(127, 949435672)],[255,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨16,237358918,0,2017550803,[(95, 3470347153643)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,118679459,0,1068115131,[(351, 949435672),(127, 3896873385616)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,118679459,0,1068115131,[(351, 949435672),(223, 3412209855784)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 1068115131),(383, 1068115131),(255, 3838736087757)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(19, 45, 5311338577065),(18, 9, 4922778647925),(17, 12, 1318258061808),(16, 3, 1754589863595),(15, 24, -93081794656587),(14, 6, -17307918657390),(13, 9, -40285621875978),(12, 3, -13431032893965),(11, 9, -35511040579347),(10, 3, -8656451597334),(9, 6, -26862065787930),(8, 3, -13433169124227),(7, 3, -13433169124227),(6, 3, -13434949316112),(5, 3, -13436373469620),(4, 1, -11998991516458),(3, 2, -16096616164388),(2, 1, -4367172040015),(1, 1, -4434499548307),(0, 1, -4434618227766)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,58,[]⟩]
def batchB001 : List Choice := [⟨5,62,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,4,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩]
def batchB010 : List Choice := [⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB010))⟩
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB010))
end NOTTKernel.R10628

namespace NOTTKernel.R10628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10628
