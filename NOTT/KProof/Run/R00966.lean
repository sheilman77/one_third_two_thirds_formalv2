import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048200651496,[],[[50000000000000000,7,4,5],[2025439590863000000000,5,5,7],[148728020456850000000,25,7,20,173],[60250814370000000,1,0],[60250814370000000,1,1],[60250814370000000,1,2],[60250814370000000,1,3],[60250814370000000,1,4],[60250814370000000,1,5],[60250814370000000,1,6],[60250814370000000,1,7]]⟩
def wire : List Int := (([8,4,-24346653366850,23,0,0,0,3022761060633,0,0,1,1,1,3016735979196,0,1,0,6025081437,2,1,1,3016735979196,0,1,0,6025081437,3,2,1,6278900488622,0,2,2,-6524329018852,1,-6524329018852,5,2,1,3010710897759,0,1,1,12050162874,7,3,1,6272875407185] ++ [0,2,5,-9786493528278,3,18075244311,9,2,1,3010710897759,0,1,1,12050162874,11,3,1,6272875407185,0,2,9,-9786493528278,3,18075244311,13,3,1,3004685816322,0,2,9,18075244311,5,18075244311,15,4,1,6266850325748,0,3,13,-13048658037704,11,24100325748,7,24100325748,23,4]) ++ ([1,24100325748,0,1,7,24995100325748,31,5,1,18075244311,0,2,23,30125407185,15,31243875407185,35,3,1,7221996225459,0,1,3,-2829287210511,39,4,1,7215971144022,0,2,35,24100325748,7,-3772382947348,43,4,1,7215971144022,0,2,35,24100325748,11,-3772382947348,47,5,1,7209946062585] ++ ([0,3,43,30125407185,39,30125407185,15,-4715478684185,55,5,1,967196062585,0,2,39,31243875407185,23,-4715478684185,63,6,1,961170981148,0,3,55,36150488622,47,37492650488622,31,-5658574421022,95,6,1,12050162874,0,1,31,36150488622,127,7,1,955145899711,0,2,95,-6601670157859,63,42175570059] ++ [175,6,1,6254800162874,0,1,47,5730875398266,191,7,1,6025081437,0,2,175,43741425570059,63,6686021297977,255,8,1,0,0,2,191,48200651496,127,7641167197688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255],23,255,-24346653366850,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3022761060633,0,16332454977417,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] [⟨1,3016735979196,0,16326429895980,[(0, 6025081437)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,3016735979196,0,19594619486843,[(0, 6025081437)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,6278900488622,0,26118948505695,[(2, -6524329018852),(1, -6524329018852)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3010710897759,0,16314379733106,[(1, 12050162874)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6272875407185,0,26100873261384,[(5, -9786493528278),(3, 18075244311)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3010710897759,0,19288940142243,[(1, 12050162874)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6272875407185,0,32343623261384,[(9, -9786493528278),(3, 18075244311)],[11,15,31,43,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3004685816322,0,19270864897932,[(9, 18075244311),(5, 18075244311)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6266850325748,0,32319522935636,[(13, -13048658037704),(11, 24100325748),(7, 24100325748)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,24100325748,0,1105772935636,[(7, 24995100325748)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,18075244311,0,1075647528451,[(23, 30125407185),(15, 31243875407185)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7221996225459,0,38038348171028,[(3, -2829287210511)],[35,39,43,47,55,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,7215971144022,0,38014247845280,[(35, 24100325748),(7, -3772382947348)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7215971144022,0,44256997845280,[(35, 24100325748),(11, -3772382947348)],[43,47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7209946062585,0,44226872438095,[(43, 30125407185),(39, 30125407185),(15, -4715478684185)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,967196062585,0,6770372438095,[(39, 31243875407185),(23, -4715478684185)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,961170981148,0,6734221949473,[(55, 36150488622),(47, 37492650488622),(31, -5658574421022)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,12050162874,0,1039497039829,[(31, 36150488622)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,955145899711,0,7641167197688,[(95, -6601670157859),(63, 42175570059)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,6254800162874,0,43789626221555,[(47, 5730875398266)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6025081437,0,48200651496,[(175, 43741425570059),(63, 6686021297977)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 48200651496),(127, 7641167197688)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(22, 103, 487482322444733),(21, 55, 355513360389509),(20, 18, -549390755633318),(19, 48, -237458099266080),(18, 11, -36575891358430),(17, 37, -129824332263384),(16, 8, -53216866800936),(15, 18, -652546512802106),(14, 5, -174466272990825),(13, 5, -174466272990825),(12, 2, -67388489029552),(11, 11, -36973546733272),(10, 3, -20823534793481),(9, 8, -266191391418826),(8, 2, -48621005756456),(7, 3, -95808835770725),(6, 1, -24328578122539),(5, 3, -95808835770725),(4, 1, -24328578122539),(3, 2, -61729914608530),(2, 1, -24340628285413),(1, 1, -24340628285413),(0, 1, -24346653366850)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,15,[]⟩,⟨7,12,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩]
def batchB009 : List Choice := [⟨23,16,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R00966

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00966

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00966

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00966

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00966

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00966

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R00966

namespace NOTTKernel.R00966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00966
