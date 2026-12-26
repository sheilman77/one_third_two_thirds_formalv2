import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005492347567,[],[[315452463910500000,0,3,4],[640368411224800000,0,4,5],[4424777920920000000,1,7],[6865434460000000,1,0],[6865434460000000,1,1],[6865434460000000,1,2],[6865434460000000,1,3],[6865434460000000,1,4],[6865434460000000,1,5],[6865434460000000,1,6]]⟩
def wire : List Int := (([8,7,-7356925514408,25,0,0,0,447283596214,0,0,1,1,0,446597052768,0,1,0,686543446,2,1,0,446597052768,0,1,0,686543446,3,2,1,445910509322,0,2,2,1373086892,1,1373086892,5,2,1,445910509322,0,1,1,1373086892,7,3,1,445223965876] ++ ([0,2,5,2059630338,3,2059630338,11,3,1,445223965876,0,1,3,2059630338,15,4,1,444537422430,0,2,11,2746173784,7,2746173784,21,3,1,445223965876,0,1,5,3156584269443,23,4,1,444537422430,0,2,21,2746173784,7,3157270812889,31,5,1,443850878984,0,2] ++ [23,3432717230,15,3432717230,37,3,1,445223965876,0,1,5,6405743742586,39,4,1,444537422430,0,2,37,2746173784,7,6406430286032,47,5,1,443850878984,0,2,39,3432717230,15,6407116829478,53,4,1,444537422430,0,2,37,3157270812889,21,2746173784,55,5,1,443850878984,0,3])) ++ ([53,3432717230,39,3157957356335,23,3432717230,63,6,1,443164335538,0,3,55,4119260676,47,4119260676,31,4119260676,79,5,1,443850878984,0,1,15,3432717230,95,6,1,443164335538,0,2,79,4119260676,31,4119260676,111,6,1,443164335538,0,2,79,6407803372924,47,4119260676,127,7] ++ ([1,442477792092,0,3,111,4805804122,95,4805804122,63,4805804122,175,6,1,1373086892,0,1,47,2654866752552,191,7,1,686543446,0,2,175,4805804122,63,3097344544644,239,7,1,686543446,0,2,175,4805804122,111,3097344544644,255,8,1,0,0,3,239,5492347568,191,5492347568] ++ [127,3539822336736])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255],25,255,-7356925514408,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,447283596214,0,3117254304578,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩] [⟨1,446597052768,0,3116567761132,[(0, 686543446)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,446597052768,0,3116567761132,[(0, 686543446)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,445910509322,0,3115194674240,[(2, 1373086892),(1, 1373086892)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,445910509322,0,3115194674240,[(1, 1373086892)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,445223965876,0,3113135043902,[(5, 2059630338),(3, 2059630338)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,445223965876,0,3113135043902,[(3, 2059630338)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,444537422430,0,3110388870118,[(11, 2746173784),(7, 2746173784)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,445223965876,0,3113135043902,[(5, 3156584269443)],[21,23,31,53,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,444537422430,0,3110388870118,[(21, 2746173784),(7, 3157270812889)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,443850878984,0,3106956152888,[(23, 3432717230),(15, 3432717230)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,445223965876,0,2671343795256,[(5, 6405743742586)],[37,39,47,53,55,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,444537422430,0,2668597621472,[(37, 2746173784),(7, 6406430286032)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,443850878984,0,2665164904242,[(39, 3432717230),(15, 6407116829478)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,444537422430,0,3110388870118,[(37, 3157270812889),(21, 2746173784)],[53,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,443850878984,0,3106956152888,[(53, 3432717230),(39, 3157957356335),(23, 3432717230)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,443164335538,0,3102836892212,[(55, 4119260676),(47, 4119260676),(31, 4119260676)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,443850878984,0,3548747401534,[(15, 3432717230)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,443164335538,0,3544628140858,[(79, 4119260676),(31, 4119260676)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,443164335538,0,3102836892212,[(79, 6407803372924),(47, 4119260676)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,442477792092,0,3539822336736,[(111, 4805804122),(95, 4805804122),(63, 4805804122)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,1373086892,0,10298151690,[(47, 2654866752552)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,686543446,0,5492347568,[(175, 4805804122),(63, 3097344544644)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,686543446,0,5492347568,[(175, 4805804122),(111, 3097344544644)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 5492347568),(191, 5492347568),(127, 3539822336736)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(24, 116, 99803619865980),(23, 23, 45669851523736),(22, 37, 30400906667634),(21, 9, 15407311518738),(20, 56, -174826730036686),(19, 14, -13143535857116),(18, 14, -90177014872168),(17, 5, -36733136813590),(16, 28, -71775304338234),(15, 10, -9902606674890),(14, 2, -1987386769438),(13, 9, -8486489254230),(12, 4, -3785503870800),(11, 1, -949122141484),(10, 9, -53501547708042),(9, 4, -16782141763372),(8, 1, -4198281614627),(7, 5, -36750300399740),(6, 2, -14705612507464),(5, 3, -22058418761196),(4, 1, -7354865884070),(3, 2, -14709731768140),(2, 1, -7356238970962),(1, 1, -7356238970962),(0, 1, -7356925514408)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,85,[]⟩]
def batchB001 : List Choice := [⟨5,59,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨11,32,[21]⟩,⟨15,14,[6]⟩,⟨21,4,[]⟩,⟨23,5,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R08305

namespace NOTTKernel.R08305
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08305
