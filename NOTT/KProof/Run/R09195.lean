import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,23,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025619326353,[],[[48348038277900000,7,5,6],[51651961722100000000,32,8,100,997,9970,5],[28465918170000000,1,0],[28465918170000000,1,1],[28465918170000000,1,2],[28465918170000000,1,3],[28465918170000000,1,4],[28465918170000000,1,5],[28465918170000000,1,6],[28465918170000000,1,7],[28465918170000000,1,8]]⟩
def wire : List Int := (([9,7,-50049229867337,25,0,0,0,5190815498562,0,0,1,1,0,5187968906745,0,1,0,2846591817,2,1,0,5187968906745,0,1,0,2846591817,3,2,1,5185122314928,0,2,2,5693183634,1,5693183634,5,2,1,5185122314928,0,1,1,5693183634,7,3,1,5182275723111] ++ [0,2,5,8539775451,3,8539775451,11,3,1,6383966214509,0,1,3,-3596531698743,15,4,1,6381119622692,0,2,11,11386367268,7,-4795375598324,21,3,1,5182275723111,0,1,5,8539775451,23,4,1,5179429131294,0,2,21,11386367268,7,11386367268,31,5,1,6378273030875,0,2]) ++ ([23,-5994219497905,15,14232959085,47,5,1,341778711688,0,1,15,30196704555020,63,6,1,338932119871,0,2,47,17079550902,31,36236045466024,75,4,1,11215923450482,0,1,11,-19327828943892,79,5,1,11213076858665,0,2,75,14232959085,15,-24159786179865,95,6,1,11210230266848,0,2,79,17079550902] ++ ([31,-28991743415838,111,6,1,5173735947661,0,2,79,36236045466024,47,-28991743415838,127,7,1,5170889355844,0,3,111,19926142719,95,42275386377028,63,-33823700651811,151,5,1,5176582539477,0,1,23,14232959085,159,6,1,6375426439058,0,2,151,-7193063397486,31,17079550902,191,7,1,336085528054,0,2] ++ [159,42275386377028,63,19926142719,223,7,1,11207383675031,0,2,159,-33823700651811,95,19926142719,255,8,1,5168042764027,0,3,223,48314727288032,191,-38655657887784,127,22772734536,479,8,1,6039340911004,0,1,223,41344342112216,511,9,1,0,0,2,479,54354068199036,255,46512384876243])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479,511],25,511,-50049229867337,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5190815498562,0,33312141189678,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479,511]⟩] [⟨1,5187968906745,0,33309294597861,[(0, 2846591817)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5187968906745,0,33309294597861,[(0, 2846591817)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,5185122314928,0,33303601414227,[(2, 5693183634),(1, 5693183634)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5185122314928,0,33303601414227,[(1, 5693183634)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5182275723111,0,33295061638776,[(5, 8539775451),(3, 8539775451)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6383966214509,0,38101823604368,[(3, -3596531698743)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6381119622692,0,38090437237100,[(11, 11386367268),(7, -4795375598324)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5182275723111,0,38129865466565,[(5, 8539775451)],[21,23,31,63,95,127,151,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5179429131294,0,38118479099297,[(21, 11386367268),(7, 11386367268)],[23,31,63,95,127,151,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6378273030875,0,44112698597202,[(23, -5994219497905),(15, 14232959085)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,341778711688,0,7893732682080,[(15, 30196704555020)],[47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,338932119871,0,7876653131178,[(47, 17079550902),(31, 36236045466024)],[63,127,191,255,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,11215923450482,0,82805362178607,[(11, -19327828943892)],[75,79,95,111,127,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,11213076858665,0,82791129219522,[(75, 14232959085),(15, -24159786179865)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,11210230266848,0,88810543987807,[(79, 17079550902),(31, -28991743415838)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5173735947661,0,46555083753498,[(79, 36236045466024),(47, -28991743415838)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,5170889355844,0,46535157610779,[(111, 19926142719),(95, 42275386377028),(63, -33823700651811)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,5176582539477,0,42939049968001,[(23, 14232959085)],[151,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6375426439058,0,50132113365487,[(151, -7193063397486),(31, 17079550902)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,336085528054,0,7856726988459,[(159, 42275386377028),(63, 19926142719)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,11207383675031,0,94827112164275,[(159, -33823700651811),(95, 19926142719)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5168042764027,0,46512384876243,[(223, 48314727288032),(191, -38655657887784),(127, 22772734536)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨23,6039340911004,0,54354068199036,[(223, 41344342112216)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 54354068199036),(255, 46512384876243)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(24, 127, 377027545632375),(23, 29, -1259735014623077),(22, 98, -4497719135388406),(21, 29, -2458720935877341),(20, 27, -464772626727621),(19, 13, -724367679176016),(18, 4, -200026123960328),(17, 42, -1932606356016716),(16, 12, -550491939674117),(15, 16, -1294963966511286),(14, 7, -538434815041196),(13, 2, -145930101469042),(12, 14, -290263936451035),(11, 5, -120750725815899),(10, 9, -495723017583862),(9, 4, -200083055796668),(8, 1, -50032150316435),(7, 5, -271734248590999),(6, 2, -107274443581258),(5, 3, -150096450949305),(4, 1, -50040690091886),(3, 2, -100081380183772),(2, 1, -50046383275520),(1, 1, -50046383275520),(0, 1, -50049229867337)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[]⟩]
def batchB001 : List Choice := [⟨5,54,[]⟩,⟨7,39,[]⟩]
def batchB003 : List Choice := [⟨11,40,[]⟩,⟨15,27,[]⟩,⟨21,9,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,13,[]⟩,⟨63,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R09195

namespace NOTTKernel.R09195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09195
