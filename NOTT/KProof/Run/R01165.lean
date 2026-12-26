import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004038593392,[],[[400611894381000000,0,5,6],[28876487585930000,7,6,7],[155311614879850000000,25,7,20,173],[5048241740000000,1,0],[5048241740000000,1,1],[5048241740000000,1,2],[5048241740000000,1,3],[5048241740000000,1,4],[5048241740000000,1,5],[5048241740000000,1,6],[5048241740000000,1,7]]⟩
def wire : List Int := (([8,4,-26665900012705,31,0,0,0,3110270890988,0,0,1,1,1,3109766066814,0,1,0,504824174,2,1,1,3827491165763,0,1,0,-717220274775,3,2,1,3826986341589,0,2,2,1009648348,1,-1434440549550,5,2,1,3109261242640,0,1,1,1009648348,7,3,1,3826481517415] ++ ([0,2,5,-2151660824325,3,1514472522,9,2,1,3109261242640,0,1,1,1009648348,11,3,1,3826481517415,0,2,9,-2151660824325,3,1514472522,13,3,1,3108756418466,0,2,9,1514472522,5,1514472522,15,4,1,3825976693241,0,3,13,-2868881099100,11,2019296696,7,2019296696,23,4] ++ [1,3825976693241,0,1,7,2019296696,31,5,1,3825471869067,0,2,23,2524120870,15,2524120870,39,4,1,3825976693241,0,1,7,2019296696,47,5,1,3825471869067,0,2,39,2524120870,15,2524120870,55,5,1,3825471869067,0,2,39,2524120870,23,2524120870,63,6,1,3824967044893])) ++ (([0,3,55,3028945044,47,3028945044,31,3028945044,95,6,1,219593187352,0,1,31,25641391034100,127,7,1,219088363178,0,2,95,3533769218,63,25241150772005,130,2,1,3608402802585,0,1,2,438176726356,131,3,1,3607897978411,0,2,130,1514472522,3,657265089534,135,4,1,3607393154237] ++ [0,2,131,2019296696,7,876353452712,139,4,1,3607393154237,0,2,131,2019296696,11,876353452712,143,5,1,3606888330063,0,3,139,2524120870,135,2524120870,15,1095441815890,151,5,1,3606888330063,0,2,135,2524120870,23,1095441815890,159,6,1,3606383505889,0,3,151,3028945044,143,3028945044]) ++ ([31,1314530179068,167,5,1,3606888330063,0,2,135,2524120870,39,1095441815890,175,6,1,3606383505889,0,3,167,3028945044,143,3028945044,47,1314530179068,183,6,1,3606383505889,0,3,167,3028945044,151,3028945044,55,1314530179068,191,7,1,3605878681715,0,4,183,3533769218,175,3533769218,159,3533769218] ++ [63,1533618542246,223,7,1,504824174,0,2,159,29247269715815,95,1533618542246,255,8,1,0,0,3,223,4038593392,191,28847029453720,127,1752706905424])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255],31,255,-26665900012705,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3110270890988,0,24133558589287,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3109766066814,0,24133053765113,[(0, 504824174)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] [⟨2,3827491165763,0,27003954160909,[(0, -717220274775)],[2,3,7,11,15,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3826986341589,0,27002944512561,[(2, 1009648348),(1, -1434440549550)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3109261242640,0,24132044116765,[(1, 1009648348)],[5,7,13,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3826481517415,0,27001430040039,[(5, -2151660824325),(3, 1514472522)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3109261242640,0,24132044116765,[(1, 1009648348)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3826481517415,0,27001430040039,[(9, -2151660824325),(3, 1514472522)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3108756418466,0,24130529644243,[(9, 1514472522),(5, 1514472522)],[13,15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3825976693241,0,26999410743343,[(13, -2868881099100),(11, 2019296696),(7, 2019296696)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3825976693241,0,26999410743343,[(7, 2019296696)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3825471869067,0,26996886622473,[(23, 2524120870),(15, 2524120870)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3825976693241,0,26999410743343,[(7, 2019296696)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3825471869067,0,26996886622473,[(39, 2524120870),(15, 2524120870)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3825471869067,0,26996886622473,[(39, 2524120870),(23, 2524120870)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3824967044893,0,26993857677429,[(55, 3028945044),(47, 3028945044),(31, 3028945044)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,219593187352,0,1537657135638,[(31, 25641391034100)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,219088363178,0,1752706905424,[(95, 3533769218),(63, 25241150772005)],[127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,3608402802585,0,28859650058070,[(2, 438176726356)],[130,131,135,139,143,151,159,167,175,183,191,223,255]⟩] [⟨19,3607897978411,0,28858135585548,[(130, 1514472522),(3, 657265089534)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,3607393154237,0,28856116288852,[(131, 2019296696),(7, 876353452712)],[135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3607393154237,0,28856116288852,[(131, 2019296696),(11, 876353452712)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,3606888330063,0,28853592167982,[(139, 2524120870),(135, 2524120870),(15, 1095441815890)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3606888330063,0,28853592167982,[(135, 2524120870),(23, 1095441815890)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3606383505889,0,28850563222938,[(151, 3028945044),(143, 3028945044),(31, 1314530179068)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3606888330063,0,28853592167982,[(135, 2524120870),(39, 1095441815890)],[167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3606383505889,0,28850563222938,[(167, 3028945044),(143, 3028945044),(47, 1314530179068)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3606383505889,0,28850563222938,[(167, 3028945044),(151, 3028945044),(55, 1314530179068)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,3605878681715,0,28847029453720,[(183, 3533769218),(175, 3533769218),(159, 3533769218),(63, 1533618542246)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,504824174,0,4038593392,[(159, 29247269715815),(95, 1533618542246)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(223, 4038593392),(191, 28847029453720),(127, 1752706905424)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(30, 222, 264327516067448),(29, 51, 71411651492553),(28, 132, -3568114728545428),(27, 24, -648137218140556),(26, 40, -1085501785756134),(25, 9, -243758126568899),(24, 40, -1085501785756134),(23, 9, -243758126568899),(22, 20, -544388873839540),(21, 6, -162770690835200),(20, 6, -162770690835200),(19, 3, -81110845286747),(18, 1, -26944943561124),(17, 39, -115338832345245),(16, 11, -29847155348619),(15, 28, -792282770074164),(14, 6, -168562667087958),(13, 11, -311902456723719),(12, 3, -84288905906589),(11, 11, -311902456723719),(10, 3, -84288905906589),(9, 8, -227641316146700),(8, 2, -53325742135322),(7, 3, -84294963796677),(6, 1, -26664385540183),(5, 3, -84294963796677),(4, 1, -26664385540183),(3, 2, -55481946377213),(2, 1, -27383120287480),(1, 1, -26665395188531),(0, 1, -26665900012705)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,17,[1,2,3,4,7,9,10,11,13,14,15,16]⟩,⟨127,5,[1,2,3,4]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01165

namespace NOTTKernel.R01165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01165

namespace NOTTKernel.R01165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01165

namespace NOTTKernel.R01165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01165

namespace NOTTKernel.R01165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01165

namespace NOTTKernel.R01165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01165

namespace NOTTKernel.R01165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01165
