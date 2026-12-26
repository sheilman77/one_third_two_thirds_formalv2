import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039480530057,[],[[37741109931740000,7,6,7],[31631096569150000,7,7,8],[306277934991000000,6,8],[43867255620000000,1,0],[43867255620000000,1,1],[43867255620000000,1,2],[43867255620000000,1,3],[43867255620000000,1,4],[43867255620000000,1,5],[43867255620000000,1,6],[43867255620000000,1,7],[43867255620000000,1,8]]⟩
def wire : List Int := (([9,7,-30062859692618,26,0,0,0,3102259879966,0,0,1,1,0,3097873154404,0,1,0,4386725562,2,1,0,3097873154404,0,1,0,4386725562,3,2,1,3093486428842,0,2,2,8773451124,1,8773451124,5,2,1,4164515813610,0,1,1,-2133285318412,7,3,1,4160129088048] ++ ([0,2,5,13160176686,3,-3199927977618,15,4,1,4155742362486,0,1,7,17546902248,23,4,1,4155742362486,0,1,7,17546902248,31,5,1,5089410924278,0,2,23,-4668342808960,15,-4668342808960,47,5,1,4151355636924,0,1,15,21933627810,63,6,1,5085024198716,0,2,47,-5602011370752] ++ [31,26320353372,127,7,1,368471192627,0,1,63,33015871042623,159,6,1,4909834629749,0,1,31,1077457767174,191,7,1,4905447904187,0,2,159,30707078934,63,1257034061703,255,8,1,188894898098,0,2,191,37732424048712,127,1436610356232,261,3,1,3975620915512,0,1,5,566684694294,263,4])) ++ ([1,3971234189950,0,2,261,17546902248,7,755579592392,271,5,1,3966847464388,0,2,263,21933627810,15,944474490490,279,5,1,3966847464388,0,2,263,21933627810,23,944474490490,287,6,1,4900516026180,0,3,279,-5602011370752,271,-5602011370752,31,1133369388588,303,6,1,3962460738826,0,2,271,26320353372] ++ ([47,1133369388588,319,7,1,4896129300618,0,3,303,-6535679932544,287,30707078934,63,1322264286686,383,8,1,179576294529,0,2,319,37732424048712,127,1511159184784,415,7,1,4720939731651,0,2,287,1257034061703,159,1322264286686,447,8,1,4716553006089,0,3,415,35093804496,319,1436610356232,191,1511159184784,511,9] ++ [1,0,0,3,447,42448977054801,383,1616186650761,255,1700054082882])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,261,263,271,279,287,303,319,383,415,447,511],26,511,-30062859692618,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3102259879966,0,27393918236542,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,261,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend [⟨1,3097873154404,0,27389531510980,[(0, 4386725562)],[1,3,5,7,15,23,31,47,63,127,159,191,255,261,263,271,279,287,303,319,383,415,447,511]⟩] [⟨2,3097873154404,0,27389531510980,[(0, 4386725562)],[2,3,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,3093486428842,0,27380758059856,[(2, 8773451124),(1, 8773451124)],[3,7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4164515813610,0,30593846214160,[(1, -2133285318412)],[5,7,15,23,31,47,63,127,159,191,255,261,263,271,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4160129088048,0,30580686037474,[(5, 13160176686),(3, -3199927977618)],[7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4155742362486,0,30563139135226,[(7, 17546902248)],[15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4155742362486,0,31501194422580,[(7, 17546902248)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5089410924278,0,36169537231540,[(23, -4668342808960),(15, -4668342808960)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4151355636924,0,30541205507416,[(15, 21933627810)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5085024198716,0,36143216878168,[(47, -5602011370752),(31, 26320353372)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,368471192627,0,3127345835545,[(63, 33015871042623)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,4909834629749,0,39463185210528,[(31, 1077457767174)],[159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,4905447904187,0,39432478131594,[(159, 30707078934),(63, 1257034061703)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,188894898098,0,1700054082882,[(191, 37732424048712),(127, 1436610356232)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,3975620915512,0,32878731650359,[(5, 566684694294)],[261,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3971234189950,0,32861184748111,[(261, 17546902248),(7, 755579592392)],[263,271,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3966847464388,0,32839251120301,[(263, 21933627810),(15, 944474490490)],[271,287,303,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3966847464388,0,33777306407655,[(263, 21933627810),(23, 944474490490)],[279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4900516026180,0,39379317778407,[(279, -5602011370752),(271, -5602011370752),(31, 1133369388588)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3962460738826,0,32812930766929,[(271, 26320353372),(47, 1133369388588)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4896129300618,0,39348610699473,[(303, -6535679932544),(287, 30707078934),(63, 1322264286686)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,179576294529,0,1616186650761,[(319, 37732424048712),(127, 1511159184784)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4720939731651,0,42484070859297,[(287, 1257034061703),(159, 1322264286686)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,4716553006089,0,42448977054801,[(415, 35093804496),(319, 1436610356232),(191, 1511159184784)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 42448977054801),(383, 1616186650761),(255, 1700054082882)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,261,263,271,279,287,303,319,383,415,447]⟩
def initial : Sparse.Cells := [(25, 152, 633063167753300),(24, 80, -2854555699838007),(23, 26, -930055283393972),(22, 48, -14502051079247),(21, 39, -1456341855895910),(20, 10, -318697756280400),(19, 20, -744333815319156),(18, 7, -223722695414060),(17, 7, -223722695414060),(16, 4, -128018641007632),(15, 1, -31625073591174),(14, 24, -12175502939222),(13, 15, -547766191129829),(12, 6, -218795735028992),(11, 9, -43325165746161),(10, 9, -340468005129768),(9, 3, -98559411505708),(8, 6, -225260481632036),(7, 3, -98625212389138),(6, 3, -98625212389138),(5, 3, -98677853095882),(4, 1, -32191758285468),(3, 2, -60099399031864),(2, 1, -30058472967056),(1, 1, -30058472967056),(0, 1, -30062859692618)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10458

namespace NOTTKernel.R10458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10458

namespace NOTTKernel.R10458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10458

namespace NOTTKernel.R10458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10458

namespace NOTTKernel.R10458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10458

namespace NOTTKernel.R10458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10458

namespace NOTTKernel.R10458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10458
