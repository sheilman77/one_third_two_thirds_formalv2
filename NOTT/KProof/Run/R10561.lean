import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078688340720,[],[[30611045348790000,7,4,5],[34694477325610000,7,5,6],[17445599088700000000,1,7],[1734723866280000000000,5,6,7],[98360425900000000,1,0],[98360425900000000,1,1],[98360425900000000,1,2],[98360425900000000,1,3],[98360425900000000,1,4],[98360425900000000,1,5],[98360425900000000,1,6]]⟩
def wire : List Int := (([8,7,-13799789624489,20,0,0,0,1813412206998,0,0,1,1,0,1803576164408,0,1,0,9836042590,2,1,0,1803576164408,0,1,0,9836042590,3,2,1,1793740121818,0,2,2,19672085180,1,19672085180,5,2,1,1793740121818,0,1,1,19672085180,7,3,1,4380959179437] ++ [0,2,5,-7761657172857,3,-7761657172857,15,4,1,5131960668992,0,1,7,-3004005958220,31,5,1,1300182559379,0,1,15,19158890548065,47,5,1,3851450194792,0,1,15,6402552371000,63,6,1,19672085179,0,2,47,22990668657678,31,7683062845200,71,4,1,4371123136848,0,1,7,39344170356]) ++ ([79,5,1,5122124626403,0,2,71,-3755007447775,15,49180212945,95,6,1,1290346516790,0,2,79,22990668657678,31,59016255534,111,6,1,3841614152203,0,2,79,7683062845200,47,59016255534,127,7,1,9836042590,0,3,111,26822446767291,95,8963573319400,63,68852298123,199,5,1,4361287094258,0,1] ++ [71,49180212950,207,6,1,5112288583813,0,2,199,-4506008937330,79,59016255540,223,7,1,1280510474200,0,2,207,26822446767291,95,68852298130,239,7,1,3831778109613,0,2,207,8963573319400,111,68852298130,255,8,1,0,0,3,239,30654224876904,223,10244083793600,127,78688340720]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,199,207,223,239,255],20,255,-13799789624489,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1813412206998,0,16253339028801,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,199,207,223,239,255]⟩] [⟨1,1803576164408,0,16243502986211,[(0, 9836042590)],[1,3,5,7,15,31,47,63,71,79,95,111,127,199,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1803576164408,0,16243502986211,[(0, 9836042590)],[2,3,7,15,31,47,63,71,79,95,111,127,199,207,223,239,255]⟩] [⟨3,1793740121818,0,16223830901031,[(2, 19672085180),(1, 19672085180)],[3,7,15,31,47,63,71,79,95,111,127,199,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1793740121818,0,16223830901031,[(1, 19672085180)],[5,7,15,31,47,63,71,79,95,111,127,199,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4380959179437,0,23985488073888,[(5, -7761657172857),(3, -7761657172857)],[7,15,31,47,63,71,79,95,111,127,199,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5131960668992,0,26989494032108,[(7, -3004005958220)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1300182559379,0,7830603484043,[(15, 19158890548065)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3851450194792,0,23138209296521,[(15, 6402552371000)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,19672085179,0,147540638843,[(47, 22990668657678),(31, 7683062845200)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4371123136848,0,28277922870023,[(7, 39344170356)],[71,79,95,111,127,199,207,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5122124626403,0,32032930317798,[(71, -3755007447775),(15, 49180212945)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1290346516790,0,9042261660120,[(79, 22990668657678),(31, 59016255534)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3841614152203,0,26901135108011,[(79, 7683062845200),(47, 59016255534)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,9836042590,0,78688340720,[(111, 26822446767291),(95, 8963573319400),(63, 68852298123)],[127,255]⟩] (List.replicate 71 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4361287094258,0,32560521623561,[(71, 49180212950)],[199,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,5112288583813,0,37066530560891,[(199, -4506008937330),(79, 59016255540)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1280510474200,0,10244083793600,[(207, 26822446767291),(95, 68852298130)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,3831778109613,0,30654224876904,[(207, 8963573319400),(111, 68852298130)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 30654224876904),(223, 10244083793600),(127, 78688340720)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,199,207,223,239]⟩
def initial : Sparse.Cells := [(19, 60, 582872104754355),(18, 18, -302733290683452),(17, 18, -11888780246370),(16, 9, -226697271223098),(15, 3, -64330242858810),(14, 24, 159436099437825),(13, 9, -157327850018124),(12, 9, -27213200612061),(11, 6, -149203099085538),(10, 3, -64477783497660),(9, 6, 21489855499053),(8, 3, -54400176770388),(7, 3, -16131162239193),(6, 3, -73607833883388),(5, 3, -64595816008728),(4, 1, -13770281496719),(3, 2, -27540562993438),(2, 1, -13789953581899),(1, 1, -13789953581899),(0, 1, -13799789624489)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10561

namespace NOTTKernel.R10561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10561

namespace NOTTKernel.R10561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10561

namespace NOTTKernel.R10561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10561

namespace NOTTKernel.R10561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10561

namespace NOTTKernel.R10561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10561

namespace NOTTKernel.R10561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10561
