import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003161494743,[],[[374125983416900000,0,2,3],[505045321458500000,0,3,4],[68425979854900000,0,5,6],[178579866500000,4,3,4],[5226929961390000000,1,6],[4516421060000000,1,0],[4516421060000000,1,1],[4516421060000000,1,2],[4516421060000000,1,3],[4516421060000000,1,4],[4516421060000000,1,5]]⟩
def wire : List Int := (([7,2,-7544320983581,31,0,0,0,525402848773,0,0,1,1,0,525081212810,0,1,0,321635963,2,1,1,524951206667,0,1,0,451642106,3,2,1,524759576847,0,2,2,383259640,1,643271926,5,2,1,524629570704,0,1,1,903284212,7,3,1,524307934741] ++ ([0,2,5,964907889,3,1354926318,9,2,1,522713765897,0,1,1,3745994727995,11,3,1,522392129934,0,2,9,964907889,3,3748362174908,13,3,1,522262123791,0,2,9,1354926318,5,7102340739,15,4,1,521940487828,0,3,13,1286543852,11,1806568424,7,9469787652,19,3] ++ [1,525963727264,0,1,3,5046840763334,23,4,1,525512085158,0,2,19,1806568424,7,5045636612917,27,4,1,523596280351,0,2,19,3750729621821,11,-4816601668,31,5,1,523144638245,0,3,27,2258210530,23,11837234565,15,-6020752085,34,2,1,524499564561,0,1,2,903284212,35,3])) ++ (([1,524307934741,0,2,34,574889460,3,1354926318,39,4,1,523856292635,0,2,35,1806568424,7,1806568424,43,4,1,521940487828,0,2,35,3750729621821,11,1806568424,47,5,1,521488845722,0,3,43,2258210530,39,11837234565,15,2258210530,51,4,1,525512085158,0,2,35,5045636612917] ++ [19,1806568424,55,5,1,525060443052,0,3,51,2258210530,39,5044432462500,23,2258210530,59,5,1,523144638245,0,3,51,3753097068734,43,-6020752085,27,2258210530,63,6,1,522692996139,0,4,59,2709852636,55,14204681478,47,-7224902502,31,2709852636,83,4,1,3270731125,0,1,19,2775031783105]) ++ ([87,5,1,2819089019,0,2,83,2258210530,23,3297724779244,91,5,1,903284212,0,2,83,3753097068734,27,3297724779244,95,6,1,451642106,0,3,91,2709852636,87,14204681478,31,3820417775383,115,5,1,2819089019,0,2,83,2258210530,51,2613464980695,119,6,1,2367446913,0,3] ++ [115,2709852636,87,2709852636,55,3136157976834,123,6,1,451642106,0,3,115,3755464515647,91,2709852636,59,3136157976834,127,7,1,0,0,4,123,3161494742,119,16572128391,95,3161494742,63,3658850972973])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127],31,127,-7544320983581,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,525402848773,0,3663498085767,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend [⟨1,525081212810,0,3663176449804,[(0, 321635963)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,524951206667,0,3665092254611,[(0, 451642106)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,524759576847,0,3664708994971,[(2, 383259640),(1, 643271926)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,524629570704,0,3662273165592,[(1, 903284212)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,524307934741,0,3663354068653,[(5, 964907889),(3, 1354926318)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,522713765897,0,3136070195804,[(1, 3745994727995)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,522392129934,0,3135105287915,[(9, 964907889),(3, 3748362174908)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,522262123791,0,3655170824853,[(9, 1354926318),(5, 7102340739)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,521940487828,0,3653884281001,[(13, 1286543852),(11, 1806568424),(7, 9469787652)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,525963727264,0,2634553530146,[(3, 5046840763334)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,525512085158,0,3154988315755,[(19, 1806568424),(7, 5045636612917)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,523596280351,0,3141577682106,[(19, 3750729621821),(11, -4816601668)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,523144638245,0,3661560825609,[(27, 2258210530),(23, 11837234565),(15, -6020752085)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨14,524499564561,0,3665844762920,[(2, 903284212)],[34,35,39,43,47,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend [⟨15,524307934741,0,3665269873460,[(34, 574889460),(3, 1354926318)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,523856292635,0,3663463305036,[(35, 1806568424),(7, 1806568424)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,521940487828,0,3133298719491,[(35, 3750729621821),(11, 1806568424)],[43,47,59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,521488845722,0,3651626070471,[(43, 2258210530),(39, 11837234565),(15, 2258210530)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,525512085158,0,2632746961722,[(35, 5045636612917),(19, 1806568424)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,525060443052,0,3152730105225,[(51, 2258210530),(39, 5044432462500),(23, 2258210530)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,523144638245,0,3139319471576,[(51, 3753097068734),(43, -6020752085),(27, 2258210530)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,522692996139,0,3658850972973,[(59, 2709852636),(55, 14204681478),(47, -7224902502),(31, 2709852636)],[63,127]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3270731125,0,19624386750,[(19, 2775031783105)],[83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,2819089019,0,17366176220,[(83, 2258210530),(23, 3297724779244)],[87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,903284212,0,5871347378,[(83, 3753097068734),(27, 3297724779244)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,451642106,0,3161494742,[(91, 2709852636),(87, 14204681478),(31, 3820417775383)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨27,2819089019,0,19281981027,[(83, 2258210530),(51, 2613464980695)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2367446913,0,16572128391,[(115, 2709852636),(87, 2709852636),(55, 3136157976834)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,451642106,0,3161494742,[(115, 3755464515647),(91, 2709852636),(59, 3136157976834)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,0,0,0,[(123, 3161494742),(119, 16572128391),(95, 3161494742),(63, 3658850972973)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123]⟩
def initial : Sparse.Cells := [(30, 162, 118212454926780),(29, 30, 67905853219416),(28, 30, 16026357949263),(27, 7, 1149583131932),(26, 32, 22455915231596),(25, 7, 15658412257373),(24, 7, 4571142136963),(23, 2, 556902935351),(22, 70, -244988416107339),(21, 16, -25387890377214),(20, 16, -39910832885880),(19, 5, -12479161127954),(18, 20, -113205043829045),(17, 6, -22756072421404),(16, 6, -45241947522558),(15, 3, -22626523472694),(14, 1, -7542966057263),(13, 18, -66659560858432),(12, 5, -8893308711666),(11, 5, -12478901115668),(10, 2, -4993160630859),(9, 8, -45309662239893),(8, 2, -11332643415972),(7, 3, -11387157519445),(6, 1, -3798004619623),(5, 3, -22626263460408),(4, 1, -7543096063406),(3, 2, -15086842157527),(2, 1, -7543869341475),(1, 1, -7543999347618),(0, 1, -7544320983581)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,56,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,28,[13,19]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,5,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,16,[]⟩,⟨35,10,[]⟩]
def batchB014 : List Choice := [⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB014))⟩
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB014))
end NOTTKernel.R02195

namespace NOTTKernel.R02195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02195
