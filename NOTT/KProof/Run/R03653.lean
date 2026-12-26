import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10089614073072,[],[[49086115106730000,7,4,5],[1939787377880000000,1,6],[28327804746170000000,1,7],[2087032795190000000000,5,5,7],[112017591340000000,1,0],[112017591340000000,1,1],[112017591340000000,1,2],[112017591340000000,1,3],[112017591340000000,1,4],[112017591340000000,1,5]]⟩
def wire : List Int := (([8,2,-26827826871980,31,0,0,0,3093969767208,0,0,1,1,0,3082768008074,0,1,0,11201759134,2,1,1,6389836194242,0,1,0,-3295866427034,3,2,1,6378634435108,0,2,2,22403518268,1,-6591732854068,5,2,1,3071566248940,0,1,1,22403518268,7,3,1,6367432675974] ++ ([0,2,5,-9887599281102,3,33605277402,9,2,1,3071566248940,0,1,1,22403518268,11,3,1,6367432675974,0,2,9,-9887599281102,3,33605277402,13,3,1,3060364489806,0,2,9,33605277402,5,33605277402,15,4,1,6356230916840,0,3,13,-13183465708136,11,44807036536,7,44807036536,23,4] ++ [1,227584015190,0,1,7,24559394643136,31,5,1,216382256056,0,2,23,56008795670,15,30699243303920,34,2,1,7113180355401,0,1,2,-1446688322318,35,3,1,7101978596267,0,2,34,33605277402,3,-2170032483477,39,4,1,7090776837133,0,2,35,44807036536,7,-2893376644636,43,4,1,7090776837133])) ++ (([0,2,35,44807036536,11,-2893376644636,47,5,1,7079575077999,0,3,43,56008795670,39,56008795670,15,-3616720805795,55,5,1,950928176349,0,2,39,30699243303920,23,-3616720805795,63,6,1,939726417215,0,3,55,67210554804,47,36839091964704,31,-4340064966954,71,4,1,6173453938186,0,1,7,775914951152] ++ [79,5,1,6162252179052,0,2,71,56008795670,15,969893688940,87,5,1,33605277402,0,2,71,30699243303920,23,969893688940,95,6,1,22403518268,0,3,87,67210554804,79,36839091964704,31,1163872426728,103,5,1,6896798099345,0,2,71,-3616720805795,39,969893688940,111,6,1,6885596340211,0,3]) ++ ([103,67210554804,79,-4340064966954,47,1163872426728,119,6,1,756949438561,0,3,103,36839091964704,87,-4340064966954,55,1163872426728,127,7,1,745747679427,0,4,119,78412313938,111,42978940625488,95,-5063409128113,63,1357851164516,175,6,1,6333827398572,0,1,47,4474486076562,191,7,1,193978737788,0,2,175,42978940625488] ++ [63,5220233755989,239,7,1,6139848660784,0,2,175,1357851164516,111,5220233755989,255,8,1,0,0,3,239,49118789286272,191,1551829902304,127,5965981435416])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255],31,255,-26827826871980,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3093969767208,0,16645077190483,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3082768008074,0,16633875431349,[(0, 11201759134)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,6389836194242,0,26555079989853,[(0, -3295866427034)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6378634435108,0,26532676471585,[(2, 22403518268),(1, -6591732854068)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3071566248940,0,16611471913081,[(1, 22403518268)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6367432675974,0,26499071194183,[(5, -9887599281102),(3, 33605277402)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3071566248940,0,19615827607217,[(1, 22403518268)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6367432675974,0,32810495074487,[(9, -9887599281102),(3, 33605277402)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3060364489806,0,19582222329815,[(9, 33605277402),(5, 33605277402)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6356230916840,0,32765688037951,[(13, -13183465708136),(11, 44807036536),(7, 44807036536)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,227584015190,0,1939676551047,[(7, 24559394643136)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,216382256056,0,2066444734031,[(23, 56008795670),(15, 30699243303920)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7113180355401,0,37616929830955,[(2, -1446688322318)],[34,35,39,43,47,55,63,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨13,7101978596267,0,37583324553553,[(34, 33605277402),(3, -2170032483477)],[35,39,43,47,55,63,103,111,119,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7090776837133,0,37538517517017,[(35, 44807036536),(7, -2893376644636)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,7090776837133,0,43667164418667,[(35, 44807036536),(11, -2893376644636)],[43,47,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7079575077999,0,43611155622997,[(43, 56008795670),(39, 56008795670),(15, -3616720805795)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,950928176349,0,6839274213097,[(39, 30699243303920),(23, -3616720805795)],[55,63,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,939726417215,0,6772063658293,[(55, 67210554804),(47, 36839091964704),(31, -4340064966954)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6173453938186,0,31669026166027,[(7, 775914951152)],[71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6162252179052,0,37741664272007,[(71, 56008795670),(15, 969893688940)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,33605277402,0,969782862107,[(71, 30699243303920),(23, 969893688940)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,22403518268,0,902572307303,[(87, 67210554804),(79, 36839091964704),(31, 1163872426728)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6896798099345,0,42883485714058,[(71, -3616720805795),(39, 969893688940)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6885596340211,0,48944922060904,[(103, 67210554804),(79, -4340064966954),(47, 1163872426728)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,756949438561,0,6044393749354,[(103, 36839091964704),(87, -4340064966954),(55, 1163872426728)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,745747679427,0,5965981435416,[(119, 78412313938),(111, 42978940625488),(95, -5063409128113),(63, 1357851164516)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,6333827398572,0,44530770527792,[(47, 4474486076562)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,193978737788,0,1551829902304,[(175, 42978940625488),(63, 5220233755989)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,6139848660784,0,49118789286272,[(175, 1357851164516),(111, 5220233755989)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 49118789286272),(191, 1551829902304),(127, 5965981435416)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(30, 252, 2199741082623494),(29, 60, -1827508042321933),(28, 60, 277329910418651),(27, 20, -634752689238320),(26, 132, -77827486262696),(25, 24, -85289888789042),(24, 40, -1428721726613493),(23, 9, -310883769450205),(22, 28, -41088419315320),(21, 6, -29235176375628),(20, 11, -369737175285030),(19, 3, -97796513215080),(18, 40, -156305563092349),(17, 9, -61157232684373),(16, 20, -724242410769560),(15, 6, -208056455951380),(14, 6, -208056455951380),(13, 3, -99386489058544),(12, 1, -31570381621332),(11, 11, -60551939289238),(10, 3, -26446074139128),(9, 8, -279867837968480),(8, 2, -53521232634352),(7, 3, -100124258068536),(6, 1, -26794221594578),(5, 3, -100124258068536),(4, 1, -26794221594578),(3, 2, -63509647747660),(2, 1, -30123693299014),(1, 1, -26816625112846),(0, 1, -26827826871980)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,24,[]⟩,⟨7,20,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,2,[]⟩]
def batchB008 : List Choice := [⟨23,25,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,4,[]⟩,⟨79,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03653

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03653

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03653

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03653

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03653

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03653

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03653

namespace NOTTKernel.R03653
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03653
