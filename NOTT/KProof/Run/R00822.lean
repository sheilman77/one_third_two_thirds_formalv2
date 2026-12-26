import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002788894149,[],[[267274072453500000,0,1,2],[541716194480500000,0,2,3],[155866855798100000,0,5,6],[17571438633900000000,25,6,20,157],[3984134500000000,1,0],[3984134500000000,1,1],[3984134500000000,1,2],[3984134500000000,1,3],[3984134500000000,1,4],[3984134500000000,1,5],[3984134500000000,1,6]]⟩
def wire : List Int := (([7,4,-5993392566727,18,0,0,0,354217666828,0,0,1,1,1,353819253378,0,1,0,398413450,2,1,1,353819253378,0,1,0,398413450,3,2,1,353420839928,0,2,2,796826900,1,796826900,5,2,1,353420839928,0,1,1,2673537551435,7,3,1,353022426478] ++ [0,2,5,1195240350,3,1195240350,9,2,1,353420839928,0,1,1,5417958771705,11,3,1,353022426478,0,2,9,1195240350,3,5418357185155,13,3,1,353022426478,0,2,9,2673935964885,5,1195240350,15,4,1,352624013028,0,3,13,1593653800,11,1593653800,7,1593653800,21,3]) ++ ([1,353022426478,0,1,5,1195240350,23,4,1,352624013028,0,2,21,1593653800,7,1593653800,29,4,1,352624013028,0,2,21,1593653800,13,1593653800,31,5,1,352225599578,0,3,29,1992067250,23,1992067250,15,1992067250,47,5,1,352225599578,0,1,15,1992067250,63,6] ++ [1,351827186128,0,2,47,2390480700,31,2390480700,95,6,1,398413450,0,1,31,3669631674749,127,7,1,0,0,2,95,2788894150,63,2462790302896]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,95,127],18,127,-5993392566727,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,354217666828,0,2471156985346,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,95,127]⟩] [⟨1,353819253378,0,2470758571896,[(0, 398413450)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨2,353819253378,0,2470758571896,[(0, 398413450)],[2,3,7,11,15,23,31,47,63,95,127]⟩] [⟨3,353420839928,0,2469961744996,[(2, 796826900),(1, 796826900)],[3,7,11,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,353420839928,0,2469961744996,[(1, 2673537551435)],[5,7,13,15,21,23,29,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,353022426478,0,2468766504646,[(5, 1195240350),(3, 1195240350)],[7,15,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,353420839928,0,2469961744996,[(1, 5417958771705)],[9,11,13,15,29,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,353022426478,0,2468766504646,[(9, 1195240350),(3, 5418357185155)],[11,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,353022426478,0,2468766504646,[(9, 2673935964885),(5, 1195240350)],[13,15,29,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,352624013028,0,2467172850846,[(13, 1593653800),(11, 1593653800),(7, 1593653800)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,353022426478,0,2468766504646,[(5, 1195240350)],[21,23,29,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,352624013028,0,2467172850846,[(21, 1593653800),(7, 1593653800)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,352624013028,0,2467172850846,[(21, 1593653800),(13, 1593653800)],[29,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,352225599578,0,2465180783596,[(29, 1992067250),(23, 1992067250),(15, 1992067250)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,352225599578,0,2465180783596,[(15, 1992067250)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,351827186128,0,2462790302896,[(47, 2390480700),(31, 2390480700)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,398413450,0,2788894150,[(31, 3669631674749)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(95, 2788894150),(63, 2462790302896)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,95]⟩
def initial : Sparse.Cells := [(17, 38, 10885985680502),(16, 15, 13700965166885),(15, 23, -59500989865241),(14, 8, -18212460966991),(13, 15, -41343509954350),(12, 3, -4532841178271),(11, 4, -18612152279838),(10, 1, -3318261361492),(9, 8, -18228397504991),(8, 2, -1219360778179),(7, 3, -1721520423666),(6, 1, -575035381572),(5, 3, -15300265533546),(4, 1, -3319456601842),(3, 2, -11984394652754),(2, 1, -5992994153277),(1, 1, -5992994153277),(0, 1, -5993392566727)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,45,[]⟩]
def batchB002 : List Choice := [⟨3,22,[]⟩,⟨5,16,[]⟩,⟨7,12,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00822

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00822

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00822

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00822

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00822

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00822

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00822

namespace NOTTKernel.R00822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00822
