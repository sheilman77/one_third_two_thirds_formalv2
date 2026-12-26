import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006843979865,[],[[35617840684400000,7,0,1],[28764318631210000,7,6,7],[178089203422000000000,25,7,20,173],[8554974830000000,1,0],[8554974830000000,1,1],[8554974830000000,1,2],[8554974830000000,1,3],[8554974830000000,1,4],[8554974830000000,1,5],[8554974830000000,1,6],[8554974830000000,1,7]]⟩
def wire : List Int := (([8,1,-28105485529329,20,0,0,0,4453909478513,0,0,1,1,1,5988482380,0,1,0,4447920996133,2,1,1,8014838049470,0,1,0,-3560928570957,3,2,1,3566917053337,0,2,2,8895841992266,1,-7121857141914,5,2,1,5132984897,0,1,1,1710994966,7,3,1,3566061555854] ++ [0,2,5,-10682785712871,3,2566492449,11,3,1,4280998695433,0,1,3,-2142244926288,15,4,1,4280143197950,0,2,11,3421989932,7,-2856326568384,21,3,1,4277487414,0,1,5,2566492449,23,4,1,3565206058371,0,2,21,-14243714283828,7,3421989932,31,5,1,4279287700467,0,2]) ++ ([23,-3570408210480,15,4277487415,47,5,1,4279287700467,0,1,15,4277487415,63,6,1,4278432202984,0,2,47,5132984898,31,5132984898,127,7,1,686207702802,0,1,63,25145571501274,139,4,1,3594790992631,0,1,11,2744830811208,143,5,1,3593935495148,0,2,139,4277487415,15,3431038514010] ++ [159,6,1,3593079997665,0,2,143,5132984898,31,4117246216812,175,6,1,3593079997665,0,2,143,5132984898,47,4117246216812,191,7,1,3592224500182,0,3,175,5988482381,159,5988482381,63,4803453919614,255,8,1,0,0,2,191,28737796001456,127,5489661622416]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191,255],20,255,-28105485529329,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4453909478513,0,17278442097828,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191,255]⟩] [⟨1,5988482380,0,12830521101695,[(0, 4447920996133)],[1,3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,8014838049470,0,35971788372755,[(0, -3560928570957)],[2,3,7,11,15,23,31,47,63,127,139,143,159,175,191,255]⟩] [⟨3,3566917053337,0,27075946380489,[(2, 8895841992266),(1, -7121857141914)],[3,7,11,15,23,31,47,63,127,139,143,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5132984897,0,12828810106729,[(1, 1710994966)],[5,7,15,21,23,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3566061555854,0,27073379888040,[(5, -10682785712871),(3, 2566492449)],[7,15,23,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4280998695433,0,30648065585935,[(3, -2142244926288)],[11,15,31,47,63,127,139,143,159,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4280143197950,0,30644643596003,[(11, 3421989932),(7, -2856326568384)],[15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4277487414,0,12826243614280,[(5, 2566492449)],[21,23,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3565206058371,0,27069957898108,[(21, -14243714283828),(7, 3421989932)],[23,31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4279287700467,0,30640366108588,[(23, -3570408210480),(15, 4277487415)],[31,63,127,159,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4279287700467,0,30640366108588,[(15, 4277487415)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4278432202984,0,30635233123690,[(47, 5132984898),(31, 5132984898)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,686207702802,0,5489661622416,[(63, 25145571501274)],[127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨14,3594790992631,0,28753194956150,[(11, 2744830811208)],[139,143,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3593935495148,0,28748917468735,[(139, 4277487415),(15, 3431038514010)],[143,159,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,3593079997665,0,28743784483837,[(143, 5132984898),(31, 4117246216812)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3593079997665,0,28743784483837,[(143, 5132984898),(47, 4117246216812)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,3592224500182,0,28737796001456,[(175, 5988482381),(159, 5988482381),(63, 4803453919614)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 28737796001456),(127, 5489661622416)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191]⟩
def initial : Sparse.Cells := [(19, 56, 36523376224976),(18, 42, -1150859849158838),(17, 12, -323097763873643),(16, 16, -446680647257461),(15, 7, -189461193878737),(14, 2, -52344822013290),(13, 14, -96459469391162),(12, 14, -448497470408998),(11, 5, -154258731973252),(10, 9, -294310600224318),(9, 4, -125770235409146),(8, 1, -23653287045781),(7, 5, -154280119410327),(6, 2, -57834483635706),(5, 3, -87883500049333),(4, 1, -23655853538230),(3, 2, -53549993783130),(2, 1, -31666414100286),(1, 1, -23657564533196),(0, 1, -28105485529329)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07301

namespace NOTTKernel.R07301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07301

namespace NOTTKernel.R07301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07301

namespace NOTTKernel.R07301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07301

namespace NOTTKernel.R07301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07301

namespace NOTTKernel.R07301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07301

namespace NOTTKernel.R07301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07301
