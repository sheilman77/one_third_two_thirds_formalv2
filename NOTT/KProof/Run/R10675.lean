import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003516492141,[],[[167649222405000000,0,5,6],[154234355746850000,2,5,6],[21541335460760000,7,7,8],[15423435574685000000,32,8,200,1849,9245,3],[3907213490000000,1,0],[3907213490000000,1,1],[3907213490000000,1,2],[3907213490000000,1,3],[3907213490000000,1,4],[3907213490000000,1,5],[3907213490000000,1,6],[3907213490000000,1,7],[3907213490000000,1,8]]⟩
def wire : List Int := ([9,7,-26331855850961,16,0,0,0,3088203607077,0,0,1,1,0,3087812885728,0,1,0,390721349,2,1,0,3087812885728,0,1,0,390721349,3,2,1,3087422164379,0,2,2,781442698,1,781442698,5,2,1,3087422164379,0,1,1,781442698,7,3,1,3087031443030] ++ ([0,2,5,1172164047,3,1172164047,15,4,1,3086640721681,0,1,7,1562885396,31,5,1,3086250000332,0,1,15,1953606745,47,5,1,1562885395,0,1,15,15425389181430,63,6,1,1172164046,0,2,47,2344328094,31,18510467017716,95,6,1,6705956286798,0,1,31,-20041745494746] ++ [127,7,1,3620878450512,0,2,95,21595544854002,63,-25337944005262,255,8,1,930944290210,0,1,127,21519473282416,351,7,1,5775011996588,0,1,95,6516610031470,383,8,1,2689934160302,0,2,351,24680622690288,127,7447554321680,511,9,1,0,0,2,383,24209407442718,255,8378498611890]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,351,383,511],16,511,-26331855850961,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3088203607077,0,19991668612058,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,351,383,511]⟩] (HAppend.hAppend [⟨1,3087812885728,0,19991277890709,[(0, 390721349)],[1,3,5,7,15,31,47,63,95,127,255,351,383,511]⟩] [⟨2,3087812885728,0,19991277890709,[(0, 390721349)],[2,3,7,15,31,47,63,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3087422164379,0,19990496448011,[(2, 781442698),(1, 781442698)],[3,7,15,31,47,63,95,127,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3087422164379,0,19990496448011,[(1, 781442698)],[5,7,15,31,47,63,95,127,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3087031443030,0,19989324283964,[(5, 1172164047),(3, 1172164047)],[7,15,31,47,63,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3086640721681,0,19987761398568,[(7, 1562885396)],[15,31,47,63,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,3086250000332,0,23070494906760,[(15, 1953606745)],[31,63,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1562885395,0,4562372217138,[(15, 15425389181430)],[47,63,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1172164046,0,4560027889044,[(47, 2344328094),(31, 18510467017716)],[63,127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6705956286798,0,51493516748308,[(31, -20041745494746)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,3620878450512,0,29897971894306,[(95, 21595544854002),(63, -25337944005262)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,930944290210,0,8378498611890,[(127, 21519473282416)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,5775011996588,0,48890030133006,[(95, 6516610031470)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2689934160302,0,24209407442718,[(351, 24680622690288),(127, 7447554321680)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 24209407442718),(255, 8378498611890)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,255,351,383]⟩
def initial : Sparse.Cells := [(15, 21, 16128140907642),(14, 12, -260975014984875),(13, 3, -119553391482006),(12, 9, -88816220927109),(11, 9, -282491480468853),(10, 3, -139103221576416),(9, 6, -56147229422871),(8, 3, -32707678368123),(7, 3, -78977985092178),(6, 3, -78983845912413),(5, 3, -78988534568601),(4, 1, -26330683686914),(3, 2, -52661367373828),(2, 1, -26331465129612),(1, 1, -26331465129612),(0, 1, -26331855850961)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,23,[]⟩,⟨7,16,[]⟩,⟨15,12,[]⟩,⟨31,2,[]⟩,⟨47,9,[8]⟩,⟨63,3,[]⟩,⟨95,0,[]⟩]
def batchB008 : List Choice := [⟨127,0,[]⟩,⟨255,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R10675

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10675

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10675

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10675

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10675

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10675

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R10675

namespace NOTTKernel.R10675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10675
