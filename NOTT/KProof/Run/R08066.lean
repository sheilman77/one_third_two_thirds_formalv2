import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028856886488,[],[[225886709434000000,4,3,4],[38085684004350000,7,4,5],[1276032156020000000,1,6],[21826498391140000000,1,7],[1629525672131000000000,5,5,7],[36071108110000000,1,0],[36071108110000000,1,1],[36071108110000000,1,2],[36071108110000000,1,3],[36071108110000000,1,4],[36071108110000000,1,5]]⟩
def wire : List Int := ((([8,7,-19454250762224,35,0,0,0,2331895719580,0,0,1,1,0,2328288608769,0,1,0,3607110811,2,1,0,2328288608769,0,1,0,3607110811,3,2,1,2489127022426,0,2,2,-321676827314,1,-321676827314,5,2,1,5065272370486,0,1,1,-5473967523434,7,3,1,5226110784143] ++ [0,2,5,-482515240971,3,-8210951285151,11,3,1,62207292808,0,1,3,7280759188854,15,4,1,2799191054525,0,2,11,-10947935046868,7,9707678918472,21,3,1,2400898753184,0,1,5,7993120851906,23,4,1,2561737166841,0,2,21,-643353654628,7,10657494469208,31,5,1,134817437223,0,2]) ++ ([23,12134598648090,15,13321868086510,37,3,1,5611182315848,0,1,5,-1637729836086,39,4,1,5772020729505,0,2,37,-643353654628,7,-2183639781448,47,5,1,3345100999887,0,2,39,12134598648090,15,-2729549726810,53,4,1,2946808698546,0,2,37,10657494469208,21,-2183639781448,55,5,1,3107647112203,0,3] ++ [53,-804192068285,39,13321868086510,23,-2729549726810,63,6,1,680727382585,0,3,55,14561518377708,47,15986241703812,31,-3275459672172,71,4,1,5098507568541,0,1,7,510412862408,79,5,1,2671587838923,0,2,71,12134598648090,15,638016078010,87,5,1,2434133951239,0,2,71,13321868086510,23,638016078010,95,6])) ++ (([1,7214221621,0,3,87,14561518377708,79,15986241703812,31,765619293612,103,5,1,5644417513903,0,2,71,-2729549726810,39,638016078010,111,6,1,3217497784285,0,3,103,14561518377708,79,-3275459672172,47,765619293612,119,6,1,2980043896601,0,3,103,15986241703812,87,-3275459672172,55,765619293612,127,7,1,553124166983] ++ [0,4,119,16988438107326,111,18650615321114,95,-3821369617534,63,893222509214,165,4,1,5058058148865,0,1,37,2212496667932,167,5,1,5218896562522,0,2,165,-804192068285,39,2765620834915,175,6,1,2791976832904,0,2,167,14561518377708,47,3318745001898,181,5,1,2393684531563,0,2,165,13321868086510,53,2765620834915]) ++ ([183,6,1,2554522945220,0,3,181,-965030481942,167,15986241703812,55,3318745001898,191,7,1,127603215602,0,3,183,16988438107326,175,18650615321114,63,3871869168881,231,6,1,5091293346920,0,2,167,765619293612,103,3318745001898,239,7,1,2664373617302,0,3,231,16988438107326,175,893222509214,111,3871869168881,247,7] ++ [1,2426919729618,0,3,231,18650615321114,183,893222509214,119,3871869168881,255,8,1,0,0,4,247,19415357836944,239,21314988938416,191,1020825724816,127,4424993335864])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,165,167,175,181,183,191,231,239,247,255],35,255,-19454250762224,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2331895719580,0,10705865523935,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,165,167,175,181,183,191,231,239,247,255]⟩] [⟨1,2328288608769,0,10702258413124,[(0, 3607110811)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,165,167,175,181,183,191,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2328288608769,0,10702258413124,[(0, 3607110811)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨3,2489127022426,0,11023935240438,[(2, -321676827314),(1, -321676827314)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5065272370486,0,20853608857310,[(1, -5473967523434)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,165,167,175,181,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5226110784143,0,24161336129240,[(5, -482515240971),(3, -8210951285151)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,62207292808,0,3743176051584,[(3, 7280759188854)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2799191054525,0,14691111098452,[(11, -10947935046868),(7, 9707678918472)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2400898753184,0,12860488005404,[(5, 7993120851906)],[21,23,31,53,55,63,87,95,119,127,181,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2561737166841,0,13503841660032,[(21, -643353654628),(7, 10657494469208)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,134817437223,0,1369243011942,[(23, 12134598648090),(15, 13321868086510)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5611182315848,0,29307515672328,[(5, -1637729836086)],[37,39,47,53,55,63,103,111,119,127,165,167,175,181,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5772020729505,0,32776081357915,[(37, -643353654628),(7, -2183639781448)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3345100999887,0,20878936597509,[(39, 12134598648090),(15, -2729549726810)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2946808698546,0,18650021203120,[(37, 10657494469208),(21, -2183639781448)],[53,55,63,119,127,181,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3107647112203,0,19454213271405,[(53, -804192068285),(39, 13321868086510),(23, -2729549726810)],[55,63,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,680727382585,0,4892694893697,[(55, 14561518377708),(47, 15986241703812),(31, -3275459672172)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5098507568541,0,28487010182548,[(7, 510412862408)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2671587838923,0,16589865422142,[(71, 12134598648090),(15, 638016078010)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2434133951239,0,15165142096038,[(71, 13321868086510),(23, 638016078010)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,7214221621,0,603623718330,[(87, 14561518377708),(79, 15986241703812),(31, 765619293612)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,5644417513903,0,37399673147002,[(71, -2729549726810),(39, 638016078010)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,3217497784285,0,23075608656978,[(103, 14561518377708),(79, -3275459672172),(47, 765619293612)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,2980043896601,0,21413431443190,[(103, 15986241703812),(87, -3275459672172),(55, 765619293612)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,553124166983,0,4424993335864,[(119, 16988438107326),(111, 18650615321114),(95, -3821369617534),(63, 893222509214)],[127,255]⟩] (List.replicate 37 (default : Site))) (HAppend.hAppend [⟨25,5058058148865,0,30366101436710,[(37, 2212496667932)],[165,167,175,181,183,191,231,239,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,5218896562522,0,33995505535954,[(165, -804192068285),(39, 2765620834915)],[167,175,183,191,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,2791976832904,0,19671441045930,[(167, 14561518377708),(47, 3318745001898)],[175,191,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,2393684531563,0,17044233350200,[(165, 13321868086510),(53, 2765620834915)],[181,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨29,2554522945220,0,18009263832142,[(181, -965030481942),(167, 15986241703812),(55, 3318745001898)],[183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,127603215602,0,1020825724816,[(183, 16988438107326),(175, 18650615321114),(63, 3871869168881)],[191,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨31,5091293346920,0,38065973158058,[(167, 765619293612),(103, 3318745001898)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,2664373617302,0,21314988938416,[(231, 16988438107326),(175, 893222509214),(111, 3871869168881)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,2426919729618,0,19415357836944,[(231, 18650615321114),(183, 893222509214),(119, 3871869168881)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,0,0,0,[(247, 19415357836944),(239, 21314988938416),(191, 1020825724816),(127, 4424993335864)],[255]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,165,167,175,181,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(34, 264, 1240789996453506),(33, 54, -590485787755962),(32, 50, -636134617237828),(31, 12, -302771825721978),(30, 60, 86837285247192),(29, 18, -235880382976548),(28, 3, -40516711232775),(27, 14, -205914803976292),(26, 5, -129221837025105),(25, 1, -24349844343001),(24, 100, -237354530991032),(23, 24, -384643828129800),(22, 24, -436739220009610),(21, 7, -200609300178219),(20, 24, -57925759615258),(19, 7, -104300793298299),(18, 8, -139378180883670),(17, 3, -79842431356350),(16, 28, -146680364956100),(15, 10, -176365401810882),(14, 2, -35019976646114),(13, 9, -179369263856809),(12, 4, -115130283953479),(11, 1, -26562341010933),(10, 9, -50957921350249),(9, 4, -66976030513519),(8, 1, -16931490322941),(7, 5, -99129625861640),(6, 2, -24983122579746),(5, 3, -81373669943574),(4, 1, -24924611174847),(3, 2, -39544640957454),(2, 1, -19450643651413),(1, 1, -19450643651413),(0, 1, -19454250762224)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,15,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,28,[16,17]⟩,⟨15,7,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩]
def batchB007 : List Choice := [⟨31,13,[1,2]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R08066

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08066

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08066

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08066

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08066

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08066

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R08066

namespace NOTTKernel.R08066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08066
