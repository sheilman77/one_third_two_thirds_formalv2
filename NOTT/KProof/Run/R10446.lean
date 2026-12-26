import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034605426563,[],[[31344513263030000,7,6,7],[334480830186100000,4,7,8],[17603701859175000000,32,8,200,1849,9245,3],[38450473960000000,1,0],[38450473960000000,1,1],[38450473960000000,1,2],[38450473960000000,1,3],[38450473960000000,1,4],[38450473960000000,1,5],[38450473960000000,1,6],[38450473960000000,1,7],[38450473960000000,1,8]]⟩
def wire : List Int := (([9,7,-29771390641376,24,0,0,0,3555345798396,0,0,1,1,0,3551500751000,0,1,0,3845047396,2,1,0,3551500751000,0,1,0,3845047396,3,2,1,3547655703604,0,2,2,7690094792,1,7690094792,5,2,1,3547655703604,0,1,1,7690094792,7,3,1,3543810656208] ++ [0,2,5,11535142188,3,11535142188,15,4,1,4562535530341,0,1,7,-4074899496532,23,4,1,3783467653188,0,1,7,-958627987920,31,5,1,4802192527321,0,2,23,-5093624370665,15,-1198284984900,47,5,1,4558690482945,0,1,15,19225236980,63,6,1,4798347479925,0,2,47,-1437941981880]) ++ ([31,23070284376,127,7,1,880983229074,0,1,63,27421549755957,143,5,1,4104831463012,0,1,15,2288520336645,159,6,1,4344488459992,0,2,143,-1437941981880,31,2746224403974,175,6,1,4100986415616,0,2,143,23070284376,47,2746224403974,191,7,1,4340643412596,0,3,175,-1677598978860,159,26915331772] ++ ([63,3203928471303,255,8,1,423279161745,0,2,191,31338914006808,127,3661632538632,279,5,1,3360188491443,0,1,23,2116395808725,287,6,1,4378913365576,0,2,279,-6112349244798,31,2539674970470,319,7,1,4375068318180,0,2,287,26915331772,63,2962954132215,383,8,1,457704067329,0,2,319,31338914006808] ++ [127,3386233293960,415,7,1,3921209298247,0,2,287,3203928471303,159,2962954132215,447,8,1,3917364250851,0,3,415,30760379168,319,3661632538632,191,3386233293960,511,9,1,0,0,3,447,35256278257659,383,4119336605961,255,3809512455705])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447,511],24,511,-29771390641376,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3555345798396,0,28886582960461,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447,511]⟩] [⟨1,3551500751000,0,28882737913065,[(0, 3845047396)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3551500751000,0,28882737913065,[(0, 3845047396)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,3547655703604,0,28875047818273,[(2, 7690094792),(1, 7690094792)],[3,7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3547655703604,0,28875047818273,[(1, 7690094792)],[5,7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3543810656208,0,28863512676085,[(5, 11535142188),(3, 11535142188)],[7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4562535530341,0,33473978005394,[(7, -4074899496532)],[15,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3783467653188,0,29822140664005,[(7, -958627987920)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,4802192527321,0,34915765034670,[(23, -5093624370665),(15, -1198284984900)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4558690482945,0,33454752768414,[(15, 19225236980)],[47,63,127,175,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4798347479925,0,34892694750294,[(47, -1437941981880),(31, 23070284376)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨11,880983229074,0,7471144994337,[(63, 27421549755957)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4104831463012,0,33493897768029,[(15, 2288520336645)],[143,159,175,191,255,415,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4344488459992,0,35175341794285,[(143, -1437941981880),(31, 2746224403974)],[159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4100986415616,0,33470827483653,[(143, 23070284376),(47, 2746224403974)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4340643412596,0,35148426462513,[(175, -1677598978860),(159, 26915331772),(63, 3203928471303)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,423279161745,0,3809512455705,[(191, 31338914006808),(127, 3661632538632)],[255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,3360188491443,0,29372816699743,[(23, 2116395808725)],[279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4378913365576,0,35485165944541,[(279, -6112349244798),(31, 2539674970470)],[287,319,383,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4375068318180,0,35458250612769,[(287, 26915331772),(63, 2962954132215)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,457704067329,0,4119336605961,[(319, 31338914006808),(127, 3386233293960)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,3921209298247,0,35287038636827,[(287, 3203928471303),(159, 2962954132215)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,3917364250851,0,35256278257659,[(415, 30760379168),(319, 3661632538632),(191, 3386233293960)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 35256278257659),(383, 4119336605961),(255, 3809512455705)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,279,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(23, 120, 448172819385906),(22, 60, -1767147397133385),(21, 18, -540741755485056),(20, 27, -69164804936712),(19, 18, -592481683757418),(18, 9, -301336888182210),(17, 3, -85771657608585),(16, 33, -67827673402749),(15, 24, -781656629466351),(14, 6, -187708198335267),(13, 9, -294906810734508),(12, 3, -94604098550661),(11, 9, -71259672947478),(10, 9, -318053620751091),(9, 3, -101411983849656),(8, 6, -212466232662051),(7, 3, -92120845034760),(6, 3, -101469659560596),(5, 3, -89244961071000),(4, 1, -29759855499188),(3, 2, -59519710998376),(2, 1, -29767545593980),(1, 1, -29767545593980),(0, 1, -29771390641376)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10446

namespace NOTTKernel.R10446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10446

namespace NOTTKernel.R10446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10446

namespace NOTTKernel.R10446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10446

namespace NOTTKernel.R10446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10446

namespace NOTTKernel.R10446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10446

namespace NOTTKernel.R10446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10446
