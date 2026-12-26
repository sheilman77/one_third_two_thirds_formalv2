import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨49140000000000,491721814908799020,[1,1,1,2,1,3,3,1,4,7,3,10,3,10,6,26,10,36],[[9260449840754658000000,2,1,2],[2626994567297646000000,4,4,5],[702242986030513200000,7,5,6],[457767633728714400000000,1,7],[24487762093736760000000000,5,6,7],[4649082010194258000000,20],[402268636060200000000,1,0],[402268636060200000000,1,1],[402268636060200000000,1,2],[402268636060200000000,1,3],[402268636060200000000,1,4],[402268636060200000000,1,5],[402268636060200000000,1,6],[1,33,3,0,557889841223310960000000000],[1,34,3,1,278944920611655480000000000]]⟩
def wire : List Int := (([8,7,-13150557789115,18,0,0,0,3775555794135,0,0,1,1,0,3774737176642,0,1,0,818617493,2,1,0,5730322448,0,1,0,3769825471687,3,2,1,4911704955,-5676534810982,2,2,1637234986,1,7539650943374,5,2,1,4743576445887,0,1,1,-1937678538490,7,3,1,973750974200] ++ [0,2,5,11309476415061,3,-2906517807735,15,4,1,1865371582523,0,1,7,-3566482433292,21,3,1,4169245461321,0,1,5,1722992953698,23,4,1,399419989634,0,2,21,15079301886748,7,2297323938264,31,5,1,1291040597957,0,2,23,-4458103041615,15,2871654922830,47,5,1,575968219551,0,1]) ++ ([15,6447016814860,63,6,1,1637234985,0,2,47,3445985907396,31,7736420177832,79,5,1,2296965956800,0,1,15,-2157971871385,95,6,1,1722634972234,0,2,79,3445985907396,31,-2589566245662,111,6,1,1007562593828,0,2,79,7736420177832,47,-2589566245662,127,7,1,433231609262,0,3,111,4020316891962] ++ [95,9025823540804,63,-3021160619939,223,7,1,1289403362972,0,1,95,3032621264834,255,8,1,0,0,2,223,10315226903776,127,3465852874096]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,223,255],18,255,-13150557789115,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3775555794135,0,6885278227576,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩] [⟨1,3774737176642,0,10653466464277,[(0, 818617493)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,5730322448,0,3115452755889,[(0, 3769825471687)],[2,3,7,15,23,31,47,63,79,95,111,127,223,255]⟩] [⟨3,4911704955,-5676534810982,3113815520903,[(2, 1637234986),(1, 7539650943374)],[3,7,15,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4743576445887,0,17329809743699,[(1, -1937678538490)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,973750974200,0,6020333328638,[(5, 11309476415061),(3, -2906517807735)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1865371582523,0,10337694976413,[(7, -3566482433292)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,4169245461321,0,18802311277122,[(5, 1722992953698)],[21,23,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,399419989634,0,3723009390374,[(21, 15079301886748),(7, 2297323938264)],[23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,1291040597957,0,8181112431989,[(23, -4458103041615),(15, 2871654922830)],[31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,575968219551,0,3890678161553,[(15, 6447016814860)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1637234985,0,444692254157,[(47, 3445985907396),(31, 7736420177832)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2296965956800,0,15222589943890,[(15, -2157971871385)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1722634972234,0,12491676414900,[(79, 3445985907396),(31, -2589566245662)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1007562593828,0,7486169766058,[(79, 7736420177832),(47, -2589566245662)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,433231609262,0,3465852874096,[(111, 4020316891962),(95, 9025823540804),(63, -3021160619939)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,1289403362972,0,10315226903776,[(95, 3032621264834)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 10315226903776),(127, 3465852874096)],[255]⟩])))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(17, 36, 33565853597482),(16, 10, -79686682679490),(15, 26, -80011907487284),(14, 6, -42251518415239),(13, 10, -110012895327830),(12, 3, -41753523135242),(11, 10, -11916024304637),(10, 3, -15938557076507),(9, 7, -60470366195142),(8, 4, -15973311276085),(7, 1, -13364424756414),(6, 3, -35279607521087),(5, 3, -24580160221211),(4, 1, -15087417710112),(3, 2, -26342252932654),(2, 1, -9380732317428),(1, 1, -13149739171622),(0, 1, -13150557789115)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,65,[]⟩,⟨5,0,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB013 : List Choice := [⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R10118

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10118

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10118

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10118

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10118

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10118

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R10118

namespace NOTTKernel.R10118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10118
