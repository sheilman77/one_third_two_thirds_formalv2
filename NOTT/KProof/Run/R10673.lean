import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011376978758,[],[[35072939883570000,7,4,5],[29854120232850000,7,7,8],[17536469941785000000,32,8,200,1849,9245,3],[12641087510000000,1,0],[12641087510000000,1,1],[12641087510000000,1,2],[12641087510000000,1,3],[12641087510000000,1,4],[12641087510000000,1,5],[12641087510000000,1,6],[12641087510000000,1,7],[12641087510000000,1,8]]⟩
def wire : List Int := (([9,7,-30334245509501,17,0,0,0,3518670967114,0,0,1,1,0,3517406858363,0,1,0,1264108751,2,1,0,3517406858363,0,1,0,1264108751,3,2,1,3516142749612,0,2,2,2528217502,1,2528217502,5,2,1,3516142749612,0,1,1,2528217502,7,3,1,3514878640861] ++ [0,2,5,3792326253,3,3792326253,15,4,1,4385352452917,0,1,7,-3481895248224,31,5,1,5056435003,0,1,15,21901480089570,47,5,1,8633406490911,0,1,15,-21240270189970,63,6,1,4253110472997,0,2,47,26281776107484,31,-25488324227964,95,6,1,3792326252,0,1,31,7584652506]) ++ ([127,7,1,4251846364246,0,2,95,-29736378265958,63,8848761257,255,8,1,523146073823,0,1,127,29829602323384,303,6,1,8110260417088,0,1,47,3138876442938,319,7,1,3729964399174,0,2,303,30662072125398,63,3662022516761,383,8,1,3728700290423,0,2,319,10112870008,127,4185168590584,511,9] ++ [1,0,0,2,383,33558302613807,255,4708314664407]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,303,319,383,511],17,511,-30334245509501,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3518670967114,0,23236292868191,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,303,319,383,511]⟩] (HAppend.hAppend [⟨1,3517406858363,0,23235028759440,[(0, 1264108751)],[1,3,5,7,15,31,47,63,95,127,255,303,319,383,511]⟩] [⟨2,3517406858363,0,23235028759440,[(0, 1264108751)],[2,3,7,15,31,47,63,95,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3516142749612,0,23232500541938,[(2, 2528217502),(1, 2528217502)],[3,7,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3516142749612,0,23232500541938,[(1, 2528217502)],[5,7,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3514878640861,0,23228708215685,[(5, 3792326253),(3, 3792326253)],[7,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4385352452917,0,26710603463909,[(7, -3481895248224)],[15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5056435003,0,4809123374339,[(15, 21901480089570)],[31,63,95,127,255,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,8633406490911,0,60828541856532,[(15, -21240270189970)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4253110472997,0,34546765749048,[(47, 26281776107484),(31, -25488324227964)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,3792326252,0,4801538721833,[(31, 7584652506)],[95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4251846364246,0,34537916987791,[(95, -29736378265958),(63, 8848761257)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,523146073823,0,4708314664407,[(127, 29829602323384)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,8110260417088,0,64230487609213,[(47, 3138876442938)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3729964399174,0,33568415483815,[(303, 30662072125398),(63, 3662022516761)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,3728700290423,0,33558302613807,[(319, 10112870008),(127, 4185168590584)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 33558302613807),(255, 4708314664407)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,255,303,319,383]⟩
def initial : Sparse.Cells := [(16, 27, 65705648482596),(15, 18, -525843183842334),(14, 9, -240258849373947),(13, 3, -155729849556753),(12, 9, -54875446703259),(11, 9, -323341867613715),(10, 3, -35698474089429),(9, 6, -198487351293954),(8, 3, -165146478885567),(7, 3, -35721228046947),(6, 3, -101425668315657),(5, 3, -90979982570985),(4, 1, -30330453183248),(3, 2, -60660906366496),(2, 1, -30332981400750),(1, 1, -30332981400750),(0, 1, -30334245509501)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩,⟨5,19,[]⟩,⟨7,13,[]⟩,⟨15,8,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10673

namespace NOTTKernel.R10673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10673

namespace NOTTKernel.R10673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10673

namespace NOTTKernel.R10673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10673

namespace NOTTKernel.R10673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10673

namespace NOTTKernel.R10673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10673

namespace NOTTKernel.R10673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10673
