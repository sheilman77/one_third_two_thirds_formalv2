import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,223],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072261563130,[],[[50000000000000000,7,5,6],[658907754033000000000,5,6,8],[217054612298350000000,26,8,20,177],[80290625700000000,1,0],[80290625700000000,1,1],[80290625700000000,1,2],[80290625700000000,1,3],[80290625700000000,1,4],[80290625700000000,1,5],[80290625700000000,1,6],[80290625700000000,1,7],[80290625700000000,1,8]]⟩
def wire : List Int := (([9,1,-37212499928388,21,0,0,0,4413353809097,0,0,1,1,1,4405324746527,0,1,0,8029062570,2,1,1,4405324746527,0,1,0,8029062570,3,2,1,4397295683957,0,2,2,16058125140,1,16058125140,5,2,1,4397295683957,0,1,1,16058125140,7,3,1,4389266621387] ++ [0,2,5,24087187710,3,24087187710,15,4,1,6282895312850,0,1,7,-7574514765852,23,4,1,4381237558817,0,1,7,32116250280,31,5,1,6274866250280,0,2,23,-9468143457315,15,40145312850,47,5,1,32116250280,0,1,15,31253895312850,63,6,1,24087187710,0,2,47,48174375420]) ++ ([31,37504674375420,79,5,1,9957050742214,0,1,15,-18370777146820,95,6,1,9949021679644,0,2,79,48174375420,31,-22044932576184,111,6,1,3706271679644,0,2,79,37504674375420,47,-22044932576184,127,7,1,3698242617074,0,3,111,56203437990,95,43755453437990,63,-25719088005548,159,6,1,6266837187710,0,1] ++ ([31,48174375420,191,7,1,16058125140,0,2,159,43755453437990,63,56203437990,223,7,1,9940992617074,0,2,159,-25719088005548,95,56203437990,255,8,1,3690213554504,0,3,223,50006232500560,191,-29393243434912,127,64232500560,479,8,1,6250779062570,0,1,223,29521708436032,511,9,1,0,0,2] ++ [479,56257011563130,255,33211921990536])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511],21,511,-37212499928388,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4413353809097,0,27650611291452,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨1,4405324746527,0,27642582228882,[(0, 8029062570)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,4405324746527,0,27642582228882,[(0, 8029062570)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨3,4397295683957,0,27626524103742,[(2, 16058125140),(1, 16058125140)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4397295683957,0,27626524103742,[(1, 16058125140)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4389266621387,0,27602436916032,[(5, 24087187710),(3, 24087187710)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6282895312850,0,35176951681884,[(7, -7574514765852)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4381237558817,0,31911412911719,[(7, 32116250280)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6274866250280,0,41379556369034,[(23, -9468143457315),(15, 40145312850)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,32116250280,0,3923056369034,[(15, 31253895312850)],[47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,24087187710,0,3874881993614,[(47, 48174375420),(31, 37504674375420)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,9957050742214,0,70837032304506,[(15, -18370777146820)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,9949021679644,0,77031607929086,[(79, 48174375420),(31, -22044932576184)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3706271679644,0,33332357929086,[(79, 37504674375420),(47, -22044932576184)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3698242617074,0,33276154491096,[(111, 56203437990),(95, 43755453437990),(63, -25719088005548)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6266837187710,0,47574131993614,[(31, 48174375420)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,16058125140,0,3818678555624,[(159, 43755453437990),(63, 56203437990)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,9940992617074,0,83218154491096,[(159, -25719088005548),(95, 56203437990)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3690213554504,0,33211921990536,[(223, 50006232500560),(191, -29393243434912),(127, 64232500560)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨19,6250779062570,0,56257011563130,[(223, 29521708436032)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(479, 56257011563130),(255, 33211921990536)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(20, 69, 540305895277080),(19, 15, -579942235621980),(18, 54, -1517050830036834),(17, 15, -1022767862162460),(16, 15, -99748954412598),(15, 6, -273608097045399),(14, 24, -705270429459936),(13, 6, -183404462017122),(12, 9, -595351068025683),(11, 3, -189328852396920),(10, 9, -89179408937049),(9, 3, -40454835017910),(8, 6, -273897143297919),(7, 3, -111396627908064),(6, 3, -134216520956460),(5, 3, -111492976658904),(4, 1, -37188412740678),(3, 2, -74376825481356),(2, 1, -37204470865818),(1, 1, -37204470865818),(0, 1, -37212499928388)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,18,[]⟩,⟨3,17,[]⟩,⟨5,17,[]⟩,⟨7,16,[]⟩]
def batchB005 : List Choice := [⟨15,14,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07738

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07738

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07738

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07738

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07738

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07738

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07738

namespace NOTTKernel.R07738
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,223],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07738
