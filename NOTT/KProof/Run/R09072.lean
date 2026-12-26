import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,69],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051005613736,[],[[52964727819100000,4,4,5],[47202456490980000,7,5,6],[355287140290000000,1,7],[24506887272430000000,1,8],[2275224212270000000000,5,6,8],[56672904150000000,1,0],[56672904150000000,1,1],[56672904150000000,1,2],[56672904150000000,1,3],[56672904150000000,1,4],[56672904150000000,1,5],[56672904150000000,1,6]]⟩
def wire : List Int := ((([9,7,-24155791059486,35,0,0,0,2525888474174,0,0,1,1,0,2520221183759,0,1,0,5667290415,2,1,0,2520221183759,0,1,0,5667290415,3,2,1,2514553893344,0,2,2,11334580830,1,11334580830,5,2,1,6001553483551,0,1,1,-6962664599584,7,3,1,5995886193136] ++ [0,2,5,17001871245,3,-10443996899376,11,3,1,2508886602929,0,1,3,17001871245,15,4,1,6028777224574,0,2,11,-14079562486580,7,-131564125752,21,3,1,5427680593093,0,1,5,1721618671374,23,4,1,5422013302678,0,2,21,22669161660,7,2295491561832,31,5,1,5454904334116,0,2]) ++ ([23,-164455157190,15,2869364452290,47,5,1,620736185317,0,1,15,27040205196285,63,6,1,46863294859,0,2,47,3443237342748,31,32448246235542,69,3,1,6165683417694,0,1,5,-492389802429,71,4,1,6160016127279,0,2,69,22669161660,7,-656519736572,79,5,1,6192907158717,0,2,71,-164455157190] ++ [15,-820649670715,85,4,1,5591810527236,0,2,69,2295491561832,21,-656519736572,87,5,1,5586143236821,0,3,85,28336452075,71,2869364452290,23,-820649670715,95,6,1,5619034268259,0,3,87,-197346188628,79,3443237342748,31,-984779604858,111,6,1,784866119460,0,2,79,32448246235542,47,-984779604858,127,7])) ++ (([1,210993229002,0,3,111,4017110233206,95,37856287274799,63,-1148909539001,175,6,1,585207471288,0,1,47,213172284174,191,7,1,11334580830,0,2,175,4017110233206,63,248700998203,239,7,1,749337405431,0,2,175,-1148909539001,111,248700998203,255,8,1,175464514973,0,3,239,4590983123664,191,-1313039473144] ++ [127,284229712232,325,4,1,5990218902721,0,1,69,701858059892,327,5,1,5984551612306,0,2,325,28336452075,71,877322574865,335,6,1,6017442643744,0,2,327,-197346188628,79,1052787089838,341,5,1,5416346012263,0,2,325,2869364452290,85,877322574865,343,6,1,5410678721848,0,3,341,34003742490]) ++ ([327,3443237342748,87,1052787089838,351,7,1,5443569753286,0,3,343,-230237220066,335,4017110233206,95,1228251604811,367,7,1,609401604487,0,2,335,37856287274799,111,1228251604811,383,8,1,35528714029,0,3,367,4590983123664,351,43264328314056,127,1403716119784,495,8,1,573872890458,0,2,367,284229712232,239,1403716119784] ++ [511,9,1,0,0,3,495,5164856014122,383,319758426261,255,1579180634757])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,325,327,335,341,343,351,367,383,495,511],35,511,-24155791059486,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2525888474174,0,16952725954759,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,325,327,335,341,343,351,367,383,495,511]⟩] [⟨1,2520221183759,0,16947058664344,[(0, 5667290415)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,325,327,335,341,343,351,367,383,495,511]⟩]) (HAppend.hAppend [⟨2,2520221183759,0,16947058664344,[(0, 5667290415)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩] [⟨3,2514553893344,0,16935724083514,[(2, 11334580830),(1, 11334580830)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6001553483551,0,30883722444342,[(1, -6962664599584)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,325,327,335,341,343,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5995886193136,0,30866720573097,[(5, 17001871245),(3, -10443996899376)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,327,335,343,351,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2508886602929,0,16918722212269,[(3, 17001871245)],[11,15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6028777224574,0,30998284698849,[(11, -14079562486580),(7, -131564125752)],[15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5427680593093,0,32821302399828,[(5, 1721618671374)],[21,23,31,63,85,87,95,127,191,255,341,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5422013302678,0,32798633238168,[(21, 22669161660),(7, 2295491561832)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5454904334116,0,32963088395358,[(23, -164455157190),(15, 2869364452290)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,620736185317,0,3958079502564,[(15, 27040205196285)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,46863294859,0,514842159816,[(47, 3443237342748),(31, 32448246235542)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,6165683417694,0,38047045019263,[(5, -492389802429)],[69,71,79,85,87,95,111,127,239,255,325,327,335,341,343,351,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6160016127279,0,38024375857603,[(69, 22669161660),(7, -656519736572)],[71,79,87,95,111,127,239,255,327,335,343,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6192907158717,0,38188831014793,[(71, -164455157190),(15, -820649670715)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5591810527236,0,39410752084291,[(69, 2295491561832),(21, -656519736572)],[85,87,95,127,255,341,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,5586143236821,0,39382415632216,[(85, 28336452075),(71, 2869364452290),(23, -820649670715)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5619034268259,0,39579761820844,[(87, -197346188628),(79, 3443237342748),(31, -984779604858)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,784866119460,0,5740584779251,[(79, 32448246235542),(47, -984779604858)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,210993229002,0,1723474546045,[(111, 4017110233206),(95, 37856287274799),(63, -1148909539001)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨21,585207471288,0,4283251394819,[(47, 213172284174)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,11334580830,0,266141161613,[(175, 4017110233206),(63, 248700998203)],[191,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨23,749337405431,0,6170163758421,[(175, -1148909539001),(111, 248700998203)],[239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,175464514973,0,1579180634757,[(239, 4590983123664),(191, -1313039473144),(127, 284229712232)],[255,511]⟩] (List.replicate 69 (default : Site))) (HAppend.hAppend [⟨25,5990218902721,0,42598019088171,[(69, 701858059892)],[325,327,335,341,343,351,367,383,495,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,5984551612306,0,42569682636096,[(325, 28336452075),(71, 877322574865)],[327,335,343,351,367,383,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,6017442643744,0,42767028824724,[(327, -197346188628),(79, 1052787089838)],[335,351,367,383,495,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,5416346012263,0,43387853262741,[(325, 2869364452290),(85, 877322574865)],[341,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨29,5410678721848,0,43353849520251,[(341, 34003742490),(327, 3443237342748),(87, 1052787089838)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,5443569753286,0,43584086740317,[(343, -230237220066),(335, 4017110233206),(95, 1228251604811)],[351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,609401604487,0,4910741549925,[(335, 37856287274799),(111, 1228251604811)],[367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,35528714029,0,319758426261,[(367, 4590983123664),(351, 43264328314056),(127, 1403716119784)],[383,511]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨33,573872890458,0,5164856014122,[(367, 284229712232),(239, 1403716119784)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,0,0,0,[(495, 5164856014122),(383, 319758426261),(255, 1579180634757)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,325,327,335,341,343,351,367,383,495]⟩
def initial : Sparse.Cells := [(34, 285, 1553041154589853),(33, 47, -70327334581618),(32, 144, 1135541106641166),(31, 28, 8478877286120),(30, 60, -1797726466820922),(29, 18, -526632393391336),(28, 3, -85636686552277),(27, 14, -468324013917210),(26, 5, -161179120251441),(25, 1, -30903320111192),(24, 94, 50590956817829),(23, 19, -113435250086130),(22, 19, -35944953503025),(21, 5, -40791863254757),(20, 56, 121773367162112),(19, 14, -70380653111210),(18, 28, -889256377750780),(17, 10, -307662655427208),(16, 2, -59357376043105),(15, 9, -315633246531171),(14, 4, -133813426891784),(13, 1, -31605178171084),(12, 14, -18720455389140),(11, 5, -41857724675627),(10, 9, -286113133547131),(9, 4, -122743384522769),(8, 1, -29391169697281),(7, 5, -177058750657052),(6, 2, -48243574633992),(5, 3, -100261358672644),(4, 1, -31112788368655),(3, 2, -48277578376482),(2, 1, -24150123769071),(1, 1, -24150123769071),(0, 1, -24155791059486)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨11,10,[]⟩,⟨15,9,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨47,79,[1,2,17,18,19,23,28,29,30,34,38,39,40,44,45,46,47,55,56,60,61,62,66,67,68,69,73,74,75,76]⟩,⟨63,7,[4]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB018 : List Choice := [⟨175,25,[1,2,6,7,8,12,13,14,15,19,20,21,22]⟩,⟨191,4,[1,2,3]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨325,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB008 batchB018))⟩
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB008 passB018))
end NOTTKernel.R09072

namespace NOTTKernel.R09072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,69],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09072
