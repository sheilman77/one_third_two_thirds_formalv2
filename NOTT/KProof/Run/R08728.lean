import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,43,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019283907573,[],[[469425135755700000,4,4,5],[53057486424430000000,32,8,100,997,9970,5],[21426563970000000,1,0],[21426563970000000,1,1],[21426563970000000,1,2],[21426563970000000,1,3],[21426563970000000,1,4],[21426563970000000,1,5],[21426563970000000,1,6],[21426563970000000,1,7],[21426563970000000,1,8]]⟩
def wire : List Int := (([9,7,-51195365274387,25,0,0,0,5325032550014,0,0,1,1,0,5322889893617,0,1,0,2142656397,2,1,0,5322889893617,0,1,0,2142656397,3,2,1,5320747237220,0,2,2,4285312794,1,4285312794,5,2,1,5662488736051,0,1,1,-679197684868,7,3,1,5660346079654] ++ [0,2,5,6427969191,3,-1018796527302,11,3,1,5660346079654,0,1,3,-1018796527302,15,4,1,5999944922088,0,2,11,-1358395369736,7,-1358395369736,21,3,1,624353223267,0,1,5,15114406538352,23,4,1,622210566870,0,2,21,8570625588,7,20152542051136,31,5,1,961809409304,0,2]) ++ ([23,-1697994212170,15,25190677563920,43,4,1,10010713281984,0,1,11,-17401468809320,47,5,1,10350312124418,0,2,43,-1697994212170,15,-21751836011650,63,6,1,5312176611634,0,2,47,30228813076704,31,-26102203213980,79,5,1,5997802265691,0,1,15,10713281985,95,6,1,959666752907,0,2,79,30228813076704] ++ ([31,12855938382,111,6,1,10348169468021,0,2,79,-26102203213980,47,12855938382,127,7,1,5310033955237,0,3,111,35266948589488,95,-30452570416310,63,14998594779,171,5,1,10008570625587,0,1,43,10713281985,175,6,1,10348169468021,0,2,171,-2037593054604,47,12855938382,191,7,1,5310033955237,0,2] ++ [175,35266948589488,63,14998594779,239,7,1,10346026811624,0,2,175,14998594779,111,14998594779,255,8,1,5307891298840,0,3,239,40305084102272,191,17141251176,127,17141251176,495,8,1,5038135512784,0,1,239,42463130390720,511,9,1,0,0,2,495,45343219615056,255,47771021689560])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,495,511],25,511,-51195365274387,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5325032550014,0,30096376386107,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,495,511]⟩] [⟨1,5322889893617,0,30094233729710,[(0, 2142656397)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,5322889893617,0,34788485087266,[(0, 2142656397)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,495,511]⟩] (HAppend.hAppend [⟨3,5320747237220,0,34784199774472,[(2, 4285312794),(1, 4285312794)],[3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5662488736051,0,30773431414578,[(1, -679197684868)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5660346079654,0,35802996301774,[(5, 6427969191),(3, -1018796527302)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5660346079654,0,41180730656992,[(3, -1018796527302)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255,495,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5999944922088,0,42539126026728,[(11, -1358395369736),(7, -1358395369736)],[15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,624353223267,0,15659024876226,[(5, 15114406538352)],[21,23,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,622210566870,0,15650454250638,[(21, 8570625588),(7, 20152542051136)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,961809409304,0,17348448462808,[(23, -1697994212170),(15, 25190677563920)],[31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,10010713281984,0,76333980400049,[(11, -17401468809320)],[43,47,63,111,127,171,175,191,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,10350312124418,0,78031974612219,[(43, -1697994212170),(15, -21751836011650)],[47,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5312176611634,0,47803161535515,[(47, 30228813076704),(31, -26102203213980)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5997802265691,0,47564405601130,[(15, 10713281985)],[79,95,111,127,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,959666752907,0,17335592524426,[(79, 30228813076704),(31, 12855938382)],[95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,10348169468021,0,83055111530224,[(79, -26102203213980),(47, 12855938382)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,5310033955237,0,47788162940736,[(111, 35266948589488),(95, -30452570416310),(63, 14998594779)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨18,10008570625587,0,81017518475620,[(43, 10713281985)],[171,175,191,239,255,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,10348169468021,0,83055111530224,[(171, -2037593054604),(47, 12855938382)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5310033955237,0,47788162940736,[(175, 35266948589488),(63, 14998594779)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,10346026811624,0,87806350005776,[(175, 14998594779),(111, 14998594779)],[239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5307891298840,0,47771021689560,[(239, 40305084102272),(191, 17141251176),(127, 17141251176)],[255,511]⟩] (List.replicate 239 (default : Site)))) (HAppend.hAppend [⟨23,5038135512784,0,45343219615056,[(239, 42463130390720)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(495, 45343219615056),(255, 47771021689560)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,495]⟩
def initial : Sparse.Cells := [(24, 109, 431188729895578),(23, 21, -686722783725491),(22, 88, -4038146006976387),(21, 21, -1578448521930611),(20, 25, -1167483522909958),(19, 9, -662044651538765),(18, 2, -139196978719666),(17, 42, -2139769192112322),(16, 12, -916718840882205),(15, 14, -397076339799048),(14, 5, -267435338102414),(13, 16, -823081386193049),(12, 7, -518862478278565),(11, 2, -139218405283636),(10, 9, -280900770525592),(9, 4, -132573276984173),(8, 1, -36758013764506),(7, 5, -267488904512339),(6, 2, -104415467664996),(5, 3, -156281459998663),(4, 1, -51872420302858),(3, 2, -102377874610392),(2, 1, -51193222617990),(1, 1, -51193222617990),(0, 1, -51195365274387)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,36,[]⟩]
def batchB001 : List Choice := [⟨5,65,[]⟩,⟨7,29,[]⟩]
def batchB003 : List Choice := [⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,49,[]⟩,⟨23,19,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB011 : List Choice := [⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB011))
end NOTTKernel.R08728

namespace NOTTKernel.R08728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,43,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08728
