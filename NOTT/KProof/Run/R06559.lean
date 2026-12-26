import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015449659731,[],[[50000000000000000,7,5,6],[1481407041649000000000,5,6,8],[3518592958351000000,27,9418],[17166288590000000,1,0],[17166288590000000,1,1],[17166288590000000,1,2],[17166288590000000,1,3],[17166288590000000,1,4],[17166288590000000,1,5],[17166288590000000,1,6],[17166288590000000,1,7],[17166288590000000,1,8]]⟩
def wire : List Int := (([9,6,-31570618327655,21,0,0,0,3534042618082,-21111557750106,0,1,1,0,3532325989223,-21111557750106,1,0,1716628859,2,1,1,3532325989223,0,1,0,1716628859,3,2,1,3530609360364,0,2,2,3433257718,1,3433257718,5,2,1,3530609360364,-21111557750106,1,1,3433257718,7,3,1,3528892731505] ++ [0,2,5,5149886577,3,5149886577,9,2,1,3530609360364,-21111557750106,1,1,3433257718,11,3,1,3528892731505,0,2,9,5149886577,3,5149886577,13,3,1,3528892731505,-21111557750106,2,9,5149886577,5,5149886577,15,4,1,3527176102646,0,3,13,6866515436,11,6866515436,7,6866515436,23,4]) ++ ([1,6251333144295,0,1,7,-10889761651160,31,5,1,6249616515436,0,2,23,8583144295,15,-13612202063950,63,6,1,5149886577,0,1,31,37466799773154,87,5,1,8286802432138,0,1,23,-10177346439215,95,6,1,8285085803279,0,2,87,10299773154,31,-12212815727058,127,7,1,2040619174420,0,2] ++ ([95,43711266402013,63,-14248285014901,191,7,1,3433257718,0,1,63,12016402013,255,8,1,2038902545561,0,2,191,-16283754302744,127,13733030872,351,7,1,6246183257718,0,1,95,14272317818927,383,8,1,1716628859,0,2,351,49955733030872,127,16311220364488,511,9,1,0,0,2,383,15449659731] ++ [255,18350122910049])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383,511],21,511,-31570618327655,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3534042618082,-21111557750106,25950149007112,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383,511]⟩] [⟨1,3532325989223,-21111557750106,25948432378253,[(0, 1716628859)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,3532325989223,0,25948432378253,[(0, 1716628859)],[2,3,7,11,15,23,31,63,87,95,127,191,255,351,383,511]⟩] [⟨3,3530609360364,0,25944999120535,[(2, 3433257718),(1, 3433257718)],[3,7,11,15,23,31,63,87,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3530609360364,-21111557750106,25944999120535,[(1, 3433257718)],[5,7,13,15,23,31,63,87,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3528892731505,0,25939849233958,[(5, 5149886577),(3, 5149886577)],[7,15,23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3530609360364,-21111557750106,25944999120535,[(1, 3433257718)],[9,11,13,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3528892731505,0,25939849233958,[(9, 5149886577),(3, 5149886577)],[11,15,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3528892731505,-21111557750106,25939849233958,[(9, 5149886577),(5, 5149886577)],[13,15,31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3527176102646,0,25932982718522,[(13, 6866515436),(11, 6866515436),(7, 6866515436)],[15,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6251333144295,0,39553767926767,[(7, -10889761651160)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6249616515436,0,39545184782472,[(23, 8583144295),(15, -13612202063950)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,5149886577,0,2078385009318,[(31, 37466799773154)],[63,127,191,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,8286802432138,0,60048236199386,[(23, -10177346439215)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,8285085803279,0,60037936426232,[(87, 10299773154),(31, -12212815727058)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2040619174420,0,16326670024219,[(95, 43711266402013),(63, -14248285014901)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,3433257718,0,2066368607305,[(63, 12016402013)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,2038902545561,0,18350122910049,[(191, -16283754302744),(127, 13733030872)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6246183257718,0,49971182690603,[(95, 14272317818927)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1716628859,0,15449659731,[(351, 49955733030872),(127, 16311220364488)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 15449659731),(255, 18350122910049)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(20, 75, 127916567919322),(19, 39, 124000733728089),(18, 14, -581029628156044),(17, 36, -657291127300040),(16, 11, -76382746081381),(15, 25, -402130409660275),(14, 14, -780842077621022),(13, 3, -157882279934628),(12, 11, -76514926503524),(11, 11, -488649724008218),(10, 3, -127350240616983),(9, 8, -252427616312520),(8, 2, -105343752609214),(7, 3, -94680955663503),(6, 1, -52677026191184),(5, 3, -94680955663503),(4, 1, -52677026191184),(3, 2, -63130936882156),(2, 1, -31568901698796),(1, 1, -52680459448902),(0, 1, -52682176077761)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,44,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,62,[]⟩,⟨11,7,[]⟩,⟨13,19,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB007))⟩
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB007))
end NOTTKernel.R06559

namespace NOTTKernel.R06559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06559
