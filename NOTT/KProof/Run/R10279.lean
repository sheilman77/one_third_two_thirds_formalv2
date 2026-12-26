import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057363635457,[],[[5000000000000000,28,5,7,3],[25000000000000000000,32,8,200,1849,9245,3],[63737372730000000,1,0],[63737372730000000,1,1],[63737372730000000,1,2],[63737372730000000,1,3],[63737372730000000,1,4],[63737372730000000,1,5],[63737372730000000,1,6],[63737372730000000,1,7],[63737372730000000,1,8]]⟩
def wire : List Int := (([9,7,-39766832731564,25,0,0,0,5057363635457,0,0,1,1,0,5050989898184,0,1,0,6373737273,2,1,0,5050989898184,0,1,0,6373737273,3,2,1,5044616160911,0,2,2,12747474546,1,12747474546,5,2,1,5044616160911,0,1,1,12747474546,7,3,1,5038242423638] ++ [0,2,5,19121211819,3,19121211819,15,4,1,5031868686365,0,1,7,25494949092,23,4,1,5031868686365,0,1,7,25494949092,31,5,1,5025494949092,0,2,23,31868686365,15,31868686365,47,5,1,25494949092,0,1,15,25031868686365,63,6,1,19121211819,0,2,47,38242423638]) ++ ([31,30038242423638,79,5,1,5025494949092,0,1,15,31868686365,95,6,1,5019121211819,0,2,79,38242423638,31,38242423638,111,6,1,19121211819,0,2,79,30038242423638,47,38242423638,127,7,1,12747474546,0,3,111,44616160911,95,35044616160911,63,44616160911,151,5,1,10025494949092,0,1] ++ ([23,-24968131313635,159,6,1,10019121211819,0,2,151,38242423638,31,-29961757576362,191,7,1,5012747474546,0,2,159,35044616160911,63,-34955383839089,223,7,1,10012747474546,0,2,159,44616160911,95,-34955383839089,255,8,1,5006373737273,0,3,223,40050989898184,191,50989898184,127,-39949010101816,407,6,1,5019121211819] ++ [0,1,151,30038242423638,415,7,1,5012747474546,0,2,407,44616160911,159,35044616160911,447,8,1,6373737273,0,2,415,40050989898184,191,40050989898184,479,8,1,5006373737273,0,2,415,50989898184,223,40050989898184,511,9,1,0,0,3,479,45057363635457,447,57363635457,255,45057363635457])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511],25,511,-39766832731564,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5057363635457,0,30286818177285,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] [⟨1,5050989898184,0,30280444440012,[(0, 6373737273)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,5050989898184,0,30280444440012,[(0, 6373737273)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend [⟨3,5044616160911,0,30267696965466,[(2, 12747474546),(1, 12747474546)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5044616160911,0,30267696965466,[(1, 12747474546)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5038242423638,0,30248575753647,[(5, 19121211819),(3, 19121211819)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5031868686365,0,30223080804555,[(7, 25494949092)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5031868686365,0,35223080804555,[(7, 25494949092)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5025494949092,0,35191212118190,[(23, 31868686365),(15, 31868686365)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,25494949092,0,5191212118190,[(15, 25031868686365)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,19121211819,0,5152969694552,[(47, 38242423638),(31, 30038242423638)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5025494949092,0,35191212118190,[(15, 31868686365)],[79,95,111,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5019121211819,0,40152969694552,[(79, 38242423638),(31, 38242423638)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,19121211819,0,5152969694552,[(79, 30038242423638),(47, 38242423638)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,12747474546,0,5108353533641,[(111, 44616160911),(95, 35044616160911),(63, 44616160911)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,10025494949092,0,70191212118190,[(23, -24968131313635)],[151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,10019121211819,0,75152969694552,[(151, 38242423638),(31, -29961757576362)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,5012747474546,0,40108353533641,[(159, 35044616160911),(63, -34955383839089)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,10012747474546,0,85108353533641,[(159, 44616160911),(95, -34955383839089)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,5006373737273,0,45057363635457,[(223, 40050989898184),(191, 50989898184),(127, -39949010101816)],[255,511]⟩] (List.replicate 151 (default : Site)))) (HAppend.hAppend [⟨20,5019121211819,0,40152969694552,[(151, 30038242423638)],[407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5012747474546,0,40108353533641,[(407, 44616160911),(159, 35044616160911)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,6373737273,0,57363635457,[(415, 40050989898184),(191, 40050989898184)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,5006373737273,0,45057363635457,[(415, 50989898184),(223, 40050989898184)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 45057363635457),(447, 57363635457),(255, 45057363635457)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479]⟩
def initial : Sparse.Cells := [(24, 120, 737398253486520),(23, 30, -961121345692080),(22, 30, 88878654307920),(21, 12, -400060417055040),(20, 3, -103898952746493),(19, 60, -2447242691384160),(18, 18, -1282590625582560),(17, 18, -712590625582560),(16, 9, -611696858239479),(15, 3, -194013680017407),(14, 24, -215120834110080),(13, 6, -72797905492986),(12, 9, -356696858239479),(11, 3, -119013680017407),(10, 9, -101696858239479),(9, 3, -44013680017407),(8, 6, -238027360034814),(7, 3, -119109286076502),(6, 3, -119109286076502),(5, 3, -119185770923778),(4, 1, -39747711519745),(3, 2, -79495423039490),(2, 1, -39760458994291),(1, 1, -39760458994291),(0, 1, -39766832731564)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,27,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨15,24,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10279

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10279

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10279

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10279

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10279

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10279

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10279

namespace NOTTKernel.R10279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10279
