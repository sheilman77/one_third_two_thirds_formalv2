import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076349979976,[],[[30611045348790000,7,4,5],[34694477325610000,7,5,6],[17442676137770000000,1,7],[1734723866280000000000,5,6,7],[95437474970000000,1,0],[95437474970000000,1,1],[95437474970000000,1,2],[95437474970000000,1,3],[95437474970000000,1,4],[95437474970000000,1,5],[95437474970000000,1,6]]⟩
def wire : List Int := (([8,7,-13786086830527,19,0,0,0,1811073846254,0,0,1,1,0,1801530098757,0,1,0,9543747497,2,1,0,1801530098757,0,1,0,9543747497,3,2,1,1791986351260,0,2,2,19087494994,1,19087494994,5,2,1,1791986351260,0,1,1,19087494994,7,3,1,4379497703972] ++ [0,2,5,-7762534058136,3,-7762534058136,15,4,1,5130791488620,0,1,7,-3005175138592,31,5,1,1299305674100,0,1,15,19157429072600,47,5,1,3850573309513,0,1,15,6401090895535,63,6,1,19087494993,0,2,47,22988914887120,31,7681309074642,71,4,1,4369953956476,0,1,7,38174989984]) ++ ([79,5,1,5121247741124,0,2,71,-3756468923240,15,47718737480,95,6,1,1289761926604,0,2,79,22988914887120,31,57262484976,111,6,1,3841029562017,0,2,79,7681309074642,47,57262484976,127,7,1,9543747497,0,3,111,26820400701640,95,8961527253749,63,66806232472,207,6,1,5111703993627,0,1] ++ [79,57262484982,223,7,1,1280218179107,0,2,207,26820400701640,95,66806232479,239,7,1,3831485814520,0,2,207,8961527253749,111,66806232479,255,8,1,0,0,3,239,30651886516160,223,10241745432856,127,76349979976]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,207,223,239,255],19,255,-13786086830527,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1811073846254,0,16242816405453,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,207,223,239,255]⟩] [⟨1,1801530098757,0,16233272657956,[(0, 9543747497)],[1,3,5,7,15,31,47,63,71,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1801530098757,0,16233272657956,[(0, 9543747497)],[2,3,7,15,31,47,63,71,79,95,111,127,207,223,239,255]⟩] [⟨3,1791986351260,0,16214185162962,[(2, 19087494994),(1, 19087494994)],[3,7,15,31,47,63,71,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1791986351260,0,16214185162962,[(1, 19087494994)],[5,7,15,31,47,63,71,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4379497703972,0,23976719221098,[(5, -7762534058136),(3, -7762534058136)],[7,15,31,47,63,71,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5130791488620,0,26981894359690,[(7, -3005175138592)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1299305674100,0,7824465287090,[(15, 19157429072600)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3850573309513,0,23132071099568,[(15, 6401090895535)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,19087494993,0,143156212448,[(47, 22988914887120),(31, 7681309074642)],[63,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4369953956476,0,28270323197605,[(7, 38174989984)],[71,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5121247741124,0,32026792120845,[(71, -3756468923240),(15, 47718737480)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1289761926604,0,9037877233725,[(79, 22988914887120),(31, 57262484976)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3841029562017,0,26896750681616,[(79, 7681309074642),(47, 57262484976)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,9543747497,0,76349979976,[(111, 26820400701640),(95, 8961527253749),(63, 66806232472)],[127,255]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨15,5111703993627,0,37062146134496,[(79, 57262484982)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1280218179107,0,10241745432856,[(207, 26820400701640),(95, 66806232479)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,3831485814520,0,30651886516160,[(207, 8961527253749),(111, 66806232479)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 30651886516160),(223, 10241745432856),(127, 76349979976)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(18, 54, 508687387037526),(17, 15, -251692963000482),(16, 15, -14425072907073),(15, 6, -148803613970244),(14, 24, 159568544190417),(13, 9, -157259768645043),(12, 9, -27145119238980),(11, 6, -149147188880136),(10, 3, -64445443968564),(9, 6, 21535243081107),(8, 3, -54372221667687),(7, 3, -16103207136492),(6, 3, -73575494354292),(5, 3, -64559968938516),(4, 1, -13757455588036),(3, 2, -27514911176072),(2, 1, -13776543083030),(1, 1, -13776543083030),(0, 1, -13786086830527)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10562

namespace NOTTKernel.R10562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10562

namespace NOTTKernel.R10562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10562

namespace NOTTKernel.R10562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10562

namespace NOTTKernel.R10562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10562

namespace NOTTKernel.R10562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10562

namespace NOTTKernel.R10562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10562
