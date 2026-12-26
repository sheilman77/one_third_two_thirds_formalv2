import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023915055726,[],[[230031948881800000,2,5,6],[206070287539950000,26,7,20000,163707],[63897763578250000000,26,8,20,177],[26572284140000000,1,0],[26572284140000000,1,1],[26572284140000000,1,2],[26572284140000000,1,3],[26572284140000000,1,4],[26572284140000000,1,5],[26572284140000000,1,6],[26572284140000000,1,7],[26572284140000000,1,8]]⟩
def wire : List Int := ([9,1,-42139337783609,16,0,0,0,5423276078090,0,0,1,1,1,5420618849676,0,1,0,2657228414,2,1,1,5420618849676,0,1,0,2657228414,3,2,1,5417961621262,0,2,2,5314456828,1,5314456828,5,2,1,5417961621262,0,1,1,5314456828,7,3,1,5415304392848] ++ ([0,2,5,7971685242,3,7971685242,15,4,1,5412647164434,0,1,7,10628913656,31,5,1,5409989936020,0,1,15,13286142070,47,5,1,809350958384,0,1,15,23016481030250,63,6,1,806693729970,0,2,47,15943370484,31,27619777236300,95,6,1,10007971685242,0,1,31,-27587890495332] ++ [127,7,1,5404675479192,0,2,95,32223073442350,63,-32185872244554,255,8,1,1280612499979,0,1,127,32992503833704,351,7,1,8727359185263,0,1,95,8964287499853,383,8,1,4124062979213,0,2,351,36826369648400,127,10244899999832,511,9,1,0,0,2,383,37116566812917,255,11525512499811]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,351,383,511],16,511,-42139337783609,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5423276078090,0,35391140773835,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,351,383,511]⟩] (HAppend.hAppend [⟨1,5420618849676,0,35388483545421,[(0, 2657228414)],[1,3,5,7,15,31,47,63,95,127,255,351,383,511]⟩] [⟨2,5420618849676,0,35388483545421,[(0, 2657228414)],[2,3,7,15,31,47,63,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5417961621262,0,35383169088593,[(2, 5314456828),(1, 5314456828)],[3,7,15,31,47,63,95,127,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5417961621262,0,35383169088593,[(1, 5314456828)],[5,7,15,31,47,63,95,127,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5415304392848,0,35375197403351,[(5, 7971685242),(3, 7971685242)],[7,15,31,47,63,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5412647164434,0,35364568489695,[(7, 10628913656)],[15,31,47,63,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5409989936020,0,39951921325261,[(15, 13286142070)],[31,63,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,809350958384,0,12348087459445,[(15, 23016481030250)],[47,63,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,806693729970,0,12332144088961,[(47, 15943370484),(31, 27619777236300)],[63,127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,10007971685242,0,76741089775865,[(31, -27587890495332)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,5404675479192,0,44518016333515,[(95, 32223073442350),(63, -32185872244554)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1280612499979,0,11525512499811,[(127, 32992503833704)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,8727359185263,0,73942936461317,[(95, 8964287499853)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,4124062979213,0,37116566812917,[(351, 36826369648400),(127, 10244899999832)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 37116566812917),(255, 11525512499811)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,351,383]⟩
def initial : Sparse.Cells := [(15, 21, 54198405925755),(14, 12, -385674290472915),(13, 3, -182169247058634),(12, 9, -109255717854633),(11, 9, -406188252357969),(10, 3, -209062109558193),(9, 6, -100680129659502),(8, 3, -57288853407657),(7, 3, -126298438072197),(6, 3, -126338296498407),(5, 3, -126370183239375),(4, 1, -42131366098367),(3, 2, -84262732196734),(2, 1, -42136680555195),(1, 1, -42136680555195),(0, 1, -42139337783609)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,6,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07963

namespace NOTTKernel.R07963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07963

namespace NOTTKernel.R07963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07963

namespace NOTTKernel.R07963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07963

namespace NOTTKernel.R07963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07963

namespace NOTTKernel.R07963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07963

namespace NOTTKernel.R07963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07963
