import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨287280000000000,2873058631677395280,[1,1,1,2,1,3,2,5,1,4,9,5,14,5,19,5,19,10,48],[[86714721831654504000000,0,3,4],[67076735991362496000000,0,4,5],[42511019926687704000000,15],[424876604368406400000000,1,6],[171318214514916000000000,1,7],[323289597103200000000,1,0],[323289597103200000000,1,1],[323289597103200000000,1,2],[323289597103200000000,1,3],[323289597103200000000,1,4],[323289597103200000000,1,5],[1,33,5,0,1275330597800631120000000000],[1,34,5,1,1275330597800631120000000000],[1,33,7,0,1275330597800631120000000000],[1,34,7,1,425110199266877040000000000],[1,33,15,0,1275330597800631120000000000],[1,34,15,1,255066119560126224000000000],[1,33,21,0,1275330597800631120000000000],[1,34,21,1,1275330597800631120000000000],[1,33,23,0,2550661195601262240000000000],[1,34,23,1,637665298900315560000000000],[1,33,31,0,3825991793401893360000000000],[1,34,31,1,425110199266877040000000000],[1,33,47,0,1275330597800631120000000000],[1,34,47,1,255066119560126224000000000],[1,33,63,0,5101322391202524480000000000],[1,34,63,1,364380170800180320000000000],[1,33,111,0,1275330597800631120000000000],[1,34,111,1,255066119560126224000000000],[1,33,127,0,6376652989003155600000000000],[1,34,127,1,335613315210692400000000000],[1,33,175,0,1275330597800631120000000000],[1,34,175,1,255066119560126224000000000],[1,33,191,0,6376652989003155600000000000],[1,34,191,1,335613315210692400000000000],[1,33,239,0,2550661195601262240000000000],[1,34,239,1,255066119560126224000000000],[1,33,255,0,15303967173607573440000000000],[1,34,255,1,318832649450157780000000000]]⟩
def wire : List Int := (([8,7,-2107771314756,19,0,0,0,208206125197,0,0,1,1,0,208093590528,0,1,0,112534669,2,1,0,208093590528,0,1,0,112534669,3,2,1,207981055859,0,2,2,225069338,1,225069338,5,2,1,207981055859,-4439329566279,1,1,225069338,7,3,1,207868521190] ++ [-1479776522093,2,5,337604007,3,337604007,11,3,1,207868521190,0,1,3,337604007,15,4,1,207755986521,-887865913256,2,11,450138676,7,450138676,21,3,1,207868521190,-4439329566279,1,5,3018811630450,23,4,1,207755986521,-2219664783140,2,21,450138676,7,3018924165119,31,5,1,207643451852,-1479776522093,2]) ++ ([23,562673345,15,562673345,47,5,1,207643451852,-887865913256,1,15,2335453232777,63,6,1,207530917183,-1268379876080,2,47,675208014,31,675208014,111,6,1,59747112264,-887865913256,1,47,887378037528,127,7,1,59634577595,-1168244622705,2,111,787742683,63,1035274377116,175,6,1,148008874257,-887865913256,1,47,357807465570] ++ [191,7,1,147896339588,-1168244622705,2,175,787742683,63,417442043165,239,7,1,112534669,-887865913256,2,175,1035274377116,111,417442043165,255,8,1,0,-1109832391570,3,239,900277352,191,1183170716704,127,477076620760]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,175,191,239,255],19,255,-2107771314756,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,208206125197,0,1514714225925,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,175,191,239,255]⟩] [⟨1,208093590528,0,1514601691256,[(0, 112534669)],[1,3,5,7,11,15,21,23,31,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,208093590528,0,1514601691256,[(0, 112534669)],[2,3,7,11,15,23,31,47,63,111,127,175,191,239,255]⟩] [⟨3,207981055859,0,1514376621918,[(2, 225069338),(1, 225069338)],[3,7,11,15,23,31,47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,207981055859,-4439329566279,1514376621918,[(1, 225069338)],[5,7,15,21,23,31,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,207868521190,-1479776522093,1514039017911,[(5, 337604007),(3, 337604007)],[7,15,23,31,47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,207868521190,0,1514039017911,[(3, 337604007)],[11,15,31,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,207755986521,-887865913256,1513588879235,[(11, 450138676),(7, 450138676)],[15,31,47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,207868521190,-4439329566279,1514039017911,[(5, 3018811630450)],[21,23,31,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,207755986521,-2219664783140,1513588879235,[(21, 450138676),(7, 3018924165119)],[23,31,63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,207643451852,-1479776522093,1513026205890,[(23, 562673345),(15, 562673345)],[31,63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,207643451852,-887865913256,1305720358045,[(15, 2335453232777)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,207530917183,-1268379876080,1512350997876,[(47, 675208014),(31, 675208014)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,59747112264,-887865913256,418342320517,[(47, 887378037528)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,59634577595,-1168244622705,477076620760,[(111, 787742683),(63, 1035274377116)],[127,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,148008874257,-887865913256,1036174654468,[(47, 357807465570)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,147896339588,-1168244622705,1183170716704,[(175, 787742683),(63, 417442043165)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,112534669,-887865913256,900277352,[(175, 1035274377116),(111, 417442043165)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,-1109832391570,0,[(239, 900277352),(191, 1183170716704),(127, 477076620760)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(18, 48, 11464508505413),(17, 10, 6898923131445),(16, 19, -19142811173231),(15, 5, -1506255914875),(14, 19, -7845305638127),(13, 5, 1141596944915),(12, 14, -23484682576086),(11, 5, -3295293242725),(10, 9, -20198842245554),(9, 4, -5231346899052),(8, 1, -3527951646578),(7, 5, -14972559406610),(6, 2, -4214192213484),(5, 3, -10760617886505),(4, 1, -6546763277028),(3, 2, -4214867421498),(2, 1, -2107658780087),(1, 1, -2107658780087),(0, 1, -2107771314756)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩]
def batchB001 : List Choice := [⟨5,86,[1,37,43,48,68,76,81]⟩,⟨7,8,[]⟩]
def batchB003 : List Choice := [⟨11,8,[]⟩,⟨15,6,[]⟩,⟨21,7,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R09611

namespace NOTTKernel.R09611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09611
