import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008290791960,[],[[46820039063950000,7,4,5],[31799609360500000,4,6,7],[1182280973117000000000,5,5,7],[190885951344150000000,25,7,20,173],[10363489950000000,1,0],[10363489950000000,1,1],[10363489950000000,1,2],[10363489950000000,1,3],[10363489950000000,1,4],[10363489950000000,1,5],[10363489950000000,1,6],[10363489950000000,1,7]]⟩
def wire : List Int := (([8,1,-31388375351214,18,0,0,0,3826009818840,0,0,1,1,1,3824973469845,0,1,0,1036348995,2,1,1,3824973469845,0,1,0,1036348995,3,2,1,3823937120850,0,2,2,2072697990,1,2072697990,5,2,1,3823937120850,0,1,1,2072697990,7,3,1,3822900771855] ++ [0,2,5,3109046985,3,3109046985,15,4,1,6191007582527,0,1,7,-9472427242688,31,5,1,344255256203,0,1,15,29233761631620,47,5,1,8530563309308,0,1,15,-11697778633905,63,6,1,2683810982984,0,2,47,35080513957944,31,-14037334360686,79,5,1,5848825024313,0,1,15,1710912791070]) ++ ([95,6,1,2072697989,0,2,79,35080513957944,31,2053095349284,111,6,1,8188380751094,0,2,79,-14037334360686,47,2053095349284,127,7,1,2341628424770,0,3,111,40927266284268,95,-16376890087467,63,2395277907498,175,6,1,6188934884538,0,1,47,14049770548620,191,7,1,342182558214,0,2,175,40927266284268] ++ [63,16391398973390,239,7,1,5846752326324,0,2,175,2395277907498,111,16391398973390,255,8,1,0,0,3,239,46774018610592,191,2737460465712,127,18733027398160]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,175,191,239,255],18,255,-31388375351214,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3826009818840,0,24176785142879,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨1,3824973469845,0,24175748793884,[(0, 1036348995)],[1,3,5,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3824973469845,0,24175748793884,[(0, 1036348995)],[2,3,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨3,3823937120850,0,24173676095894,[(2, 2072697990),(1, 2072697990)],[3,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3823937120850,0,24173676095894,[(1, 2072697990)],[5,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3822900771855,0,24170567048909,[(5, 3109046985),(3, 3109046985)],[7,15,31,47,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6191007582527,0,33642994291597,[(7, -9472427242688)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,344255256203,0,4409232659977,[(15, 29233761631620)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,8530563309308,0,54209373397046,[(15, -11697778633905)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2683810982984,0,19128859439102,[(47, 35080513957944),(31, -14037334360686)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5848825024313,0,37436651268637,[(15, 1710912791070)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2072697989,0,2356137310693,[(79, 35080513957944),(31, 2053095349284)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8188380751094,0,59660293682428,[(79, -14037334360686),(47, 2053095349284)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2341628424770,0,18733027398160,[(111, 40927266284268),(95, -16376890087467),(63, 2395277907498)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,6188934884538,0,43664726749980,[(47, 14049770548620)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,342182558214,0,2737460465712,[(175, 40927266284268),(63, 16391398973390)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,5846752326324,0,46774018610592,[(175, 2395277907498),(111, 16391398973390)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(239, 46774018610592),(191, 2737460465712),(127, 18733027398160)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(17, 36, 118366256860296),(16, 9, -321014371755120),(15, 9, -23767604277180),(14, 3, -115507777755651),(13, 18, -319649571961020),(12, 6, -311040821562303),(11, 6, -40892655809838),(10, 3, -117431015126586),(9, 6, -129390019214673),(8, 3, -157657089401511),(7, 3, -34862468604936),(6, 3, -122563753499796),(5, 3, -94146471771732),(4, 1, -31385266304229),(3, 2, -62770532608458),(2, 1, -31387339002219),(1, 1, -31387339002219),(0, 1, -31388375351214)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,13,[1,7,11,12]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07912

namespace NOTTKernel.R07912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07912

namespace NOTTKernel.R07912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07912

namespace NOTTKernel.R07912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07912

namespace NOTTKernel.R07912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07912

namespace NOTTKernel.R07912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07912

namespace NOTTKernel.R07912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07912
