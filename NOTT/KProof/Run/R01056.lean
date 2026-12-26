import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021220417592,[],[[77710985142800000,4,5,6],[826685258979000000000,5,3,6],[1596252943878000000000,5,6,7],[3424763676633000,12,4,6],[168759413454100000000,25,7,20,173],[26525521990000000,1,0],[26525521990000000,1,1],[26525521990000000,1,2],[26525521990000000,1,3],[26525521990000000,1,4],[26525521990000000,1,5],[26525521990000000,1,6],[26525521990000000,1,7]]⟩
def wire : List Int := (([8,4,-24344079650316,23,0,0,0,3396408686672,0,0,1,1,1,4220441393452,0,1,0,-824032706780,2,1,1,3393756134473,0,1,0,2652552199,3,2,1,4217788841253,0,2,2,-1648065413560,1,5305104398,5,2,1,4217788841253,0,1,1,5305104398,7,3,1,4271709886238] ++ [0,2,5,-161763134955,3,-161763134955,9,2,1,2564418323295,0,1,1,3312046140314,11,3,1,4214592312158,0,2,9,-4950521966589,3,9589587285,13,3,1,2561765771096,0,2,9,7957656597,5,4968069210471,15,4,1,4268513357143,0,3,13,-6826990344188,11,-215684179940,7,12786116380,23,4]) ++ ([1,844293657406,0,1,7,13709664915328,31,5,1,841097128311,0,2,23,15982645475,15,17137081144160,39,4,1,3435373885428,0,1,7,3345344003240,47,5,1,3432177356333,0,2,39,15982645475,15,4181680004050,55,5,1,7957656596,0,2,39,17137081144160,23,4181680004050,63,6,1,4761127501] ++ ([0,3,55,19179174570,47,20564497372992,31,5018016004860,75,4,1,5991419062060,0,1,11,-7107306999608,79,5,1,6045340107045,0,2,75,-269605224925,15,-8884133749510,95,6,1,2617923878213,0,2,79,20564497372992,31,-10660960499412,111,6,1,5209004106235,0,2,79,5018016004860,47,-10660960499412,127,7] ++ [1,1781587877403,0,3,111,23991913601824,95,5854352005670,63,-12437787249314,223,7,1,836336000810,0,1,95,12471115141821,255,8,1,0,0,2,223,6690688006480,127,14252703019224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223,255],23,255,-24344079650316,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3396408686672,0,17918263867542,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] [⟨1,4220441393452,0,19568981833301,[(0, -824032706780)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,3393756134473,0,17915611315343,[(0, 2652552199)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,4217788841253,0,19563676728903,[(2, -1648065413560),(1, 5305104398)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4217788841253,0,19563676728903,[(1, 5305104398)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4271709886238,0,19725439863858,[(5, -161763134955),(3, -161763134955)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2564418323295,0,17150980231339,[(1, 3312046140314)],[9,11,13,15,31,47,63,75,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4214592312158,0,23754328738990,[(9, -4950521966589),(3, 9589587285)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2561765771096,0,17143022574742,[(9, 7957656597),(5, 4968069210471)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4268513357143,0,23970012918930,[(13, -6826990344188),(11, -215684179940),(7, 12786116380)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,844293657406,0,6015774948530,[(7, 13709664915328)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,841097128311,0,6832931774770,[(23, 15982645475),(15, 17137081144160)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3435373885428,0,18971176088640,[(7, 3345344003240)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3432177356333,0,22379413142902,[(39, 15982645475),(15, 4181680004050)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,7957656596,0,1834094944480,[(39, 17137081144160),(23, 4181680004050)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4761127501,0,1814915769910,[(55, 19179174570),(47, 20564497372992),(31, 5018016004860)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,5991419062060,0,39456695296368,[(11, -7107306999608)],[75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6045340107045,0,39726300521293,[(75, -269605224925),(15, -8884133749510)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2617923878213,0,19161803148301,[(79, 20564497372992),(31, -10660960499412)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5209004106235,0,38244616621048,[(79, 5018016004860),(47, -10660960499412)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1781587877403,0,14252703019224,[(111, 23991913601824),(95, 5854352005670),(63, -12437787249314)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,836336000810,0,6690688006480,[(95, 12471115141821)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 6690688006480),(127, 14252703019224)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(22, 94, 191060821983010),(21, 22, -108458134652826),(20, 72, -873870796890852),(19, 22, -688570134679484),(18, 22, -382822667772888),(17, 11, -382189142119437),(16, 3, -99261629772000),(15, 28, -110837794822556),(14, 6, -38479482643542),(13, 11, -244308603119975),(12, 3, -66764364412218),(11, 11, -109572431262831),(10, 3, -35671401675954),(9, 8, -211045626676582),(8, 2, -42042846602412),(7, 3, -77939708773176),(6, 1, -21856066216782),(5, 3, -76800396421938),(4, 1, -25162807252698),(3, 2, -51152299764375),(2, 1, -24341427098117),(1, 1, -25168112357096),(0, 1, -24344079650316)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,17,[]⟩,⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,16,[]⟩,⟨9,5,[]⟩]
def batchB006 : List Choice := [⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,18,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R01056

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01056

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01056

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01056

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01056

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01056

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R01056

namespace NOTTKernel.R01056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01056
