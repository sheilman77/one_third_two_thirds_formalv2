import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,21,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004186474169,[],[[791393931361100000,0,3,4],[10145611640560000,7,6,7],[53574976116700000000,25,7,20,173],[5233092710000000,1,0],[5233092710000000,1,1],[5233092710000000,1,2],[5233092710000000,1,3],[5233092710000000,1,4],[5233092710000000,1,5],[5233092710000000,1,6],[5233092710000000,1,7]]⟩
def wire : List Int := (([8,1,-11384551023492,30,0,0,0,1075685996501,0,0,1,1,1,1075162687230,0,1,0,523309271,2,1,1,1075162687230,0,1,0,523309271,3,2,1,1074639377959,0,2,2,1046618542,1,1046618542,5,2,1,1326808555286,0,1,1,-503291736112,7,3,1,1326285246015] ++ ([0,2,5,1569927813,3,-754937604168,11,3,1,1074116068688,0,1,3,1569927813,15,4,1,1325761936744,0,2,11,-1006583472224,7,2093237084,21,3,1,1326285246015,0,1,5,7915509241424,23,4,1,1325761936744,0,2,21,2093237084,7,7916032550695,31,5,1,1325238627473,0,2] ++ [23,2616546355,15,2616546355,43,4,1,1073592759417,0,1,11,2093237084,47,5,1,1325238627473,0,2,43,-1258229340280,15,2616546355,63,6,1,1324715318202,0,2,47,3139855626,31,3139855626,85,4,1,59031595362,0,1,21,5069014602612,87,5,1,58508286091,0,2,85,2616546355])) ++ (([23,6336268253265,95,6,1,57984976820,0,2,87,3139855626,31,7603521903918,127,7,1,57461667549,0,2,95,3663164897,63,8870775554571,133,3,1,1269346887737,0,1,5,172385002647,135,4,1,1268823578466,0,2,133,2093237084,7,229846670196,143,5,1,1268300269195,0,2,135,2616546355] ++ [15,287308337745,149,4,1,1268823578466,0,2,133,7916032550695,21,229846670196,151,5,1,1268300269195,0,3,149,2616546355,135,7916555859966,23,287308337745,159,6,1,1267776959924,0,3,151,3139855626,143,3139855626,31,344770005294,175,6,1,1267776959924,0,2,143,3139855626,47,344770005294,191,7]) ++ ([1,1267253650653,0,3,175,3663164897,159,3663164897,63,402231672843,213,5,1,1569927813,0,2,149,6336268253265,85,287308337745,215,6,1,1046618542,0,3,213,3139855626,151,7603521903918,87,344770005294,223,7,1,523309271,0,3,215,3663164897,159,8870775554571,95,402231672843,255,8,1,0] ++ [0,3,223,4186474168,191,10138029205224,127,459693340392])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,133,135,143,149,151,159,175,191,213,215,223,255],30,255,-11384551023492,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1075685996501,0,7009112980686,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,133,135,143,149,151,159,175,191,213,215,223,255]⟩] (HAppend.hAppend [⟨1,1075162687230,0,7008589671415,[(0, 523309271)],[1,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,133,135,143,149,151,159,175,191,213,215,223,255]⟩] [⟨2,1075162687230,0,7008589671415,[(0, 523309271)],[2,3,7,11,15,23,31,43,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1074639377959,0,7007543052873,[(2, 1046618542),(1, 1046618542)],[3,7,11,15,23,31,43,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1326808555286,0,8016219762181,[(1, -503291736112)],[5,7,15,21,23,31,47,63,85,87,95,127,133,135,143,149,151,159,175,191,213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1326285246015,0,8014649834368,[(5, 1569927813),(3, -754937604168)],[7,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1074116068688,0,7005973125060,[(3, 1569927813)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1325761936744,0,8012556597284,[(11, -1006583472224),(7, 2093237084)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1326285246015,0,5367312435048,[(5, 7915509241424)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1325761936744,0,6688887897624,[(21, 2093237084),(7, 7916032550695)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1325238627473,0,8009940050929,[(23, 2616546355),(15, 2616546355)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,1073592759417,0,8075379410309,[(11, 2093237084)],[43,47,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1325238627473,0,9333608750589,[(43, -1258229340280),(15, 2616546355)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1324715318202,0,9330468894963,[(47, 3139855626),(31, 3139855626)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨14,59031595362,0,298297832436,[(21, 5069014602612)],[85,87,95,127,213,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,58508286091,0,352619644359,[(85, 2616546355),(23, 6336268253265)],[87,95,127,215,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,57984976820,0,406418147011,[(87, 3139855626),(31, 7603521903918)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,57461667549,0,459693340392,[(95, 3663164897),(63, 8870775554571)],[127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,1269346887737,0,8882811667804,[(5, 172385002647)],[133,135,143,149,151,159,175,191,213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1268823578466,0,8880718430720,[(133, 2093237084),(7, 229846670196)],[135,143,151,159,175,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1268300269195,0,8878101884365,[(135, 2616546355),(15, 287308337745)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,1268823578466,0,6347257747956,[(133, 7916032550695),(21, 229846670196)],[149,151,159,191,213,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,1268300269195,0,7611371542983,[(149, 2616546355),(135, 7916555859966),(23, 287308337745)],[151,159,191,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1267776959924,0,8874962028739,[(151, 3139855626),(143, 3139855626),(31, 344770005294)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1267776959924,0,10141692370121,[(143, 3139855626),(47, 344770005294)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,1267253650653,0,10138029205224,[(175, 3663164897),(159, 3663164897),(63, 402231672843)],[191,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1569927813,0,10989494691,[(149, 6336268253265),(85, 287308337745)],[213,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,1046618542,0,7849639065,[(213, 3139855626),(151, 7603521903918),(87, 344770005294)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,523309271,0,4186474168,[(215, 3663164897),(159, 8870775554571),(95, 402231672843)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 4186474168),(191, 10138029205224),(127, 459693340392)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,133,135,143,149,151,159,175,191,213,215,223]⟩
def initial : Sparse.Cells := [(29, 150, 128017055449198),(28, 60, 92269303287307),(27, 18, 56058090229634),(26, 3, 6516183802274),(25, 60, -566343787876362),(24, 16, -190420836303024),(23, 28, -219085813166918),(22, 10, -38288269916332),(21, 2, -7540865435704),(20, 9, -106669176739225),(19, 4, -47184888122228),(18, 1, -11714934447686),(17, 30, -20232200937027),(16, 14, 1218130308655),(15, 5, 10061687711164),(14, 1, 1097204393703),(13, 16, -163434024427376),(12, 7, -86193308301491),(11, 2, -22758635861564),(10, 9, -77290953815901),(9, 4, -16383206241954),(8, 1, -3971810208909),(7, 5, -60931296491142),(6, 2, -22762822335732),(5, 3, -36161586922214),(4, 1, -11887319450333),(3, 2, -22765962191358),(2, 1, -11384027714221),(1, 1, -11384027714221),(0, 1, -11384551023492)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,21,[]⟩,⟨3,14,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨11,41,[1,7,8,9,10,13,17,18,25,26,27,30,32,33,35,36,37,38]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,9,[4,5,6,7]⟩,⟨47,7,[3,4,5]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,3,[1,2]⟩,⟨133,4,[]⟩,⟨135,3,[]⟩,⟨143,2,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩]
def batchB023 : List Choice := [⟨175,1,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB023))⟩
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB023))
end NOTTKernel.R07016

namespace NOTTKernel.R07016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,21,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07016
