import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861821471176917,[],[[55280034619254072448964000000,0,6,7],[985509006977459174505500000,4,5,6],[3260281664539030774711110000,8,6,7],[268399611108300000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-14576359405584,20,0,0,1,2783996111081,0,0,1,1,1,2771496111081,0,1,0,12500000000,3,2,1,2758996111081,0,1,1,25000000000,7,3,1,2746496111081,0,1,3,37500000000,15,4,1,2739902455083,0,1,7,26374623992,31,5,1,2733308799085,0,1] ++ [15,32968279990,47,5,1,2640365012167,0,1,15,497687214580,63,6,1,2633771356169,0,2,47,39561935988,31,597224657496,95,6,1,112037442916,0,1,31,15727628137014,127,7,1,12500000000,0,2,95,696762100412,63,18348899493183,128,1,1,2771496111081,0,1,0,4563376678920,129,2]) ++ ([1,2758996111081,0,2,128,25000000000,1,4575876678920,131,3,1,2746496111081,0,2,129,37500000000,3,4588376678920,135,4,1,2733996111081,0,2,131,50000000000,7,4600876678920,143,5,1,2727402455083,0,2,135,32968279990,15,4613376678920,159,6,1,2720808799085,0,2,143,39561935988,31,4625876678920] ++ [175,6,1,2627865012167,0,2,143,597224657496,47,4625876678920,191,7,1,2621271356169,0,3,175,46155591986,159,696762100412,63,4638376678920,223,7,1,99537442916,0,2,159,18348899493183,95,87500000000,255,8,1,0,0,3,223,796299543328,191,20970170849352,127,100000000000]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,128,129,131,135,143,159,175,191,223,255],20,255,-14576359405584,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2783996111081,0,16658733141408,[],[0,1,3,7,15,31,47,63,95,127,128,129,131,135,143,159,175,191,223,255]⟩] [⟨1,2771496111081,0,16646233141408,[(0, 12500000000)],[1,3,7,15,31,47,63,95,127,129,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,2758996111081,0,16621233141408,[(1, 25000000000)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,2746496111081,0,16583733141408,[(3, 37500000000)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨4,2739902455083,0,16557358517416,[(7, 26374623992)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2733308799085,0,16524390237426,[(15, 32968279990)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨6,2640365012167,0,18488461429171,[(15, 497687214580)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2633771356169,0,18448899493183,[(47, 39561935988),(31, 597224657496)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,112037442916,0,796762100412,[(31, 15727628137014)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,12500000000,0,100000000000,[(95, 696762100412),(63, 18348899493183)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2771496111081,0,19330229252489,[(0, 4563376678920)],[128,129,131,135,143,159,175,191,223,255]⟩] [⟨11,2758996111081,0,19305229252489,[(128, 25000000000),(1, 4575876678920)],[129,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2746496111081,0,19267729252489,[(129, 37500000000),(3, 4588376678920)],[131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2733996111081,0,19217729252489,[(131, 50000000000),(7, 4600876678920)],[135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2727402455083,0,19184760972499,[(135, 32968279990),(15, 4613376678920)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2720808799085,0,19145199036511,[(143, 39561935988),(31, 4625876678920)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,2627865012167,0,21016326441338,[(143, 597224657496),(47, 4625876678920)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2621271356169,0,20970170849352,[(175, 46155591986),(159, 696762100412),(63, 4638376678920)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,99537442916,0,796299543328,[(159, 18348899493183),(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 796299543328),(191, 20970170849352),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,3,7,15,31,47,63,95,127,128,129,131,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(19, 24, 234175419018692),(18, 7, 52516512562400),(17, 14, -128695227484992),(16, 6, -55696963489980),(15, 6, -58949996032110),(14, 5, -49331665889368),(13, 4, -39601930906656),(12, 3, -29851448179992),(11, 2, -19975965453328),(10, 1, -10012982726664),(9, 3, 10897645247060),(8, 1, 1285611635412),(7, 2, -27782527475130),(6, 1, -13977297567012),(5, 1, -14442016501602),(4, 1, -14474984781592),(3, 1, -14501359405584),(2, 1, -14538859405584),(1, 1, -14563859405584),(0, 1, -14576359405584)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨128,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11082

namespace NOTTKernel.R11082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11082

namespace NOTTKernel.R11082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11082

namespace NOTTKernel.R11082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11082

namespace NOTTKernel.R11082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11082

namespace NOTTKernel.R11082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11082

namespace NOTTKernel.R11082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11082
