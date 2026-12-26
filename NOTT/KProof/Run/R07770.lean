import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016141118742,[],[[715826723991000000000,5,6,8],[4288131121079000,12,4,6],[71186887892100000,26,7,20000,163707],[178615219854400000000,26,8,20,177],[17934576380000000,1,0],[17934576380000000,1,1],[17934576380000000,1,2],[17934576380000000,1,3],[17934576380000000,1,4],[17934576380000000,1,5],[17934576380000000,1,6],[17934576380000000,1,7],[17934576380000000,1,8]]⟩
def wire : List Int := (([9,1,-37519759567772,20,0,0,0,5012183273672,0,0,1,1,1,5010389816034,0,1,0,1793457638,2,1,1,5010389816034,0,1,0,1793457638,3,2,1,5008596358396,0,2,2,3586915276,1,3586915276,5,2,1,5008596358396,0,1,1,3586915276,7,3,1,5006802900758] ++ [0,2,5,5380372914,3,5380372914,15,4,1,5720836167111,0,1,7,-2856133065412,23,4,1,716878322041,0,1,7,17159698314868,31,5,1,1430911588394,0,2,23,-3570166331765,15,21449622893585,47,5,1,5719042709473,0,1,15,8967288190,63,6,1,1429118130756,0,2,47,25739547472302]) ++ ([31,10760745828,79,5,1,8575520382570,0,1,15,-14273421077295,95,6,1,4285595803853,0,2,79,25739547472302,31,-17128105292754,111,6,1,8573726924932,0,2,79,10760745828,47,-17128105292754,127,7,1,4283802346215,0,3,111,30029472051019,95,12554203466,63,-19982789508213,191,7,1,3586915276,0,1] ++ [63,9978718508360,255,8,1,2858271130735,0,2,191,-22837473723672,127,11404249723840,367,7,1,5715455794197,0,1,111,20007897915145,383,8,1,1425531215480,0,2,367,34319396629736,127,22866169045880,511,9,1,0,0,2,383,12829780939320,255,25724440176615]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511],20,511,-37519759567772,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5012183273672,0,26476738436062,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] [⟨1,5010389816034,0,26474944978424,[(0, 1793457638)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,5010389816034,0,26474944978424,[(0, 1793457638)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] [⟨3,5008596358396,0,26471358063148,[(2, 3586915276),(1, 3586915276)],[3,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5008596358396,0,26471358063148,[(1, 3586915276)],[5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5006802900758,0,26465977690234,[(5, 5380372914),(3, 5380372914)],[7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5720836167111,0,34326068600716,[(7, -2856133065412)],[15,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,716878322041,0,9306279375366,[(7, 17159698314868)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1430911588394,0,12876445707131,[(23, -3570166331765),(15, 21449622893585)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,5719042709473,0,38605232433605,[(15, 8967288190)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1429118130756,0,12865684961303,[(47, 25739547472302),(31, 10760745828)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,8575520382570,0,61448051660968,[(15, -14273421077295)],[79,95,111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4285595803853,0,35708504188666,[(79, 25739547472302),(31, -17128105292754)],[95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8573726924932,0,65725422036219,[(79, 10760745828),(47, -17128105292754)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4283802346215,0,35695949985200,[(111, 30029472051019),(95, 12554203466),(63, -19982789508213)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3586915276,0,2886966452943,[(63, 9978718508360)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,2858271130735,0,25724440176615,[(191, -22837473723672),(127, 11404249723840)],[255,511]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5715455794197,0,47149177569056,[(111, 20007897915145)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,1425531215480,0,12829780939320,[(367, 34319396629736),(127, 22866169045880)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 12829780939320),(255, 25724440176615)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383]⟩
def initial : Sparse.Cells := [(19, 63, 105594050269554),(18, 30, -287736623865528),(17, 6, -216288798841359),(16, 33, -840469279872813),(15, 9, -82481747828220),(14, 24, -826152261903705),(13, 6, -336336186332229),(12, 9, -317970575731407),(11, 3, -163915658893953),(10, 9, -172290214403460),(9, 3, -121068493797498),(8, 6, -128504927497836),(7, 3, -61047901521228),(6, 3, -121095395662068),(5, 3, -112526996465832),(4, 1, -37514379194858),(3, 2, -75028758389716),(2, 1, -37517966110134),(1, 1, -37517966110134),(0, 1, -37519759567772)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,41,[]⟩,⟨2,34,[]⟩]
def batchB002 : List Choice := [⟨3,29,[]⟩,⟨5,29,[]⟩,⟨7,25,[]⟩]
def batchB005 : List Choice := [⟨15,10,[]⟩,⟨23,27,[]⟩,⟨31,10,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R07770

namespace NOTTKernel.R07770
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07770
