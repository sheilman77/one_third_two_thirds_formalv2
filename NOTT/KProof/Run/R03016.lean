import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006931280131,[],[[697912368449800000,0,2,3],[76089103666600000,0,5,6],[66482428427600000,4,1,2],[5795024974520000,7,2,3],[863119697000000000,1,4],[5804926803280000000,1,6],[3508342128310000,7,5,6],[9901828760000000,1,0],[9901828760000000,1,1],[9901828760000000,1,2],[9901828760000000,1,3],[9901828760000000,1,5]]⟩
def wire : List Int := (([7,2,-7438790187681,22,0,0,0,720154772300,0,0,1,1,0,911599143062,0,1,0,-191444370762,2,1,1,5941097253,0,1,0,714213675047,3,2,1,197385468015,0,2,2,-382888741524,1,1428427350094,5,2,1,803496193374,0,1,1,216205899376,7,3,1,89282518327] ++ [0,2,5,2142641025141,3,324308849064,9,2,1,1490111457638,0,1,1,5822099055346,11,3,1,863097626191,0,2,9,1881041494341,3,4981987209970,13,3,1,1382008507950,0,2,9,324308849064,5,-1735536943728,15,4,1,754994676503,0,3,13,2508055325788,11,432411798752,7,-2662848632704,19,3]) ++ ([1,111073498315,0,1,3,258935909100,23,4,1,2970548627,0,2,19,432411798752,7,345247878800,27,4,1,776785656491,0,2,19,4316275051794,11,345247878800,31,5,1,668682706803,0,3,27,540514748440,23,-3328560790880,15,431559848500,47,5,1,315970437197,0,1,15,2195121196530,63,6] ++ ([1,229658467497,0,2,47,517871818200,31,2634145435836,75,4,1,633439158694,0,1,11,1679524906654,79,5,1,525336209006,0,2,75,540514748440,15,1909183374151,91,5,1,547127188994,0,2,75,431559848500,27,1909183374151,95,6,1,439024239306,0,3,91,648617698128,79,517871818200,31,2138841841648] ++ [111,6,1,86311969700,0,2,79,2634145435836,47,1377950804982,127,7,1,0,0,3,111,604183787900,95,3073169675142,63,1607609272479])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111,127],22,127,-7438790187681,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,720154772300,0,1914075578822,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] [⟨1,911599143062,0,3011177995393,[(0, -191444370762)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend [⟨2,5941097253,0,1199861903775,[(0, 714213675047)],[2,3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend [⟨3,197385468015,0,1582750645299,[(2, -382888741524),(1, 1428427350094)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,803496193374,0,3401082821376,[(1, 216205899376)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,89282518327,0,1258441796235,[(5, 2142641025141),(3, 324308849064)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1490111457638,0,6490709082505,[(1, 5822099055346)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,863097626191,0,4609667588164,[(9, 1881041494341),(3, 4981987209970)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1382008507950,0,6685311115200,[(9, 324308849064),(5, -1735536943728)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,754994676503,0,4177255789412,[(13, 2508055325788),(11, 432411798752),(7, -2662848632704)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,111073498315,0,1345605716187,[(3, 258935909100)],[19,23,27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2970548627,0,913193917435,[(19, 432411798752),(7, 345247878800)],[23,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,776785656491,0,4782269456755,[(19, 4316275051794),(11, 345247878800)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,668682706803,0,4241754708315,[(27, 540514748440),(23, -3328560790880),(15, 431559848500)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,315970437197,0,1982134592882,[(15, 2195121196530)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,229658467497,0,1607609272479,[(47, 517871818200),(31, 2634145435836)],[63,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,633439158694,0,3778843972176,[(11, 1679524906654)],[75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,525336209006,0,3238329223736,[(75, 540514748440),(15, 1909183374151)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,547127188994,0,3721787373270,[(75, 431559848500),(27, 1909183374151)],[91,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,439024239306,0,3073169675142,[(91, 648617698128),(79, 517871818200),(31, 2138841841648)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,86311969700,0,604183787900,[(79, 2634145435836),(47, 1377950804982)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 604183787900),(95, 3073169675142),(63, 1607609272479)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111]⟩
def initial : Sparse.Cells := [(21, 82, 94091289764946),(20, 19, 9195316599987),(19, 37, -38475020530715),(18, 8, 6211280129252),(17, 11, -14851832649569),(16, 3, 1766182668639),(15, 26, -43613617339134),(14, 8, -15952056984496),(13, 18, -79219152745286),(12, 5, -6395498955642),(11, 5, -28822875808708),(10, 2, -12791400644307),(9, 8, -33513026556736),(8, 2, -10633392256828),(7, 3, -3272392051323),(6, 1, -1808135503097),(5, 3, -17932042398305),(4, 1, -7414028659067),(3, 2, -13309272462507),(2, 1, -6724576512634),(1, 1, -7630234558443),(0, 1, -7438790187681)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[62]⟩]
def batchB001 : List Choice := [⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,69,[1,29,31,40,46,50,54,55,61,64,68]⟩]
def batchB003 : List Choice := [⟨7,48,[1,2,17,20,26,30,33,34,40,43,47]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,14,[1,2,8,11]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R03016

namespace NOTTKernel.R03016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03016
