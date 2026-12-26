import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036318648928,[],[[212346916845600000,4,4,5],[408851846952700000,4,5,6],[22714129552430000000,1,7],[1521139237890000000000,5,6,7],[45398311160000000,1,0],[45398311160000000,1,1],[45398311160000000,1,2],[45398311160000000,1,3],[45398311160000000,1,4],[45398311160000000,1,5],[45398311160000000,1,6]]⟩
def wire : List Int := (([8,7,-19014917742172,25,0,0,0,2303191773052,0,0,1,1,0,2298651941936,0,1,0,4539831116,2,1,0,2298651941936,0,1,0,4539831116,3,2,1,2294112110820,0,2,2,9079662232,1,9079662232,5,2,1,4267484048756,0,1,1,-3937664213640,7,3,1,4262944217640] ++ [0,2,5,13619493348,3,-5906496320460,11,3,1,2741804979750,0,1,3,-1343078606790,15,4,1,4710637086570,0,2,11,-7875328427280,7,-1790771475720,21,3,1,1984886493721,0,1,5,6847792665105,23,4,1,1980346662605,0,2,21,18159324464,7,9130390220140,31,5,1,2428039531535,0,2]) ++ ([23,-2238464344650,15,11412987775175,43,4,1,319983147518,0,1,11,9687287328928,47,5,1,2288815254338,0,2,43,-9844160534100,15,12109109161160,63,6,1,6217699303,0,2,47,13695585330210,31,14530930993392,69,3,1,5011540066806,0,1,5,-2232168054150,71,4,1,5007000235690,0,2,69,18159324464] ++ ([7,-2976224072200,79,5,1,5454693104620,0,2,71,-2238464344650,15,-3720280090250,85,4,1,2728942511771,0,2,69,9130390220140,21,-2976224072200,87,5,1,2724402680655,0,3,85,22699155580,71,11412987775175,23,-3720280090250,95,6,1,3172095549585,0,3,87,-2686157213580,79,13695585330210,31,-4464336108300,111,6] ++ [1,3032871272388,0,2,79,14530930993392,47,-4464336108300,127,7,1,750273717353,0,3,111,15978182885245,95,16952752825624,63,-5208392126350,215,6,1,1974128963302,0,1,87,4501642304118,223,7,1,2421821832232,0,2,215,-3133850082510,95,5251916021471,255,8,1,0,0,2,223,19374574657856,127,6002189738824])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223,255],25,255,-19014917742172,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2303191773052,0,13003050624070,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] [⟨1,2298651941936,0,12998510792954,[(0, 4539831116)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2298651941936,0,12998510792954,[(0, 4539831116)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,2294112110820,0,12989431130722,[(2, 9079662232),(1, 9079662232)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4267484048756,0,19952216250785,[(1, -3937664213640)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4262944217640,0,22216654481356,[(5, 13619493348),(3, -5906496320460)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2741804979750,0,14332509737512,[(3, -1343078606790)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4710637086570,0,26598492103844,[(11, -7875328427280),(7, -1790771475720)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1984886493721,0,13104423585680,[(5, 6847792665105)],[21,23,31,63,85,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1980346662605,0,13086264261216,[(21, 18159324464),(7, 9130390220140)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2428039531535,0,15324728605866,[(23, -2238464344650),(15, 11412987775175)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,319983147518,0,4645222408584,[(11, 9687287328928)],[43,47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2288815254338,0,14489382942684,[(43, -9844160534100),(15, 12109109161160)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6217699303,0,793797612474,[(47, 13695585330210),(31, 14530930993392)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,5011540066806,0,29421874726588,[(5, -2232168054150)],[69,71,79,85,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5007000235690,0,31681773126043,[(69, 18159324464),(7, -2976224072200)],[71,79,87,95,111,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5454693104620,0,36511303617461,[(71, -2238464344650),(15, -3720280090250)],[79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨17,2728942511771,0,20291484506448,[(69, 9130390220140),(21, -2976224072200)],[85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,2724402680655,0,20268785350868,[(85, 22699155580),(71, 11412987775175),(23, -3720280090250)],[87,95,127,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,3172095549585,0,22954942564448,[(87, -2686157213580),(79, 13695585330210),(31, -4464336108300)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,3032871272388,0,21980372624069,[(79, 14530930993392),(47, -4464336108300)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,750273717353,0,6002189738824,[(111, 15978182885245),(95, 16952752825624),(63, -5208392126350)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨22,1974128963302,0,16240724575346,[(87, 4501642304118)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,2421821832232,0,19374574657856,[(215, -3133850082510),(95, 5251916021471)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 19374574657856),(127, 6002189738824)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(24, 98, 344344845998016),(23, 38, -545081535315482),(22, 10, -127575307483978),(21, 60, -206938840014470),(20, 16, -284448394329820),(19, 28, -533221375607592),(18, 10, -172591730525158),(17, 2, -35126293490497),(16, 9, -268957729433612),(15, 4, -106840734840898),(14, 1, -25180210178846),(13, 16, -36262801336850),(12, 7, -115018691078636),(11, 2, -21314179053372),(10, 9, -147891586510212),(9, 4, -61440931244623),(8, 1, -16100249459591),(7, 5, -134561736762864),(6, 2, -40688753711228),(5, 3, -72750011769916),(4, 1, -22948042124696),(3, 2, -38002596497648),(2, 1, -19010377911056),(1, 1, -19010377911056),(0, 1, -19014917742172)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08567

namespace NOTTKernel.R08567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08567

namespace NOTTKernel.R08567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08567

namespace NOTTKernel.R08567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08567

namespace NOTTKernel.R08567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08567

namespace NOTTKernel.R08567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08567

namespace NOTTKernel.R08567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08567
