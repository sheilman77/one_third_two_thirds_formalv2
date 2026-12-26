import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,15,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018290287773,[],[[11853753313360000,7,4,5],[199561671751900000,4,5,6],[34095039755720000,7,6,7],[21062748846210000000,1,8],[1305261345149000000000,5,7,8],[20322541970000000,1,0],[20322541970000000,1,1],[20322541970000000,1,2],[20322541970000000,1,3],[20322541970000000,1,4],[20322541970000000,1,5],[20322541970000000,1,6],[20322541970000000,1,7]]⟩
def wire : List Int := (([9,7,-19609400508908,31,0,0,0,2122532918194,0,0,1,1,0,2120500663997,0,1,0,2032254197,2,1,0,2120500663997,0,1,0,2032254197,3,2,1,2118468409800,0,2,2,4064508394,1,4064508394,5,2,1,2558374345439,0,1,1,-875747362884,7,3,1,2556342091242] ++ ([0,2,5,6096762591,3,-1313621044326,11,3,1,2116436155603,0,1,3,6096762591,15,4,1,4852284292359,0,2,11,-10943392547024,7,-9183768804468,21,3,1,1076341721303,0,1,5,4446097872408,23,4,1,1074309467106,0,2,21,8129016788,7,5928130496544,31,5,1,3370251668223,0,2] ++ [23,-11479711005585,15,7410163120680,37,3,1,1600819808024,0,1,5,2872663612245,39,4,1,1598787553827,0,2,37,8129016788,7,3830218149660,47,5,1,3894729754944,0,2,39,-11479711005585,15,4787772687075,53,4,1,118787183888,0,2,37,5928130496544,21,3830218149660,55,5,1,116754929691,0,3])) ++ (([53,10161270985,39,7410163120680,23,4787772687075,63,6,1,2412697130808,0,3,55,-13775653206702,47,8892195744816,31,5745327224490,79,5,1,2443651669946,0,1,15,12043163112065,95,6,1,961619045810,0,2,79,8892195744816,31,14451795734478,111,6,1,1486097132531,0,2,79,5745327224490,47,14451795734478,127,7] ++ [1,4064508395,0,3,111,10374228368952,95,6702881761905,63,16860428356891,143,5,1,5649233323436,0,1,15,-3984745155385,159,6,1,4167200699300,0,2,143,8892195744816,31,-4781694186462,175,6,1,4691678786021,0,2,143,5745327224490,47,-4781694186462,191,7,1,3209646161885,0,3,175,10374228368952,159,6702881761905]) ++ ([63,-5578643217539,207,6,1,3240600701023,0,2,143,14451795734478,79,-4781694186462,223,7,1,1758568076887,0,3,207,10374228368952,159,16860428356891,95,-5578643217539,239,7,1,2283046163608,0,3,207,6702881761905,175,16860428356891,111,-5578643217539,255,8,1,801013539472,0,4,239,11856260993088,223,7660436299320,191,19269060979304] ++ [127,-6375592248616,495,8,1,1482032624136,0,1,239,6408108315776,511,9,1,0,0,2,495,13338293617224,255,7209121855248])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511],31,511,-19609400508908,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2122532918194,0,11331066941187,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (HAppend.hAppend [⟨1,2120500663997,0,11329034686990,[(0, 2032254197)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] [⟨2,2120500663997,0,13324651404508,[(0, 2032254197)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2118468409800,0,13320586896114,[(2, 4064508394),(1, 4064508394)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2558374345439,0,12204782049874,[(1, -875747362884)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2556342091242,0,14634207940440,[(5, 6096762591),(3, -1313621044326)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2116436155603,0,17528377678394,[(3, 6096762591)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4852284292359,0,28471770225418,[(11, -10943392547024),(7, -9183768804468)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1076341721303,0,7758684177466,[(5, 4446097872408)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1074309467106,0,8706077443896,[(21, 8129016788),(7, 5928130496544)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3370251668223,0,21988207103015,[(23, -11479711005585),(15, 7410163120680)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,1600819808024,0,9856596524350,[(5, 2872663612245)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1598787553827,0,11328467877501,[(37, 8129016788),(7, 3830218149660)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3894729754944,0,25659553710062,[(39, -11479711005585),(15, 4787772687075)],[47,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,118787183888,0,3928466027806,[(37, 5928130496544),(21, 3830218149660)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,116754929691,0,3918304756821,[(53, 10161270985),(39, 7410163120680),(23, 4787772687075)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2412697130808,0,17693957963523,[(55, -13775653206702),(47, 8892195744816),(31, 5745327224490)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2443651669946,0,16428607113353,[(15, 12043163112065)],[79,95,111,127,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,961619045810,0,7536411368537,[(79, 8892195744816),(31, 14451795734478)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1486097132531,0,11207757975584,[(79, 5745327224490),(47, 14451795734478)],[111,127,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4064508395,0,833529606632,[(111, 10374228368952),(95, 6702881761905),(63, 16860428356891)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5649233323436,0,39695582257998,[(15, -3984745155385)],[143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,4167200699300,0,31729986511459,[(143, 8892195744816),(31, -4781694186462)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4691678786021,0,35925811205227,[(143, 5745327224490),(47, -4781694186462)],[175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3209646161885,0,26478182834552,[(175, 10374228368952),(159, 6702881761905),(63, -5578643217539)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3240600701023,0,25243786523520,[(143, 14451795734478),(79, -4781694186462)],[207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1758568076887,0,14869558154568,[(207, 10374228368952),(159, 16860428356891),(95, -5578643217539)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2283046163608,0,19065382848336,[(207, 6702881761905),(175, 16860428356891),(111, -5578643217539)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,801013539472,0,7209121855248,[(239, 11856260993088),(223, 7660436299320),(191, 19269060979304),(127, -6375592248616)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 239 (default : Site)) [⟨29,1482032624136,0,13338293617224,[(239, 6408108315776)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(495, 13338293617224),(255, 7209121855248)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495]⟩
def initial : Sparse.Cells := [(30, 226, 439568144342518),(29, 38, -344564479539448),(28, 188, -1078037442359170),(27, 38, -588072595538936),(26, 38, -477932197327526),(25, 10, -213244150298908),(24, 56, -1305238650429100),(23, 14, -426521602717858),(22, 14, -389808136647388),(21, 5, -170867099688119),(20, 56, -170462745093640),(19, 14, -173280652092148),(18, 14, -136567186021678),(17, 5, -90727558350869),(16, 28, -571786442804760),(15, 10, -104054957982272),(14, 2, -23889121104333),(13, 9, -241345891474031),(12, 4, -68422536975872),(11, 1, -17610452005350),(10, 9, -220366768005191),(9, 4, -60555365675057),(8, 1, -16037017745187),(7, 5, -150943373911194),(6, 2, -39194413967452),(5, 3, -62310868436290),(4, 1, -20483115617595),(3, 2, -39206607492634),(2, 1, -19607368254711),(1, 1, -19607368254711),(0, 1, -19609400508908)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,52,[]⟩,⟨7,20,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,37,[]⟩,⟨23,11,[]⟩,⟨31,4,[]⟩,⟨37,23,[]⟩,⟨39,11,[]⟩,⟨47,4,[]⟩]
def batchB011 : List Choice := [⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB011))⟩
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB011))
end NOTTKernel.R08229

namespace NOTTKernel.R08229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,15,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08229
