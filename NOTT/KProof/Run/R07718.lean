import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,159],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074421051723,[],[[5000000000000000,12,5,7],[250000000000000000000,26,8,20,177],[82690057470000000,1,0],[82690057470000000,1,1],[82690057470000000,1,2],[82690057470000000,1,3],[82690057470000000,1,4],[82690057470000000,1,5],[82690057470000000,1,6],[82690057470000000,1,7],[82690057470000000,1,8]]⟩
def wire : List Int := (([9,1,-37900317899033,24,0,0,0,5074421051723,0,0,1,1,1,5066152045976,0,1,0,8269005747,2,1,1,5066152045976,0,1,0,8269005747,3,2,1,5057883040229,0,2,2,16538011494,1,16538011494,5,2,1,5057883040229,0,1,1,16538011494,7,3,1,5049614034482] ++ [0,2,5,24807017241,3,24807017241,15,4,1,5041345028735,0,1,7,33076022988,23,4,1,5041345028735,0,1,7,33076022988,31,5,1,5033076022988,0,2,23,41345028735,15,41345028735,47,5,1,33076022988,0,1,15,25041345028735,63,6,1,24807017241,0,2,47,49614034482]) ++ ([31,30049614034482,79,5,1,5033076022988,0,1,15,41345028735,95,6,1,5024807017241,0,2,79,49614034482,31,49614034482,111,6,1,24807017241,0,2,79,30049614034482,47,49614034482,127,7,1,16538011494,0,3,111,57883040229,95,35057883040229,63,57883040229,151,5,1,10033076022988,0,1] ++ ([23,-24958654971265,159,6,1,10024807017241,0,2,151,49614034482,31,-29950385965518,191,7,1,5016538011494,0,2,159,35057883040229,63,-34942116959771,223,7,1,10016538011494,0,2,159,57883040229,95,-34942116959771,255,8,1,5008269005747,0,3,223,40066152045976,191,66152045976,127,-39933847954024,415,7,1,5016538011494] ++ [0,1,159,35057883040229,447,8,1,8269005747,0,2,415,40066152045976,191,40066152045976,479,8,1,5008269005747,0,2,415,66152045976,223,40066152045976,511,9,1,0,0,3,479,45074421051723,447,74421051723,255,45074421051723])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511],24,511,-37900317899033,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5074421051723,0,30372105258615,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] [⟨1,5066152045976,0,30363836252868,[(0, 8269005747)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,5066152045976,0,30363836252868,[(0, 8269005747)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,5057883040229,0,30347298241374,[(2, 16538011494),(1, 16538011494)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5057883040229,0,30347298241374,[(1, 16538011494)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5049614034482,0,30322491224133,[(5, 24807017241),(3, 24807017241)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5041345028735,0,30289415201145,[(7, 33076022988)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5041345028735,0,35289415201145,[(7, 33076022988)],[23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5033076022988,0,35248070172410,[(23, 41345028735),(15, 41345028735)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,33076022988,0,5248070172410,[(15, 25041345028735)],[47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,24807017241,0,5198456137928,[(47, 49614034482),(31, 30049614034482)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,5033076022988,0,35248070172410,[(15, 41345028735)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5024807017241,0,40198456137928,[(79, 49614034482),(31, 49614034482)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,24807017241,0,5198456137928,[(79, 30049614034482),(47, 49614034482)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,16538011494,0,5140573097699,[(111, 57883040229),(95, 35057883040229),(63, 57883040229)],[127,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,10033076022988,0,75248070172410,[(23, -24958654971265)],[151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10024807017241,0,75198456137928,[(151, 49614034482),(31, -29950385965518)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,5016538011494,0,40140573097699,[(159, 35057883040229),(63, -34942116959771)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10016538011494,0,85140573097699,[(159, 57883040229),(95, -34942116959771)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5008269005747,0,45074421051723,[(223, 40066152045976),(191, 66152045976),(127, -39933847954024)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨20,5016538011494,0,40140573097699,[(159, 35057883040229)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,8269005747,0,74421051723,[(415, 40066152045976),(191, 40066152045976)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,5008269005747,0,45074421051723,[(415, 66152045976),(223, 40066152045976)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 45074421051723),(447, 74421051723),(255, 45074421051723)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(23, 114, 911783758992348),(22, 27, -805271109687807),(21, 27, 124728890312193),(20, 9, -279019071643053),(19, 60, -2331158021528460),(18, 18, -1248038143286106),(17, 18, -678038143286106),(16, 9, -594540019005114),(15, 3, -188328848438484),(14, 24, -169050857714808),(13, 6, -61360012670076),(12, 9, -339540019005114),(11, 3, -113328848438484),(10, 9, -84540019005114),(9, 3, -38328848438484),(8, 6, -226657696876968),(7, 3, -113452883524689),(6, 3, -113452883524689),(5, 3, -113552111593653),(4, 1, -37875510881792),(3, 2, -75751021763584),(2, 1, -37892048893286),(1, 1, -37892048893286),(0, 1, -37900317899033)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,26,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,24,[]⟩,⟨15,22,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R07718

namespace NOTTKernel.R07718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,159],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07718
