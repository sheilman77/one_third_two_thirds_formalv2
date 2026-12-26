import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,21,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020103796152,[],[[29399795543790000,7,5,6],[337762522679600000,4,6,7],[36823952188250000000,32,8,100,997,9970,5],[22337551280000000,1,0],[22337551280000000,1,1],[22337551280000000,1,2],[22337551280000000,1,3],[22337551280000000,1,4],[22337551280000000,1,5],[22337551280000000,1,6],[22337551280000000,1,7],[22337551280000000,1,8]]⟩
def wire : List Int := (([9,7,-34548327845990,28,0,0,0,3702499014974,0,0,1,1,0,3700265259846,0,1,0,2233755128,2,1,0,3700265259846,0,1,0,2233755128,3,2,1,3698031504718,0,2,2,4467510256,1,4467510256,5,2,1,3698031504718,0,1,1,4467510256,7,3,1,3695797749590] ++ ([0,2,5,6701265384,3,6701265384,11,3,1,4672420784342,0,1,3,-2923167838872,15,4,1,4670187029214,0,2,11,8935020512,7,-3897557118496,21,3,1,3941688866101,0,1,5,-730972084149,23,4,1,3939455110973,0,2,21,8935020512,7,-974629445532,31,5,1,4913844390597,0,2] ++ [23,-4871946398120,15,-1218286806915,47,5,1,997241801467,0,1,15,18364726138735,63,6,1,1240899162850,0,2,47,-1461944168298,31,22037671366482,75,4,1,3986650240287,0,1,11,2743082176220,79,5,1,3984416485159,0,2,75,11168775640,15,3428852720275,95,6,1,4228073846542,0,2,79,-1461944168298])) ++ ([31,4114623264330,111,6,1,311471257412,0,2,79,22037671366482,47,4114623264330,127,7,1,555128618795,0,3,111,-1705601529681,95,25710616594229,63,4800393808385,149,4,1,7071189221259,0,1,21,-12518001420632,151,5,1,7068955466131,0,2,149,11168775640,23,-15647501775790,159,6,1,8043344745755,0,2] ++ ([151,-5846335677744,31,-18777002130948,191,7,1,4370399518008,0,2,159,25710616594229,63,-21906502486106,223,7,1,7357574201700,0,2,159,4800393808385,95,-21906502486106,255,8,1,3684628973953,0,3,223,29383561821976,191,5486164352440,127,-25036002841264,415,7,1,4358715771802,0,1,159,25792402817671,447,8,1,685770544055] ++ [0,2,415,29383561821976,191,29477031791624,479,8,1,3672945227747,0,2,415,5486164352440,223,29477031791624,511,9,1,0,0,3,479,33056507049723,447,6171934896495,255,33161660765577])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,415,447,479,511],28,511,-34548327845990,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3702499014974,0,25015251209969,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3700265259846,0,25013017454841,[(0, 2233755128)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩] [⟨2,3700265259846,0,25013017454841,[(0, 2233755128)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3698031504718,0,25008549944585,[(2, 4467510256),(1, 4467510256)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3698031504718,0,25008549944585,[(1, 4467510256)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3695797749590,0,25001848679201,[(5, 6701265384),(3, 6701265384)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4672420784342,0,28908340818209,[(3, -2923167838872)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4670187029214,0,28899405797697,[(11, 8935020512),(7, -3897557118496)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3941688866101,0,30100711721572,[(5, -730972084149)],[21,23,31,63,95,127,149,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3939455110973,0,30091776701060,[(21, 8935020512),(7, -974629445532)],[23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4913844390597,0,34963723099180,[(23, -4871946398120),(15, -1218286806915)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,997241801467,0,10534679658962,[(15, 18364726138735)],[47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1240899162850,0,12926051732698,[(47, -1461944168298),(31, 22037671366482)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,3986650240287,0,28468896536754,[(11, 2743082176220)],[75,79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3984416485159,0,28457727761114,[(75, 11168775640),(15, 3428852720275)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,4228073846542,0,33836274518542,[(79, -1461944168298),(31, 4114623264330)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,311471257412,0,6420056394632,[(79, 22037671366482),(47, 4114623264330)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,555128618795,0,8125657924313,[(111, -1705601529681),(95, 25710616594229),(63, 4800393808385)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨18,7071189221259,0,55512732634038,[(21, -12518001420632)],[149,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7068955466131,0,55501563858398,[(149, 11168775640),(23, -15647501775790)],[151,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,8043344745755,0,61347899536142,[(151, -5846335677744),(31, -18777002130948)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4370399518008,0,35648966688119,[(159, 25710616594229),(63, -21906502486106)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,7357574201700,0,62533538841347,[(159, 4800393808385),(95, -21906502486106)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3684628973953,0,33161660765577,[(223, 29383561821976),(191, 5486164352440),(127, -25036002841264)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4358715771802,0,35555496718471,[(159, 25792402817671)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,685770544055,0,6171934896495,[(415, 29383561821976),(191, 29477031791624)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3672945227747,0,33056507049723,[(415, 5486164352440),(223, 29477031791624)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 33056507049723),(447, 6171934896495),(255, 33161660765577)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 186, 403083915654384),(26, 44, -1150290690333361),(25, 42, -229793290085577),(24, 14, -446873538111916),(23, 100, -3246705756324980),(22, 30, -1664534406904325),(21, 28, -1019646507646797),(20, 14, -807967177559310),(19, 5, -252161766339412),(18, 1, -47790600085387),(17, 42, -546132178968370),(16, 12, -166034708951334),(15, 16, -573268702884709),(14, 7, -242485989432947),(13, 2, -69443424486516),(12, 14, -264936927601209),(11, 5, -98385535405411),(10, 9, -357580713652646),(9, 4, -141792327926505),(8, 1, -35272598664755),(7, 5, -190209166099086),(6, 2, -74929588838956),(5, 3, -103604775945666),(4, 1, -34541626580606),(3, 2, -69083253161212),(2, 1, -34546094090862),(1, 1, -34546094090862),(0, 1, -34548327845990)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,24,[]⟩,⟨5,33,[]⟩,⟨7,25,[]⟩]
def batchB003 : List Choice := [⟨11,16,[]⟩,⟨15,18,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩]
def batchB013 : List Choice := [⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB013))
end NOTTKernel.R09173

namespace NOTTKernel.R09173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,21,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09173
