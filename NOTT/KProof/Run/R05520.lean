import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028422591503,[],[[283996922268700000,4,1,2],[27898478435640000,7,4,5],[79016754509200000,4,6,7],[740046165969000000000,5,5,7],[2839969222687000000,27,8688],[35528239380000000,1,0],[35528239380000000,1,1],[35528239380000000,1,2],[35528239380000000,1,3],[35528239380000000,1,4],[35528239380000000,1,5],[35528239380000000,1,6],[35528239380000000,1,7]]⟩
def wire : List Int := (([8,6,-22499011004874,27,0,0,0,3075141573598,-17039815336122,0,1,1,0,3278338509072,-17039815336122,1,0,-203196935474,2,1,1,24869767562,0,1,0,3050271806036,3,2,1,228066703036,0,2,2,-406393870948,1,6100543612072,5,2,1,7341467995897,-17039815336122,1,1,-8126258973650,7,3,1,4291196189861] ++ ([0,2,5,9150815418108,3,-12189388460475,9,2,1,3274785685134,-17039815336122,1,1,7105647876,11,3,1,224513879098,0,2,9,9150815418108,3,10658471814,13,3,1,7395439369242,-17039815336122,2,9,-12361961052324,5,-161914120035,15,4,1,4345167563206,0,3,13,12201087224144,11,-16482614736432,7,-215885493380,23,4] ++ [1,804378840842,0,1,7,13947269396076,31,5,1,858350214187,0,2,23,-269856866725,15,17434086745095,37,3,1,8647670683585,-17039815336122,1,5,-3918608063064,39,4,1,5597398877549,0,2,37,12201087224144,7,-5224810750752,45,4,1,8701642056930,-17039815336122,2,37,-215885493380,13,-5224810750752,47,5,1,5651370250894])) ++ ([0,3,45,15251359030180,39,-269856866725,15,-6531013438440,55,5,1,2168105725813,0,2,39,17146465758680,23,-6818634424855,63,6,1,2222077099158,0,3,55,-323828240070,47,20575758910416,31,-8182361309826,77,4,1,6544194802930,-17039815336122,1,13,3404978265248,79,5,1,3493922996894,0,2,77,15251359030180,15,4256222831560] ++ ([95,6,1,7105647875,0,2,79,20920904094114,31,5107467397872,109,5,1,7850397490618,-17039815336122,2,77,-6531013438440,45,4256222831560,111,6,1,4800125684582,0,3,109,18301630836216,79,-7837216126128,47,5107467397872,127,7,1,1370832532846,0,3,111,24005052062152,95,-9546088194797,63,5958711964184,183,6,1,797273192967] ++ [0,1,55,8224995197076,191,7,1,851244566312,0,2,183,-377799613415,63,9595827729922,255,8,1,0,0,2,191,6809956530496,127,10966660262768])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,183,191,255],27,255,-22499011004874,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3075141573598,-17039815336122,10134047881408,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,3278338509072,-17039815336122,13590713558392,[(0, -203196935474)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,183,191,255]⟩] [⟨2,24869767562,0,7083776075372,[(0, 3050271806036)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,228066703036,0,7490169946320,[(2, -406393870948),(1, 6100543612072)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7341467995897,-17039815336122,29356267413302,[(1, -8126258973650)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4291196189861,0,20205451995194,[(5, 9150815418108),(3, -12189388460475)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3274785685134,-17039815336122,16630326892614,[(1, 7105647876)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,224513879098,0,7479511474506,[(9, 9150815418108),(3, 10658471814)],[11,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7395439369242,-17039815336122,36163213435082,[(9, -12361961052324),(5, -161914120035)],[13,15,31,45,47,63,77,79,95,109,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4345167563206,0,23962126210938,[(13, 12201087224144),(11, -16482614736432),(7, -215885493380)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,804378840842,0,6258182599118,[(7, 13947269396076)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,858350214187,0,6528039465843,[(23, -269856866725),(15, 17434086745095)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,8647670683585,-17039815336122,44004705096981,[(5, -3918608063064)],[37,39,45,47,55,63,109,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,5597398877549,0,31803617872837,[(37, 12201087224144),(7, -5224810750752)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,8701642056930,-17039815336122,52232902201014,[(37, -215885493380),(13, -5224810750752)],[45,47,63,109,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5651370250894,0,36981543170834,[(45, 15251359030180),(39, -269856866725),(15, -6531013438440)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2168105725813,0,14657152114157,[(39, 17146465758680),(23, -6818634424855)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2222077099158,0,16405784260418,[(55, -323828240070),(47, 20575758910416),(31, -8182361309826)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,6544194802930,-17039815336122,37592835192265,[(13, 3404978265248)],[77,79,95,109,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,3493922996894,0,22341476162085,[(77, 15251359030180),(15, 4256222831560)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7105647875,0,1420572067971,[(79, 20920904094114),(31, 5107467397872)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨21,7850397490618,-17039815336122,53273343161136,[(77, -6531013438440),(45, 4256222831560)],[109,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,4800125684582,0,34971712324920,[(109, 18301630836216),(79, -7837216126128),(47, 5107467397872)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1370832532846,0,10966660262768,[(111, 24005052062152),(95, -9546088194797),(63, 5958711964184)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨24,797273192967,0,6432156917081,[(55, 8224995197076)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,851244566312,0,6809956530496,[(183, -377799613415),(63, 9595827729922)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 6809956530496),(127, 10966660262768)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,183,191]⟩
def initial : Sparse.Cells := [(26, 124, 349995480414285),(25, 40, -228836863480647),(24, 7, -55700137307063),(23, 84, -614765379397420),(22, 30, -764162513411006),(21, 5, -256189949261918),(20, 21, -79769626611204),(19, 10, -218918750899170),(18, 2, -93317118520577),(17, 33, -487154443967105),(16, 7, -113275103686595),(15, 15, -464000893818408),(14, 3, -162579472359141),(13, 4, -120733645820076),(12, 1, -51786890313184),(11, 11, -126242058029766),(10, 3, -40671417626674),(9, 8, -224233763763677),(8, 2, -100127075051073),(7, 3, -49979767328798),(6, 1, -39734917628594),(5, 3, -82513225814902),(4, 1, -47868282250120),(3, 2, -36456797398062),(2, 1, -19448739198838),(1, 1, -39742023276470),(0, 1, -39538826340996)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,71,[]⟩]
def batchB001 : List Choice := [⟨3,33,[]⟩,⟨5,17,[]⟩,⟨7,11,[]⟩,⟨9,27,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R05520

namespace NOTTKernel.R05520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05520
