import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066113543120,[],[[108747142524200000,3,5,6,5],[46559001600300000,8,6,7],[425662841472800000,6,7],[82641928900000000,1,0],[82641928900000000,1,1],[82641928900000000,1,2],[82641928900000000,1,3],[82641928900000000,1,4],[82641928900000000,1,5],[82641928900000000,1,6],[82641928900000000,1,7]]⟩
def wire : List Int := (([8,3,-27430257994882,20,0,0,0,4718608400416,0,0,1,1,1,4710344207526,0,1,0,8264192890,3,2,1,4702080014636,0,1,1,16528385780,7,3,1,4693815821746,0,1,3,24792578670,15,4,1,4786686471404,0,1,7,-371482598632,31,5,1,4778422278514,0,1] ++ [15,41320964450,47,5,1,3589816010725,0,1,15,5984352303395,63,6,1,3581551817835,0,2,47,49585157340,31,7181222764074,95,6,1,1201729350836,0,1,31,21460157566068,127,7,1,4858890157,0,2,95,8378093224753,63,25036850493746,128,1,1,4713749510259,0,1,0,4858890157,129,2]) ++ ([1,4705485317369,0,2,128,16528385780,1,9717780314,131,3,1,4697221124479,0,2,129,24792578670,3,14576670471,135,4,1,4688956931589,0,2,131,33056771560,7,19435560628,143,5,1,4781827581247,0,2,135,-464353248290,15,24294450785,159,6,1,4773563388357,0,2,143,49585157340,31,29153340942] ++ [175,6,1,3584957120568,0,2,143,7181222764074,47,29153340942,191,7,1,3576692927678,0,3,175,57849350230,159,8378093224753,63,34012231099,223,7,1,1196870460679,0,2,159,25036850493746,95,34012231099,255,8,1,0,0,3,223,9574963685432,191,28613543421424,127,38871121256]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,128,129,131,135,143,159,175,191,223,255],20,255,-27430257994882,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4718608400416,0,29596545435235,[],[0,1,3,7,15,31,47,63,95,127,128,129,131,135,143,159,175,191,223,255]⟩] [⟨1,4710344207526,0,29588281242345,[(0, 8264192890)],[1,3,7,15,31,47,63,95,127,129,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,4702080014636,0,29571752856565,[(1, 16528385780)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,4693815821746,0,29546960277895,[(3, 24792578670)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨4,4786686471404,0,29918442876527,[(7, -371482598632)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4778422278514,0,29877121912077,[(15, 41320964450)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨6,3589816010725,0,25125306772342,[(15, 5984352303395)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3581551817835,0,25075721615002,[(47, 49585157340),(31, 7181222764074)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,1201729350836,0,8416964346009,[(31, 21460157566068)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,4858890157,0,38871121256,[(95, 8378093224753),(63, 25036850493746)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4713749510259,0,34271423824238,[(0, 4858890157)],[128,129,131,135,143,159,175,191,223,255]⟩] [⟨11,4705485317369,0,34254895438458,[(128, 16528385780),(1, 9717780314)],[129,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,4697221124479,0,34230102859788,[(129, 24792578670),(3, 14576670471)],[131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4688956931589,0,34197046088228,[(131, 33056771560),(7, 19435560628)],[135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4781827581247,0,34661399336518,[(135, -464353248290),(15, 24294450785)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4773563388357,0,34611814179178,[(143, 49585157340),(31, 29153340942)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,3584957120568,0,28671392771654,[(143, 7181222764074),(47, 29153340942)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3576692927678,0,28613543421424,[(175, 57849350230),(159, 8378093224753),(63, 34012231099)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1196870460679,0,9574963685432,[(159, 25036850493746),(95, 34012231099)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 9574963685432),(191, 28613543421424),(127, 38871121256)],[255]⟩]))))))).toArray,[1,3,7,15,31,47,63,95,127,128,129,131,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(19, 24, 172395122733102),(18, 7, -22439108325970),(17, 14, -282850023626156),(16, 6, -124842327241274),(15, 6, -166443546613889),(14, 5, -139009791269807),(13, 4, -109424517291258),(12, 3, -82162450329024),(11, 2, -54821146740623),(10, 1, -27425399104725),(9, 3, 9953287623500),(8, 1, -6250676905656),(7, 2, -42247829683089),(6, 1, -21767803132779),(5, 1, -27710834471724),(4, 1, -27752155436174),(3, 1, -27380672837542),(2, 1, -27405465416212),(1, 1, -27421993801992),(0, 1, -27430257994882)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨128,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11083

namespace NOTTKernel.R11083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11083

namespace NOTTKernel.R11083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11083

namespace NOTTKernel.R11083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11083

namespace NOTTKernel.R11083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11083

namespace NOTTKernel.R11083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11083

namespace NOTTKernel.R11083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11083
