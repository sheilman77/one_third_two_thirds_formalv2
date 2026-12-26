import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021507066496,[],[[260388850344200000,4,4,5],[36974739898530000,7,6,7],[369863750670500000,6,7],[26883833120000000,1,0],[26883833120000000,1,1],[26883833120000000,1,2],[26883833120000000,1,3],[26883833120000000,1,4],[26883833120000000,1,5],[26883833120000000,1,6],[26883833120000000,1,7]]⟩
def wire : List Int := (([8,7,-33025764303311,25,0,0,0,3720144573197,0,0,1,1,0,3717456189885,0,1,0,2688383312,2,1,0,3717456189885,0,1,0,2688383312,3,2,1,4977748254875,0,2,2,-2520584129980,1,-2520584129980,5,2,1,3904330889624,0,1,1,-373749399478,7,3,1,5164622954614] ++ ([0,2,5,-3780876194970,3,-560624099217,11,3,1,4975059871563,0,1,3,8065149936,15,4,1,5351497654353,0,2,11,-1505751131160,7,-747498798956,21,3,1,1108190919820,0,1,5,8388419909412,23,4,1,2368482984810,0,2,21,-5041168259960,7,11184559879216,31,5,1,2555357684549,0,2] ++ [23,-934373498695,15,13980699849020,47,5,1,7763134691433,0,1,15,-12058185185400,63,6,1,4966994721629,0,2,47,16776839818824,31,-14469822222480,111,6,1,3143965158091,0,1,47,27715017200052,127,7,1,347825188287,0,2,111,19572979788628,63,32334186733394,131,3,1,4629923066588,0,1,3,1043475564861])) ++ ([135,4,1,4816797766327,0,2,131,-747498798956,7,1391300753148,139,4,1,4627234683276,0,2,131,10753533248,11,1391300753148,143,5,1,5003672466066,0,3,139,-1882188913950,135,-934373498695,15,1739125941435,151,5,1,2020657796523,0,2,135,13980699849020,23,1739125941435,159,6,1,2207532496262,0,3] ++ ([151,-1121248198434,143,16776839818824,31,2086951129722,175,6,1,7415309503146,0,2,143,-14469822222480,47,2086951129722,191,7,1,4619169533342,0,3,175,19572979788628,159,-16881459259560,63,2434776318009,239,7,1,2796139969804,0,2,175,32334186733394,111,2434776318009,255,8,1,0,0,3,239,22369119758432,191,36953356266736] ++ [127,2782601506296])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255],25,255,-33025764303311,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3720144573197,0,22688783151801,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] [⟨1,3717456189885,0,22686094768489,[(0, 2688383312)],[1,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3717456189885,0,27815944168534,[(0, 2688383312)],[2,3,7,11,15,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,4977748254875,0,30336528298514,[(2, -2520584129980),(1, -2520584129980)],[3,7,11,15,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3904330889624,0,23059844167967,[(1, -373749399478)],[5,7,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5164622954614,0,30897152397731,[(5, -3780876194970),(3, -560624099217)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4975059871563,0,33121914735070,[(3, 8065149936)],[11,15,31,47,63,111,127,139,143,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5351497654353,0,34627665866230,[(11, -1505751131160),(7, -747498798956)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1108190919820,0,14671424258555,[(5, 8388419909412)],[21,23,31,63,127,151,159,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2368482984810,0,19712592518515,[(21, -5041168259960),(7, 11184559879216)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2555357684549,0,20646966017210,[(23, -934373498695),(15, 13980699849020)],[31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7763134691433,0,50070598494976,[(15, -12058185185400)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,4966994721629,0,35116788239690,[(47, 16776839818824),(31, -14469822222480)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3143965158091,0,22355581294924,[(47, 27715017200052)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,347825188287,0,2782601506296,[(111, 19572979788628),(63, 32334186733394)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4629923066588,0,32183849858806,[(3, 1043475564861)],[131,135,139,143,151,159,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4816797766327,0,32931348657762,[(131, -747498798956),(7, 1391300753148)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,4627234683276,0,34966547912050,[(131, 10753533248),(11, 1391300753148)],[139,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5003672466066,0,36848736826000,[(139, -1882188913950),(135, -934373498695),(15, 1739125941435)],[143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2020657796523,0,18950648808742,[(135, 13980699849020),(23, 1739125941435)],[151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,2207532496262,0,20071897007176,[(151, -1121248198434),(143, 16776839818824),(31, 2086951129722)],[159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7415309503146,0,54703306491826,[(143, -14469822222480),(47, 2086951129722)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4619169533342,0,36953356266736,[(175, 19572979788628),(159, -16881459259560),(63, 2434776318009)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,2796139969804,0,22369119758432,[(175, 32334186733394),(111, 2434776318009)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 22369119758432),(191, 36953356266736),(127, 2782601506296)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(24, 108, 214671575270703),(23, 24, -421240644372831),(22, 65, -2281126253553779),(21, 19, -940336775698509),(20, 32, -688782064011086),(19, 9, -204729894955919),(18, 14, -502191636033286),(17, 4, -137267450197530),(16, 5, -175707734121543),(15, 2, -69000368970236),(14, 19, -74657986962519),(13, 5, -107427298198853),(12, 14, -517774201974322),(11, 5, -246002384199113),(10, 9, -225427616867009),(9, 4, -105882163845216),(8, 1, -25008405410065),(7, 5, -185711458272113),(6, 2, -71071189800086),(5, 3, -109386269812839),(4, 1, -33396825319477),(3, 2, -71087320099958),(2, 1, -33023075919999),(1, 1, -33023075919999),(0, 1, -33025764303311)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,3,[1,2]⟩,⟨131,0,[]⟩,⟨135,2,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09589

namespace NOTTKernel.R09589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09589

namespace NOTTKernel.R09589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09589

namespace NOTTKernel.R09589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09589

namespace NOTTKernel.R09589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09589

namespace NOTTKernel.R09589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09589

namespace NOTTKernel.R09589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09589
