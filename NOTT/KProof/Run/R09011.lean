import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020894944968,[],[[31741248330820000,7,5,6],[341293758345900000,4,6,7],[125596103071000000000,5,4,7],[32896631409400000000,1,8],[23216605520000000,1,0],[23216605520000000,1,1],[23216605520000000,1,2],[23216605520000000,1,3],[23216605520000000,1,4],[23216605520000000,1,5],[23216605520000000,1,6],[23216605520000000,1,7]]⟩
def wire : List Int := (([9,7,-31804998482489,31,0,0,0,3308236425353,0,0,1,1,0,3305914764801,0,1,0,2321660552,2,1,0,3305914764801,0,1,0,2321660552,3,2,1,3303593104249,0,2,2,4643321104,1,4643321104,5,2,1,4466579790659,0,1,1,-2321330051716,7,3,1,4464258130107] ++ ([0,2,5,6964981656,3,-3481995077574,11,3,1,3301271443697,0,1,3,6964981656,15,4,1,4461936469555,0,2,11,-4642660103432,7,9286642208,21,3,1,4461527780041,0,1,5,15156031854,23,4,1,4459206119489,0,2,21,9286642208,7,20208042472,31,5,1,4456884458937,0,2] ++ [23,11608302760,15,25260053090,47,5,1,496561248659,0,1,15,19826876104480,63,6,1,491509238041,0,2,47,30312063708,31,23792251325376,69,3,1,3976983523655,0,1,5,1468788801012,71,4,1,3974661863103,0,2,69,9286642208,7,1958385068016,79,5,1,3972340202551,0,2,71,11608302760])) ++ (([15,2447981335020,85,4,1,3971931513037,0,2,69,20208042472,21,1958385068016,87,5,1,3969609852485,0,3,85,11608302760,71,25260053090,23,2447981335020,95,6,1,3967288191933,0,3,87,13929963312,79,30312063708,31,2937577602024,111,6,1,6964981655,0,2,79,23792251325376,47,2937577602024,127,7] ++ [1,1912971037,0,3,111,35364074326,95,27757626546272,63,3427173869028,149,4,1,7749277949944,0,1,21,-13151000679612,151,5,1,7746956289392,0,2,149,11608302760,23,-16438750849515,159,6,1,7744634628840,0,2,151,13929963312,31,-19726501019418,191,7,1,3779259407944,0,2,159,27757626546272,63,-23014251189321]) ++ ([213,5,1,7259681682940,0,2,149,2447981335020,85,-16438750849515,215,6,1,7257360022388,0,3,213,13929963312,151,2937577602024,87,-19726501019418,223,7,1,7255038361836,0,3,215,16251623864,159,3427173869028,95,-23014251189321,255,8,1,3289663140940,0,3,223,31723001767168,191,3916770136032,127,-26302001359224,447,8] ++ [1,489596267004,0,1,191,26317305127520,511,9,1,0,0,2,447,4406366403036,255,29606968268460])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,447,511],31,511,-31804998482489,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3308236425353,0,21476054549946,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3305914764801,0,21473732889394,[(0, 2321660552)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,447,511]⟩] [⟨2,3305914764801,0,21473732889394,[(0, 2321660552)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3303593104249,0,21469089568290,[(2, 4643321104),(1, 4643321104)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4466579790659,0,26121036313930,[(1, -2321330051716)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4464258130107,0,26114071332274,[(5, 6964981656),(3, -3481995077574)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3301271443697,0,21462124586634,[(3, 6964981656)],[11,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4461936469555,0,26104784690066,[(11, -4642660103432),(7, 9286642208)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4461527780041,0,30545287048608,[(5, 15156031854)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4459206119489,0,30536000406400,[(21, 9286642208),(7, 20208042472)],[23,31,63,87,95,127,151,159,191,215,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4456884458937,0,30524392103640,[(23, 11608302760),(15, 25260053090)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,496561248659,0,6277908585586,[(15, 19826876104480)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,491509238041,0,6732140778264,[(47, 30312063708),(31, 23792251325376)],[63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,3976983523655,0,27153477253906,[(5, 1468788801012)],[69,71,79,85,87,95,111,127,213,215,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3974661863103,0,27144190611698,[(69, 9286642208),(7, 1958385068016)],[71,79,87,95,111,127,215,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,3972340202551,0,27132582308938,[(71, 11608302760),(15, 2447981335020)],[79,95,111,127,223,255,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3971931513037,0,31088131721580,[(69, 20208042472),(21, 1958385068016)],[85,87,95,127,213,215,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3969609852485,0,31076523418820,[(85, 11608302760),(71, 25260053090),(23, 2447981335020)],[87,95,127,215,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3967288191933,0,31062593455508,[(87, 13929963312),(79, 30312063708),(31, 2937577602024)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6964981655,0,3340330983562,[(79, 23792251325376),(47, 2937577602024)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1912971037,0,3304966909236,[(111, 35364074326),(95, 27757626546272),(63, 3427173869028)],[127,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,7749277949944,0,58506836342900,[(21, -13151000679612)],[149,151,159,191,213,215,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,7746956289392,0,58495228040140,[(149, 11608302760),(23, -16438750849515)],[151,159,191,215,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7744634628840,0,58481298076828,[(151, 13929963312),(31, -19726501019418)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,3779259407944,0,30723671530556,[(159, 27757626546272),(63, -23014251189321)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,7259681682940,0,61360151622804,[(149, 2447981335020),(85, -16438750849515)],[213,215,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,7257360022388,0,61346221659492,[(213, 13929963312),(151, 2937577602024),(87, -19726501019418)],[215,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,7255038361836,0,61329970035628,[(215, 16251623864),(159, 3427173869028),(95, -23014251189321)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3289663140940,0,29606968268460,[(223, 31723001767168),(191, 3916770136032),(127, -26302001359224)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨29,489596267004,0,4406366403036,[(191, 26317305127520)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 4406366403036),(255, 29606968268460)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,447]⟩
def initial : Sparse.Cells := [(30, 172, 380108071877064),(29, 28, -122116844149908),(28, 144, -3884556773916276),(27, 60, -3154058025962040),(26, 18, -901762673763368),(25, 3, -142474847689373),(24, 28, -859001387720468),(23, 14, -745248147107800),(22, 5, -251719285737697),(21, 1, -47259851521411),(20, 56, -411634953956200),(19, 14, -146242397662962),(18, 28, -910921135185828),(17, 10, -325033208042174),(16, 2, -64785475803952),(15, 9, -296678231756461),(14, 4, -131447875275196),(13, 1, -32655218072641),(12, 14, -180160495609982),(11, 5, -78382315845005),(10, 9, -316060002011901),(9, 4, -138716039120986),(8, 1, -34108850841799),(7, 5, -177516696367405),(6, 2, -63582137038354),(5, 3, -104677099048811),(4, 1, -34124006873653),(3, 2, -63596067001666),(2, 1, -31802676821937),(1, 1, -31802676821937),(0, 1, -31804998482489)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩]
def batchB001 : List Choice := [⟨5,32,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨11,42,[]⟩,⟨15,30,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨69,10,[]⟩,⟨71,8,[]⟩,⟨79,6,[]⟩,⟨85,4,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R09011

namespace NOTTKernel.R09011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09011
