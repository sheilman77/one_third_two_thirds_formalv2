import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[433236662900900000,0,6,8],[7390971427200000,2,3,4],[61431482885000000000,5,5,6],[27291912297810000,7,6,7],[1364595614890000000000,5,7,8],[6822978074450000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-13063610257484,22,0,0,0,1455504705798,0,0,1,1,0,1445403695697,0,1,0,10101010101,2,1,0,1445403695697,0,1,0,10101010101,3,2,1,1435302685596,0,2,2,20202020202,1,20202020202,5,2,1,1435302685596,0,1,1,20202020202,7,3,1,1425201675495] ++ [0,2,5,30303030303,3,30303030303,15,4,1,3371648814788,0,1,7,-7785788557172,23,4,1,1562920093938,0,1,7,-550873673772,31,5,1,3509367233231,0,2,23,-9732235696465,15,-688592092215,47,5,1,3238684838917,0,1,15,664819879355,63,6,1,3376403257360,0,2,47,-826310510658]) ++ ([31,797783855226,127,7,1,20202020201,0,1,63,23493408660113,143,5,1,3361547804688,0,1,15,50505050500,159,6,1,3499266223131,0,2,143,-826310510658,31,60606060600,175,6,1,3228583828817,0,2,143,797783855226,47,60606060600,191,7,1,3366302247260,0,3,175,-964028929101,159,930747831097] ++ ([63,70707070700,255,8,1,10101010101,0,2,191,26849609897272,127,80808080800,399,6,1,3351446794587,0,1,143,4392972689615,415,7,1,3489165213030,0,2,399,-964028929101,159,4403073699716,431,7,1,3218482818716,0,2,399,930747831097,175,4403073699716,447,8,1,3356201237159,0,3,431,-1101747347544] ++ [415,1063711806968,191,4413174709817,511,9,1,0,0,2,447,30205811134431,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447,511],22,511,-13063610257484,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1455504705798,0,14240406377417,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447,511]⟩] [⟨1,1445403695697,0,14230305367316,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447,511]⟩]) (HAppend.hAppend [⟨2,1445403695697,0,14230305367316,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447,511]⟩] (HAppend.hAppend [⟨3,1435302685596,0,14210103347114,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1435302685596,0,14210103347114,[(1, 20202020202)],[5,7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1425201675495,0,14179800316811,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3371648814788,0,23503635200519,[(7, -7785788557172)],[15,31,47,63,127,143,159,175,191,255,399,415,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1562920093938,0,14730673990583,[(7, -550873673772)],[23,31,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3509367233231,0,24462909687048,[(23, -9732235696465),(15, -688592092215)],[31,63,127,159,191,255,415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3238684838917,0,22838815321164,[(15, 664819879355)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3376403257360,0,23665125831822,[(47, -826310510658),(31, 797783855226)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,20202020201,0,171717171709,[(63, 23493408660113)],[127,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3361547804688,0,26774273914306,[(15, 50505050500)],[143,159,175,191,255,399,415,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,3499266223131,0,27871266819278,[(143, -826310510658),(31, 60606060600)],[159,191,255,415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3228583828817,0,25976490059080,[(143, 797783855226),(47, 60606060600)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3366302247260,0,26940518988181,[(175, -964028929101),(159, 930747831097),(63, 70707070700)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,10101010101,0,90909090909,[(191, 26849609897272),(127, 80808080800)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨17,3351446794587,0,30034811617984,[(143, 4392972689615)],[399,415,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,3489165213030,0,31269522941399,[(399, -964028929101),(159, 4403073699716)],[415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3218482818716,0,29104063786887,[(399, 930747831097),(175, 4403073699716)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3356201237159,0,30205811134431,[(431, -1101747347544),(415, 1063711806968),(191, 4413174709817)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 30205811134431),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,399,415,431,447]⟩
def initial : Sparse.Cells := [(21, 78, 768956587730925),(20, 45, -749750872026672),(19, 9, -139836871337475),(18, 12, -210921022050828),(17, 3, -49035945041805),(16, 33, 156445958708205),(15, 24, -507757987229697),(14, 6, -120011611987257),(13, 9, -198620653519164),(12, 3, -62214863110650),(11, 9, 19086035676174),(10, 9, -192354642264843),(9, 3, -60371918624085),(8, 6, -134290495240140),(7, 3, -40661633611950),(6, 3, -62366378262150),(5, 3, -39009012590634),(4, 1, -13033307227181),(3, 2, -26066614454362),(2, 1, -13053509247383),(1, 1, -13053509247383),(0, 1, -13063610257484)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10451

namespace NOTTKernel.R10451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10451

namespace NOTTKernel.R10451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10451

namespace NOTTKernel.R10451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10451

namespace NOTTKernel.R10451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10451

namespace NOTTKernel.R10451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10451

namespace NOTTKernel.R10451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10451
