import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016054836872,[],[[27489987087630000,7,4,5],[26575413684640000,7,5,6],[22947164036210000,7,6,7],[229874351915200000,6,7],[20068546090000000,1,0],[20068546090000000,1,1],[20068546090000000,1,2],[20068546090000000,1,3],[20068546090000000,1,4],[20068546090000000,1,5],[20068546090000000,1,6],[20068546090000000,1,7]]⟩
def wire : List Int := (([8,7,-19774699610798,26,0,0,0,2314798356020,0,0,1,1,0,2312791501411,0,1,0,2006854609,2,1,0,2312791501411,0,1,0,2006854609,3,2,1,3094919556204,0,2,2,-1564256109586,1,-1564256109586,5,2,1,2310784646802,0,1,1,4013709218,7,3,1,3753444608727] ++ ([0,2,5,-4327979885775,3,-1975575157569,15,4,1,4434701383182,0,1,7,-2725027097820,31,5,1,1000432190747,0,1,15,17171345962175,47,5,1,3863619961741,0,1,15,2855407107205,63,6,1,429350769306,0,2,47,20605615154610,31,3426488528646,71,4,1,3543910956842,0,1,7,838134607540] ++ [79,5,1,4225167731297,0,2,71,-3406283872275,15,1047668259425,95,6,1,790898538862,0,2,79,20605615154610,31,1257201911310,111,6,1,3654086309856,0,2,79,3426488528646,47,1257201911310,127,7,1,219817117421,0,3,111,24039884347045,95,3997569950087,63,1466735563195,131,3,1,2875102438783,0,1])) ++ ([3,659451352263,135,4,1,3533627491306,0,2,131,-2634100210092,7,879268469684,143,5,1,4214884265761,0,2,135,-3406283872275,15,1099085587105,159,6,1,780615073326,0,2,143,20605615154610,31,1318902704526,175,6,1,3643802844320,0,2,143,3426488528646,47,1318902704526,191,7,1,209533651885,0,3] ++ ([175,24039884347045,159,3997569950087,63,1538719821947,199,5,1,3324093839421,0,2,135,1047668259425,71,1099085587105,207,6,1,4005350613876,0,3,199,-4087540646730,143,1257201911310,79,1318902704526,223,7,1,571081421441,0,3,207,24039884347045,159,1466735563195,95,1538719821947,239,7,1,3434269192435,0,3,207,3997569950087] ++ [175,1466735563195,111,1538719821947,255,8,1,0,0,4,239,27474153539480,223,4568651371528,191,1676269215080,127,1758536939368])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,131,135,143,159,175,191,199,207,223,239,255],26,255,-19774699610798,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2314798356020,0,16765837108080,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,131,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2312791501411,0,16763830253471,[(0, 2006854609)],[1,3,5,7,15,31,47,63,71,79,95,111,127,131,135,143,159,175,191,199,207,223,239,255]⟩] [⟨2,2312791501411,0,17547965162873,[(0, 2006854609)],[2,3,7,15,31,47,63,71,79,95,111,127,131,135,143,159,175,191,199,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,3094919556204,0,19112221272459,[(2, -1564256109586),(1, -1564256109586)],[3,7,15,31,47,63,71,79,95,111,127,131,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2310784646802,0,16759816544253,[(1, 4013709218)],[5,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3753444608727,0,21087796430028,[(5, -4327979885775),(3, -1975575157569)],[7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4434701383182,0,23812823527848,[(7, -2725027097820)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1000432190747,0,6641477565673,[(15, 17171345962175)],[31,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,3863619961741,0,23820604191637,[(15, 2855407107205)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,429350769306,0,3214989037027,[(47, 20605615154610),(31, 3426488528646)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3543910956842,0,22955438171790,[(7, 838134607540)],[71,79,95,111,127,199,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4225167731297,0,26361722044065,[(71, -3406283872275),(15, 1047668259425)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,790898538862,0,5756106889455,[(79, 20605615154610),(31, 1257201911310)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3654086309856,0,25798421286413,[(79, 3426488528646),(47, 1257201911310)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,219817117421,0,1758536939368,[(111, 24039884347045),(95, 3997569950087),(63, 1466735563195)],[127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2875102438783,0,20239070237410,[(3, 659451352263)],[131,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3533627491306,0,22873170447502,[(131, -2634100210092),(7, 879268469684)],[135,143,159,175,191,199,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4214884265761,0,26279454319777,[(135, -3406283872275),(15, 1099085587105)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,780615073326,0,5673839165167,[(143, 20605615154610),(31, 1318902704526)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3643802844320,0,25716153562125,[(143, 3426488528646),(47, 1318902704526)],[175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,209533651885,0,1676269215080,[(175, 24039884347045),(159, 3997569950087),(63, 1538719821947)],[191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3324093839421,0,24520995071843,[(135, 1047668259425),(71, 1099085587105)],[199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4005350613876,0,28608535718573,[(199, -4087540646730),(143, 1257201911310),(79, 1318902704526)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,571081421441,0,4568651371528,[(207, 24039884347045),(159, 1466735563195),(95, 1538719821947)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,3434269192435,0,27474153539480,[(207, 3997569950087),(175, 1466735563195),(111, 1538719821947)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 27474153539480),(223, 4568651371528),(191, 1676269215080),(127, 1758536939368)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,131,135,143,159,175,191,199,207,223,239]⟩
def initial : Sparse.Cells := [(25, 136, 404909950902840),(24, 42, -879176940249196),(23, 42, -111842617622804),(22, 22, -550626081930970),(21, 8, -174378802115964),(20, 28, -20191857513278),(19, 11, -246299998499077),(18, 11, -65919168926455),(17, 8, -207338047890544),(16, 5, -114707097017590),(15, 2, -41354995027024),(14, 24, -18816864541290),(13, 9, -200179968313731),(12, 9, -54157391993037),(11, 6, -154179938268258),(10, 3, -68207303156814),(9, 6, -25617006287880),(8, 3, -70330566951279),(7, 3, -27382750386369),(6, 3, -78896788272894),(5, 3, -70721706979434),(4, 1, -19768679046971),(3, 2, -42673897731550),(2, 1, -19772692756189),(1, 1, -19772692756189),(0, 1, -19774699610798)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10554

namespace NOTTKernel.R10554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10554

namespace NOTTKernel.R10554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10554

namespace NOTTKernel.R10554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10554

namespace NOTTKernel.R10554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10554

namespace NOTTKernel.R10554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10554

namespace NOTTKernel.R10554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10554
