import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023377557951,[],[[50000000000000000,7,6,7],[45879651922590000000,1,8],[414632314180000000000,5,7,8],[25975064390000000,1,0],[25975064390000000,1,1],[25975064390000000,1,2],[25975064390000000,1,3],[25975064390000000,1,4],[25975064390000000,1,5],[25975064390000000,1,6],[25975064390000000,1,7]]⟩
def wire : List Int := (([9,2,-45987340503687,29,0,0,0,4608745243771,0,0,1,1,0,4606147737332,0,1,0,2597506439,2,1,1,4606147737332,0,1,0,2597506439,3,2,1,4603550230893,0,2,2,5195012878,1,5195012878,5,2,1,4603550230893,0,1,1,5195012878,7,3,1,4600952724454] ++ ([0,2,5,7792519317,3,7792519317,9,2,1,4603550230893,0,1,1,5195012878,11,3,1,4600952724454,0,2,9,7792519317,3,7792519317,13,3,1,4600952724454,0,2,9,7792519317,5,7792519317,15,4,1,4598355218015,0,3,13,10390025756,11,10390025756,7,10390025756,23,4] ++ [1,6255737532195,0,1,7,-6619139230964,31,5,1,6253140025756,0,2,23,12987532195,15,-8273924038705,34,2,1,4603550230893,0,1,2,5195012878,35,3,1,4600952724454,0,2,34,7792519317,3,7792519317,39,4,1,4598355218015,0,2,35,10390025756,7,10390025756,43,4,1,4598355218015])) ++ ([0,2,35,10390025756,11,10390025756,47,5,1,4595757711576,0,3,43,12987532195,39,12987532195,15,12987532195,55,5,1,6253140025756,0,2,39,-8273924038705,23,12987532195,63,6,1,6250542519317,0,3,55,15585038634,47,-9928708846446,31,15585038634,95,6,1,7792519317,0,1,31,37472085038634] ++ ([127,7,1,5195012878,0,2,95,18182545073,63,43717432545073,151,5,1,10423875397396,0,1,23,-20840689326005,159,6,1,10421277890957,0,2,151,15585038634,31,-25008827191206,183,6,1,10421277890957,0,2,151,15585038634,55,-25008827191206,191,7,1,10418680384518,0,3,183,18182545073,159,18182545073] ++ [63,-29176965056407,223,7,1,4175930384518,0,2,159,43717432545073,95,-29176965056407,255,8,1,4173332878079,0,3,223,20780051512,191,49962780051512,127,-33345102921608,447,8,1,6245347506439,0,1,191,33386663024632,511,9,1,0,0,2,447,56208127557951,255,37559995902711])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511],29,511,-45987340503687,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4608745243771,0,33457211590495,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,4606147737332,0,33454614084056,[(0, 2597506439)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] [⟨2,4606147737332,0,33454614084056,[(0, 2597506439)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,4603550230893,0,33449419071178,[(2, 5195012878),(1, 5195012878)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4603550230893,0,33449419071178,[(1, 5195012878)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4600952724454,0,33441626551861,[(5, 7792519317),(3, 7792519317)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4603550230893,0,33449419071178,[(1, 5195012878)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4600952724454,0,33441626551861,[(9, 7792519317),(3, 7792519317)],[11,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4600952724454,0,33441626551861,[(9, 7792519317),(5, 7792519317)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4598355218015,0,33431236526105,[(13, 10390025756),(11, 10390025756),(7, 10390025756)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6255737532195,0,41718148097005,[(7, -6619139230964)],[23,31,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6253140025756,0,41705160564810,[(23, 12987532195),(15, -8273924038705)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,4603550230893,0,38034786756998,[(2, 5195012878)],[34,35,39,43,47,55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,4600952724454,0,38026994237681,[(34, 7792519317),(3, 7792519317)],[35,39,43,47,55,63,127,183,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,4598355218015,0,38016604211925,[(35, 10390025756),(7, 10390025756)],[39,47,55,63,127,183,191,255,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4598355218015,0,38016604211925,[(35, 10390025756),(11, 10390025756)],[43,47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4595757711576,0,38003616679730,[(43, 12987532195),(39, 12987532195),(15, 12987532195)],[47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6253140025756,0,47947910564810,[(39, -8273924038705),(23, 12987532195)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6250542519317,0,47932325526176,[(55, 15585038634),(47, -9928708846446),(31, 15585038634)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,7792519317,0,4233075526176,[(31, 37472085038634)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5195012878,0,4214892981103,[(95, 18182545073),(63, 43717432545073)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,10423875397396,0,81313793537930,[(23, -20840689326005)],[151,159,183,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,10421277890957,0,81298208499296,[(151, 15585038634),(31, -25008827191206)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,10421277890957,0,87540958499296,[(151, 15585038634),(55, -25008827191206)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,10418680384518,0,87522775954223,[(183, 18182545073),(159, 18182545073),(63, -29176965056407)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4175930384518,0,37580775954223,[(159, 43717432545073),(95, -29176965056407)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4173332878079,0,37559995902711,[(223, 20780051512),(191, 49962780051512),(127, -33345102921608)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨27,6245347506439,0,56208127557951,[(191, 33386663024632)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 56208127557951),(255, 37559995902711)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447]⟩
def initial : Sparse.Cells := [(28, 208, 498371376093064),(27, 66, -3170511659831318),(26, 142, -5374372801085346),(25, 25, -975286795248875),(24, 66, -5374031419457030),(23, 12, -928472900030496),(22, 14, -1086961133368912),(21, 3, -220294752066066),(20, 51, -622517322065025),(19, 11, -179423101890508),(18, 40, -2191991529973240),(17, 9, -483145458359478),(16, 20, -918967558142040),(15, 6, -275768192635782),(14, 6, -275768192635782),(13, 3, -137915266395159),(12, 1, -45979547984370),(11, 11, -591616037315482),(10, 3, -157772684088051),(9, 8, -367690923514376),(8, 2, -91943510930106),(7, 3, -137915266395159),(6, 1, -45979547984370),(5, 3, -137915266395159),(4, 1, -45979547984370),(3, 2, -91959095968740),(2, 1, -45984742997248),(1, 1, -45984742997248),(0, 1, -45987340503687)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,64,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,33,[]⟩]
def batchB004 : List Choice := [⟨9,41,[]⟩,⟨11,25,[]⟩,⟨13,24,[]⟩]
def batchB007 : List Choice := [⟨15,17,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨34,8,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,6,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R04075

namespace NOTTKernel.R04075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04075
