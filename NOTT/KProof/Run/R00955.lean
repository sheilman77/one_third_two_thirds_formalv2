import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018450384597,[],[[49226759899860000,7,4,5],[1982113294506000000000,5,5,8],[17401033367400000,26,6,5000,37427],[3382142659500000,26,7,20000,163707],[147028134774050000000,26,8,20,177],[20500427330000000,1,0],[20500427330000000,1,1],[20500427330000000,1,2],[20500427330000000,1,3],[20500427330000000,1,4],[20500427330000000,1,5],[20500427330000000,1,6],[20500427330000000,1,7],[20500427330000000,1,8]]⟩
def wire : List Int := (([9,4,-25706283709199,29,0,0,0,3113661100104,0,0,1,1,1,3111611057371,0,1,0,2050042733,2,1,1,3111611057371,0,1,0,2050042733,3,2,1,6315205426456,0,2,2,-6407188738170,1,-6407188738170,5,2,1,3109561014638,0,1,1,4100085466,7,3,1,6313155383723] ++ ([0,2,5,-9610783107255,3,6150128199,9,2,1,3109561014638,0,1,1,4100085466,11,3,1,6313155383723,0,2,9,-9610783107255,3,6150128199,13,3,1,3107510971905,0,2,9,6150128199,5,6150128199,15,4,1,6311105340990,0,3,13,-12814377476340,11,8200170932,7,8200170932,23,4] ++ [1,164898233693,0,1,7,24593028600120,31,5,1,162848190960,0,2,23,10250213665,15,30741285750150,35,3,1,7271604784697,0,1,3,-2869198074723,39,4,1,7269554741964,0,2,35,8200170932,7,-3825597432964,43,4,1,7269554741964,0,2,35,8200170932,11,-3825597432964,47,5,1,7267504699231])) ++ ([0,3,43,10250213665,39,10250213665,15,-4781996791205,55,5,1,1121297591934,0,2,39,30741285750150,23,-4781996791205,63,6,1,1119247549201,0,3,55,12300256398,47,36889542900180,31,-5738396149446,95,6,1,73792981390,0,1,31,534331257420,127,7,1,1030192339631,0,2,95,-6694795507687,63,623386466990] ++ ([159,6,1,93155295037,0,1,31,418157375538,191,7,1,1049554653278,0,2,159,-6694795507687,63,487850271461,223,7,1,4100085467,0,2,159,623386466990,95,487850271461,255,8,1,960499443708,0,3,223,-7651194865928,191,712441676560,127,557543167384,311,6,1,160798148226,0,1,55,5762996662248] ++ [319,7,1,158748105493,0,2,311,14350299131,63,6723496105956,383,8,1,69692895923,0,2,319,712441676560,127,7683995549664,447,8,1,89055209570,0,2,319,557543167384,191,7683995549664,511,9,1,0,0,3,447,801496886130,383,627236063307,255,8644494993372])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,311,319,383,447,511],29,511,-25706283709199,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3113661100104,0,17014127491054,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3111611057371,0,17012077448321,[(0, 2050042733)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] [⟨2,3111611057371,0,20217721860139,[(0, 2050042733)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,6315205426456,0,26624910598309,[(2, -6407188738170),(1, -6407188738170)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3109561014638,0,17007977362855,[(1, 4100085466)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6313155383723,0,26618760470110,[(5, -9610783107255),(3, 6150128199)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3109561014638,0,19948540058334,[(1, 4100085466)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6313155383723,0,32764967577407,[(9, -9610783107255),(3, 6150128199)],[11,15,31,43,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3107510971905,0,19942389930135,[(9, 6150128199),(5, 6150128199)],[13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6311105340990,0,32756767406475,[(13, -12814377476340),(11, 8200170932),(7, 8200170932)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,164898233693,0,2025731869990,[(7, 24593028600120)],[23,31,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,162848190960,0,2015481656325,[(23, 10250213665),(15, 30741285750150)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7271604784697,0,37866510622328,[(3, -2869198074723)],[35,39,43,47,55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7269554741964,0,37858310451396,[(35, 8200170932),(7, -3825597432964)],[39,47,55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7269554741964,0,44962966959668,[(35, 8200170932),(11, -3825597432964)],[43,47,63,127,191,255,319,383,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7267504699231,0,44952716746003,[(43, 10250213665),(39, 10250213665),(15, -4781996791205)],[47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1121297591934,0,7117024701246,[(39, 30741285750150),(23, -4781996791205)],[55,63,127,191,255,311,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1119247549201,0,8063173845823,[(55, 12300256398),(47, 36889542900180),(31, -5738396149446)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,73792981390,0,1481150398905,[(31, 534331257420)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1030192339631,0,8311231612971,[(95, -6694795507687),(63, 623386466990)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,93155295037,0,1616686594434,[(31, 418157375538)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1049554653278,0,8485492435794,[(159, -6694795507687),(63, 487850271461)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,4100085467,0,993300127444,[(159, 623386466990),(95, 487850271461)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,960499443708,0,8644494993372,[(223, -7651194865928),(191, 712441676560),(127, 557543167384)],[255,511]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨24,160798148226,0,1354028038998,[(55, 5762996662248)],[311,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,158748105493,0,1339677739867,[(311, 14350299131),(63, 6723496105956)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,69692895923,0,627236063307,[(319, 712441676560),(127, 7683995549664)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,89055209570,0,801496886130,[(319, 557543167384),(191, 7683995549664)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 801496886130),(383, 627236063307),(255, 8644494993372)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,311,319,383,447]⟩
def initial : Sparse.Cells := [(28, 304, 603185599866830),(27, 93, 118441786693541),(26, 93, 131704971541736),(25, 45, 29483999845694),(24, 8, -21221057922525),(23, 118, -799883731883984),(22, 22, -88882585141545),(21, 48, -304963442068305),(20, 11, -51192050982604),(19, 48, -298670690133030),(18, 11, -49914138281902),(17, 37, -198179100545201),(16, 8, -67325031220509),(15, 18, -676050103821688),(14, 5, -180943094156875),(13, 5, -180943094156875),(12, 2, -69961240958718),(11, 11, -55791782113522),(10, 3, -25742375440769),(9, 8, -276010443314948),(8, 2, -51387966905602),(7, 3, -99521461241129),(6, 1, -25700133581000),(5, 3, -99521461241129),(4, 1, -25700133581000),(3, 2, -64222844809272),(2, 1, -25704233666466),(1, 1, -25704233666466),(0, 1, -25706283709199)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,40,[]⟩]
def batchB002 : List Choice := [⟨3,39,[]⟩]
def batchB003 : List Choice := [⟨5,56,[]⟩]
def batchB004 : List Choice := [⟨7,54,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩,⟨13,14,[]⟩]
def batchB008 : List Choice := [⟨15,13,[]⟩,⟨23,69,[]⟩]
def batchB010 : List Choice := [⟨31,20,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨311,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB008 batchB010)))⟩
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB002 passB003)) (Sparse.both passB004 (Sparse.both passB008 passB010)))
end NOTTKernel.R00955

namespace NOTTKernel.R00955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00955
