import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062171325855,[],[[50000000000000000,7,5,6],[124614391760000000000,5,6,8],[243769280412000000000,26,8,20,177],[69079250950000000,1,0],[69079250950000000,1,1],[69079250950000000,1,2],[69079250950000000,1,3],[69079250950000000,1,4],[69079250950000000,1,5],[69079250950000000,1,6],[69079250950000000,1,7],[69079250950000000,1,8]]⟩
def wire : List Int := (([9,1,-41876822275424,23,0,0,0,4937556934095,0,0,1,1,1,4930649009000,0,1,0,6907925095,2,1,1,4930649009000,0,1,0,6907925095,3,2,1,4923741083905,0,2,2,13815850190,1,13815850190,5,2,1,4923741083905,0,1,1,13815850190,7,3,1,4916833158810] ++ [0,2,5,20723775285,3,20723775285,15,4,1,6277289625475,0,1,7,-5441825866660,23,4,1,4909925233715,0,1,7,27631700380,31,5,1,6270381700380,0,2,23,-6802282333325,15,34539625475,47,5,1,27631700380,0,1,15,31248289625475,63,6,1,20723775285,0,2,47,41447550570]) ++ ([31,37497947550570,79,5,1,11021152916860,0,1,15,-23719316456925,95,6,1,11014244991765,0,2,79,41447550570,31,-28463179748310,111,6,1,4771494991765,0,2,79,37497947550570,47,-28463179748310,127,7,1,4764587066670,0,3,111,48355475665,95,43747605475665,63,-33207043039695,159,6,1,6263473775285,0,1] ++ ([31,41447550570,191,7,1,13815850190,0,2,159,43747605475665,63,48355475665,223,7,1,11007337066670,0,2,159,-33207043039695,95,48355475665,255,8,1,4757679141575,0,3,223,49997263400760,191,-37950906331080,127,55263400760,351,7,1,6256565850190,0,1,95,33303753991025,383,8,1,6907925095,0,2] ++ [351,49997263400760,127,38061433132600,479,8,1,6249657925095,0,2,351,55263400760,223,38061433132600,511,9,1,0,0,3,479,56246921325855,383,62171325855,255,42819112274175])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511],23,511,-41876822275424,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4937556934095,0,30805920278715,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] [⟨1,4930649009000,0,30799012353620,[(0, 6907925095)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,4930649009000,0,30799012353620,[(0, 6907925095)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,4923741083905,0,30785196503430,[(2, 13815850190),(1, 13815850190)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4923741083905,0,30785196503430,[(1, 13815850190)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4916833158810,0,30764472728145,[(5, 20723775285),(3, 20723775285)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6277289625475,0,36206298594805,[(7, -5441825866660)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4909925233715,0,35612226636005,[(7, 27631700380)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6270381700380,0,42414508969330,[(23, -6802282333325),(15, 34539625475)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,27631700380,0,4958008969330,[(15, 31248289625475)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,20723775285,0,4916561418760,[(47, 41447550570),(31, 37497947550570)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,11021152916860,0,75669907484690,[(15, -23719316456925)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,11014244991765,0,81871209934120,[(79, 41447550570),(31, -28463179748310)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4771494991765,0,38171959934120,[(79, 37497947550570),(47, -28463179748310)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4764587066670,0,38123604458455,[(111, 48355475665),(95, 43747605475665),(63, -33207043039695)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6263473775285,0,48615811418760,[(31, 41447550570)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,13815850190,0,4868205943095,[(159, 43747605475665),(63, 48355475665)],[191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,11007337066670,0,92816375674935,[(159, -33207043039695),(95, 48355475665)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4757679141575,0,42819112274175,[(223, 49997263400760),(191, -37950906331080),(127, 55263400760)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨19,6256565850190,0,50059434726615,[(95, 33303753991025)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,6907925095,0,62171325855,[(351, 49997263400760),(127, 38061433132600)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,6249657925095,0,56246921325855,[(351, 55263400760),(223, 38061433132600)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 56246921325855),(383, 62171325855),(255, 42819112274175)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(22, 111, 747500365291221),(21, 24, -957368471020176),(20, 33, 71429310025068),(19, 9, -371468560035756),(18, 54, -2030770302092856),(17, 15, -1157318778580260),(16, 15, -134921305447620),(15, 6, -287309373668094),(14, 24, -920551895728416),(13, 6, -233971980636654),(12, 9, -671202345954981),(11, 3, -212989551145317),(10, 9, -110532763914501),(9, 3, -48086732898117),(8, 6, -287558058971514),(7, 3, -125423229073422),(6, 3, -141831601774542),(5, 3, -125506124174562),(4, 1, -41856098500139),(3, 2, -83712197000278),(2, 1, -41869914350329),(1, 1, -41869914350329),(0, 1, -41876822275424)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[]⟩]
def batchB001 : List Choice := [⟨2,46,[]⟩,⟨3,28,[]⟩]
def batchB003 : List Choice := [⟨5,23,[]⟩,⟨7,18,[]⟩,⟨15,16,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def batchB012 : List Choice := [⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB012))⟩
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB012))
end NOTTKernel.R07733

namespace NOTTKernel.R07733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07733
