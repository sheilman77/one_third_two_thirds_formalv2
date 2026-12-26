import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040891123136,[],[[373853221753100000,4,3,4],[35121201430900000,3,5,6,5],[30576100968360000,7,6,7],[285264567132400000,6,7],[51113903920000000,1,0],[51113903920000000,1,1],[51113903920000000,1,2],[51113903920000000,1,3],[51113903920000000,1,4],[51113903920000000,1,5],[51113903920000000,1,6],[51113903920000000,1,7]]⟩
def wire : List Int := (([8,3,-23994949059888,32,0,0,0,2893536794456,0,0,1,1,1,3913690441066,0,1,0,-1020153646610,2,1,1,2888425404064,0,1,0,5111390392,3,2,1,4180744196111,0,2,2,-2584637584094,1,-534107510090,5,2,1,4180744196111,0,1,1,-534107510090,7,3,1,4480460668487] ++ ([0,2,5,-899149417128,3,-899149417128,11,3,1,164935442752,0,1,3,12047426260077,15,4,1,464651915128,0,2,11,-1198865889504,7,16063235013436,21,3,1,7641999877814,0,1,5,-10383767045109,23,4,1,7941716350190,0,2,21,-1198865889504,7,-13845022726812,31,5,1,3925907596831,0,2] ++ [23,20079043766795,15,-17306278408515,39,4,1,4091474546456,0,1,7,1555944488124,47,5,1,75665793097,0,2,39,20079043766795,15,1944930610155,55,5,1,7552730228159,0,2,39,-17306278408515,23,1944930610155,63,6,1,3536921474800,0,3,55,24094852520154,47,-20767534090218,31,2333916732186,95,6,1,454429134344])) ++ (([0,1,31,20828870774922,127,7,1,65443012313,0,2,95,2722902854217,63,24300349237409,129,2,1,3848247428753,0,1,1,130886024626,131,3,1,4115301183798,0,2,129,-801161265135,3,196329036939,133,3,1,4115301183798,0,2,129,-801161265135,5,196329036939,135,4,1,4415017656174,0,3] ++ [133,-1198865889504,131,-1198865889504,7,261772049252,139,4,1,99492430439,0,2,131,16063235013436,11,261772049252,143,5,1,399208902815,0,3,139,-1498582361880,135,20079043766795,15,327215061565,149,4,1,7576556865501,0,2,133,-13845022726812,21,261772049252,151,5,1,7876273337877,0,3,149,-1498582361880,135,-17306278408515]) ++ ([23,327215061565,159,6,1,3860464584518,0,3,151,24094852520154,143,-20767534090218,31,392658073878,167,5,1,4026031534143,0,2,135,1944930610155,39,327215061565,175,6,1,10222780784,0,3,167,24094852520154,143,2333916732186,47,392658073878,183,6,1,7487287215846,0,3,167,-20767534090218,151,2333916732186,55,392658073878] ++ [191,7,1,3471478462487,0,4,183,28110661273513,175,-24228789771921,159,2722902854217,63,458101086191,223,7,1,388986122031,0,2,159,24300349237409,95,458101086191,255,8,1,0,0,3,223,3111888976248,191,27771827699896,127,523544098504])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,129,131,133,135,139,143,149,151,159,167,175,183,191,223,255],32,255,-23994949059888,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2893536794456,0,14108044413908,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,129,131,133,135,139,143,149,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3913690441066,0,16153463097520,[(0, -1020153646610)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,129,131,133,135,139,143,149,151,159,167,175,183,191,223,255]⟩] [⟨2,2888425404064,0,14102933023516,[(0, 5111390392)],[2,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4180744196111,0,16687570607610,[(2, -2584637584094),(1, -534107510090)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4180744196111,0,21044712208316,[(1, -534107510090)],[5,7,15,21,23,31,39,47,55,63,95,127,133,135,143,149,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4480460668487,0,21943861625444,[(5, -899149417128),(3, -899149417128)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,164935442752,0,4640144347533,[(3, 12047426260077)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,464651915128,0,5880626612008,[(11, -1198865889504),(7, 16063235013436)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,7641999877814,0,42955495604934,[(5, -10383767045109)],[21,23,31,55,63,95,127,149,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,7941716350190,0,44154361494438,[(21, -1198865889504),(7, -13845022726812)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3925907596831,0,24075317727643,[(23, 20079043766795),(15, -17306278408515)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4091474546456,0,24014739768648,[(7, 1555944488124)],[39,47,55,63,127,167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,75665793097,0,3935696001853,[(39, 20079043766795),(15, 1944930610155)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,7552730228159,0,48918745856067,[(39, -17306278408515),(23, 1944930610155)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3536921474800,0,24823893335913,[(55, 24094852520154),(47, -20767534090218),(31, 2333916732186)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,454429134344,0,3246446952721,[(31, 20828870774922)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,65443012313,0,523544098504,[(95, 2722902854217),(63, 24300349237409)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3848247428753,0,19640446046582,[(1, 130886024626)],[129,131,133,135,139,143,149,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4115301183798,0,20441607311717,[(129, -801161265135),(3, 196329036939)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4115301183798,0,24757132537452,[(129, -801161265135),(5, 196329036939)],[133,135,143,149,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4415017656174,0,25955998426956,[(133, -1198865889504),(131, -1198865889504),(7, 261772049252)],[135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,99492430439,0,4378372298281,[(131, 16063235013436),(11, 261772049252)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,399208902815,0,5876954660161,[(139, -1498582361880),(135, 20079043766795),(15, 327215061565)],[143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨23,7576556865501,0,50008508371931,[(133, -13845022726812),(21, 261772049252)],[149,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7876273337877,0,51507090733811,[(149, -1498582361880),(135, -17306278408515),(23, 327215061565)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3860464584518,0,27412238213657,[(151, 24094852520154),(143, -20767534090218),(31, 392658073878)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4026031534143,0,27637890448129,[(135, 1944930610155),(39, 327215061565)],[167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,10222780784,0,3543037927975,[(167, 24094852520154),(143, 2333916732186),(47, 392658073878)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,7487287215846,0,55882488973409,[(167, -20767534090218),(151, 2333916732186),(55, 392658073878)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,3471478462487,0,27771827699896,[(183, 28110661273513),(175, -24228789771921),(159, 2722902854217),(63, 458101086191)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,388986122031,0,3111888976248,[(159, 24300349237409),(95, 458101086191)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(223, 3111888976248),(191, 27771827699896),(127, 523544098504)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,129,131,133,135,139,143,149,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(31, 220, 887370106920300),(30, 51, -60086441914003),(29, 136, -3021252441237814),(28, 33, -1371867739014561),(27, 37, -209945929229631),(26, 11, -273195442115720),(25, 42, -1044424180763142),(24, 15, -629107900877889),(23, 3, -114399509792725),(22, 18, -178597700856485),(21, 5, -56731989154519),(20, 8, -214034021707877),(19, 2, -51038259126656),(18, 3, -77416405343307),(17, 1, -24884216681872),(16, 33, 15757129846981),(15, 9, -40399838897758),(14, 24, -551557538641030),(13, 7, -278878878528490),(12, 8, -68347929749492),(11, 3, -75702510473778),(10, 9, -227859675872056),(9, 4, -159037255269787),(8, 1, -35932977261697),(7, 5, -62607203626874),(6, 2, -28028832950024),(5, 3, -80370343938150),(4, 1, -25549210216588),(3, 2, -52123685470178),(2, 1, -23989837669496),(1, 1, -25015102706498),(0, 1, -23994949059888)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[]⟩]
def batchB001 : List Choice := [⟨2,109,[]⟩]
def batchB002 : List Choice := [⟨3,93,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,22,[]⟩]
def batchB005 : List Choice := [⟨11,88,[74]⟩]
def batchB006 : List Choice := [⟨15,22,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨129,16,[]⟩,⟨131,14,[]⟩,⟨133,5,[]⟩,⟨135,4,[]⟩]
def batchB020 : List Choice := [⟨139,13,[]⟩,⟨143,4,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB006 batchB020)))⟩
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 25, 48353580705106199491430618371678591666449570932280783268152247784860069270673974270839800443365399622651639462039087993815637184351183042598137355433238662051637370608160301436155645230758403434753667933894923191112312024613207035100336126394035254809512169623507983930351760605702422005213924596759378282233415195025497354796936605504299377022820944280224684235079387278275729264965131479677595927564552649759569233310607997252904987671164126691490651406148578203739591339495037272499342626184284965363217205002156366087313081791467442580616061874121091589435418482578357006334995739155662858164845445164611224437347222152605367335661233704456616490123880498227119223410232982765886511576048500987058147872913442942368601769517544378852171626486524789053433029112877514009403719865583326392820826427171693621269108667192642567543966852908862503606841104350239722206051368292194096586693000761859468005474335)] 13 953234775241976069210904006783098295425026)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 7, 82927120266193366976043311877477956734491728849776210170714940673454375169278688252727821423256486629530542669793800693032872788886005796277313036338701343427682720735094522216400579082712851334557135545377872757941968227627642386250835035393451454495)] 3 734296203),(Sparse.frame 127 [(36028797018963968, 25, 48353580705106199491430618371678591666449570932280783268152247784860069270673974270839800443365399622651639462039087993815637184351183042598137355433238662051637370608160301436155645230758403434753667933894923191112312024613207035100336126394035254809512169623507983930351760605702422005213924596759378282233415195025497354796936605504299377022820944280224684235079387278275729264965131479677595927564552649759569233310607997252904987671164126691490651406148578203739591339495037272499342626184284965363217205002156366087313081791467442580616061874121091589435418482578357006334995739155662858164845445164611224437347222152605367335661233704456616490123880498227119223410232982765886511576048500987058147872913442942368601769517544378852171626486524789053433029112877514009403719865583326392820826427171693621269108667192642567543966852908862503606841104350239722206051368292194096586693000761859468005474335)] 3 734345359)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 109 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 13 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB006 passB020)))
end NOTTKernel.R06950

namespace NOTTKernel.R06950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06950
