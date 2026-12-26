import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,93],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012615559881,[],[[135778022799200000,0,1,2],[483138358081400000,0,3,4],[156412529180700000,4,1,2],[11496320894800000,4,3,4],[56762239863300000,4,5,6],[15657022367920000000,1,7],[15769449850000000,1,0],[15769449850000000,1,1],[15769449850000000,1,2],[15769449850000000,1,3],[15769449850000000,1,4],[15769449850000000,1,5],[15769449850000000,1,6]]⟩
def wire : List Int := (([8,6,-15905718016450,27,0,0,0,1690609172925,0,0,1,1,0,1811269870796,0,1,0,-120660697871,2,1,1,11038614890,0,1,0,1679570558035,3,2,1,131699312761,0,2,2,-241321395742,1,3359141116070,5,2,1,3268319217987,0,1,1,-1556318466390,7,3,1,1630071570573] ++ ([0,2,5,4914742942242,3,-4495116773436,9,2,1,1686360395252,0,1,1,249818951088,11,3,1,6789837217,0,2,9,5038711674105,3,374728426632,13,3,1,3143409742443,0,2,9,-3013367813581,5,374728426632,15,4,1,1505162095029,0,3,13,6552990589656,11,-5993489031248,7,499637902176,21,3] ++ [1,3414659070960,0,1,5,4392364021895,23,4,1,1776411423546,0,2,21,6552990589656,7,4246024168922,29,4,1,3289749595416,0,2,21,499637902176,13,-585359411892,31,5,1,1651501948002,0,3,29,8191238237070,23,624547377720,15,-731699264865,39,4,1,1019549316335,0,1,7,2442089016952,47,5])) ++ ([1,894639840791,0,2,39,624547377720,15,3052611271190,55,5,1,1165889169308,0,2,39,4099684315949,23,3052611271190,63,6,1,1040979693764,0,3,55,749456853264,47,-878039117838,31,3663133525428,85,4,1,3939381613988,0,1,21,-2098890172112,87,5,1,2301133966574,0,2,85,8191238237070,23,-2623612715140] ++ ([93,5,1,3814472138444,0,2,85,624547377720,29,-2623612715140,95,6,1,2176224491030,0,3,93,9829485884484,87,749456853264,31,-3148335258168,119,6,1,1690611712336,0,2,87,3663133525428,55,-3148335258168,127,7,1,1565702236792,0,3,119,874366328808,95,4273655779666,63,-3673057801196,221,6,1,2248769901652] ++ [0,1,93,9394213420752,223,7,1,610522254238,0,2,221,11467733531898,95,10959915657544,255,8,1,0,0,2,223,4884178033904,127,12525617894336])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,221,223,255],27,255,-15905718016450,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1690609172925,0,6846620804169,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,221,223,255]⟩] (HAppend.hAppend [⟨1,1811269870796,0,8767512757946,[(0, -120660697871)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,221,223,255]⟩] [⟨2,11038614890,0,5167050246134,[(0, 1679570558035)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,131699312761,0,5408371641876,[(2, -241321395742),(1, 3359141116070)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3268319217987,0,15955900312216,[(1, -1556318466390)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,221,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1630071570573,0,11041157369974,[(5, 4914742942242),(3, -4495116773436)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1686360395252,0,10072354889349,[(1, 249818951088)],[9,11,13,15,29,31,47,63,93,95,127,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6789837217,0,5033643215244,[(9, 5038711674105),(3, 374728426632)],[11,15,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3143409742443,0,17580122836148,[(9, -3013367813581),(5, 374728426632)],[13,15,29,31,47,63,93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1505162095029,0,11027132246492,[(13, 6552990589656),(11, -5993489031248),(7, 499637902176)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,3414659070960,0,19207618807250,[(5, 4392364021895)],[21,23,29,31,55,63,85,87,93,95,119,127,221,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1776411423546,0,12654628217594,[(21, 6552990589656),(7, 4246024168922)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3289749595416,0,20706931855638,[(21, 499637902176),(13, -585359411892)],[29,31,63,93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,1651501948002,0,12515693618568,[(29, 8191238237070),(23, 624547377720),(15, -731699264865)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1019549316335,0,8599068353022,[(7, 2442089016952)],[39,47,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,894639840791,0,7974520975302,[(39, 624547377720),(15, 3052611271190)],[47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1165889169308,0,9602016946404,[(39, 4099684315949),(23, 3052611271190)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1040979693764,0,8852560093140,[(55, 749456853264),(47, -878039117838),(31, 3663133525428)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨18,3939381613988,0,24784788781782,[(21, -2098890172112)],[85,87,93,95,119,127,221,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,2301133966574,0,16593550544712,[(85, 8191238237070),(23, -2623612715140)],[87,95,119,127,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3814472138444,0,25673579575932,[(85, 624547377720),(29, -2623612715140)],[93,95,127,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2176224491030,0,15844093691448,[(93, 9829485884484),(87, 749456853264),(31, -3148335258168)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,1690611712336,0,13399984223144,[(87, 3663133525428),(55, -3148335258168)],[119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1565702236792,0,12525617894336,[(119, 874366328808),(95, 4273655779666),(63, -3673057801196)],[127,255]⟩] (HAppend.hAppend (List.replicate 93 (default : Site)) [⟨24,2248769901652,0,16351911565802,[(93, 9394213420752)],[221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,610522254238,0,4884178033904,[(221, 11467733531898),(95, 10959915657544)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 4884178033904),(127, 12525617894336)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,221,223]⟩
def initial : Sparse.Cells := [(26, 97, 130185807939119),(25, 28, -59370911824167),(24, 4, -34817970826937),(23, 69, -811467899895210),(22, 12, -123656572889026),(21, 24, -333461850905878),(20, 4, -72394824509945),(19, 5, -60284600254561),(18, 1, -15289223330928),(17, 33, -346198703318518),(16, 7, -59649293454429),(15, 11, -140461555349031),(14, 3, -41466627186893),(13, 15, -196622625073108),(12, 3, -49859310411317),(11, 4, -42692164300143),(10, 1, -13190333158816),(9, 8, -125289460464818),(8, 2, -35997896330893),(7, 3, -37123097688272),(6, 1, -15776559763233),(5, 3, -48792894237749),(4, 1, -17582697180711),(3, 2, -27134706452408),(2, 1, -14226147458415),(1, 1, -16026378714321),(0, 1, -15905718016450)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,92,[]⟩]
def batchB001 : List Choice := [⟨3,46,[]⟩,⟨5,6,[]⟩,⟨7,12,[]⟩,⟨9,16,[]⟩]
def batchB005 : List Choice := [⟨11,14,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨221,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R03511

namespace NOTTKernel.R03511
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,93],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03511
