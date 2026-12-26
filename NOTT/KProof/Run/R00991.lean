import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,7],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005750553392,[],[[611166434775500000,0,1,2],[173725660826100000,0,5,6],[72541149808000000,4,1,2],[7002560478240000,7,6,7],[36270574904000000000,25,7,20,173],[7188191740000000,1,0],[7188191740000000,1,1],[7188191740000000,1,2],[7188191740000000,1,3],[7188191740000000,1,4],[7188191740000000,1,5],[7188191740000000,1,6],[7188191740000000,1,7]]⟩
def wire : List Int := (([8,4,-8266426465600,30,0,0,0,783972008530,0,0,1,1,1,836063146417,0,1,0,-52091137887,2,1,1,5031734216,0,1,0,778940274314,3,2,1,57122872103,0,2,2,-104182275774,1,1557880548628,5,2,1,1507945868263,0,1,1,4767898904063,7,3,1,903054234636] ++ ([0,2,5,1814674900881,3,-2537794087599,9,2,1,835344327243,0,1,1,1437638348,11,3,1,56404052929,0,2,9,2336820822942,3,2156457522,13,3,1,1507227049089,0,2,9,4096016182217,5,2156457522,15,4,1,902335415462,0,3,13,2419566534508,11,-3383725450132,7,2875276696,23,4] ++ [1,902335415462,0,1,7,2875276696,31,5,1,901616596288,0,2,23,3594095870,15,3594095870,37,3,1,1507227049089,0,1,5,2156457522,39,4,1,902335415462,0,2,37,2419566534508,7,2875276696,45,4,1,1506508229915,0,2,37,2875276696,13,2875276696,47,5,1,901616596288])) ++ (([0,3,45,3024458168135,39,3594095870,15,3594095870,55,5,1,901616596288,0,2,39,3594095870,23,3594095870,63,6,1,900897777114,0,3,55,4312915044,47,4312915044,31,4312915044,95,6,1,26593088604,0,1,31,6987397654365,127,7,1,25874269430,0,2,95,5031734218,63,6125164553788] ++ [135,4,1,877179965206,0,1,7,103497077720,143,5,1,876461146032,0,2,135,3594095870,15,129371347150,151,5,1,876461146032,0,2,135,3594095870,23,129371347150,159,6,1,875742326858,0,3,151,4312915044,143,4312915044,31,155245616580,167,5,1,876461146032,0,2,135,3594095870]) ++ ([39,129371347150,175,6,1,875742326858,0,3,167,4312915044,143,4312915044,47,155245616580,183,6,1,875742326858,0,3,167,4312915044,151,4312915044,55,155245616580,191,7,1,875023507684,0,4,183,5031734218,175,5031734218,159,5031734218,63,181119886010,223,7,1,718819174,0,2,159,7862421162049] ++ [95,181119886010,255,8,1,0,0,3,223,5750553392,191,7000188061472,127,206994155440])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255],30,255,-8266426465600,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,783972008530,0,3633254726072,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,836063146417,0,4516377276160,[(0, -52091137887)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] [⟨2,5031734216,0,2854314451758,[(0, 778940274314)],[2,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,57122872103,0,2958496727532,[(2, -104182275774),(1, 1557880548628)],[3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1507945868263,0,8157615897719,[(1, 4767898904063)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,903054234636,0,6342940996838,[(5, 1814674900881),(3, -2537794087599)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,835344327243,0,5293161092952,[(1, 1437638348)],[9,11,13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,56404052929,0,2956340270010,[(9, 2336820822942),(3, 2156457522)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1507227049089,0,8759632254650,[(9, 4096016182217),(5, 2156457522)],[13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,902335415462,0,6340065720142,[(13, 2419566534508),(11, -3383725450132),(7, 2875276696)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,902335415462,0,6340065720142,[(7, 2875276696)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,901616596288,0,6336471624272,[(23, 3594095870),(15, 3594095870)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1507227049089,0,8759632254650,[(5, 2156457522)],[37,39,45,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,902335415462,0,6340065720142,[(37, 2419566534508),(7, 2875276696)],[39,47,55,63,127,167,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,1506508229915,0,9360929792407,[(37, 2875276696),(13, 2875276696)],[45,47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,901616596288,0,6336471624272,[(45, 3024458168135),(39, 3594095870),(15, 3594095870)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,901616596288,0,6336471624272,[(39, 3594095870),(23, 3594095870)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,900897777114,0,6332158709228,[(55, 4312915044),(47, 4312915044),(31, 4312915044)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,26593088604,0,186870439402,[(31, 6987397654365)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,25874269430,0,206994155440,[(95, 5031734218),(63, 6125164553788)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,877179965206,0,7013126806604,[(7, 103497077720)],[135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,876461146032,0,7009532710734,[(135, 3594095870),(15, 129371347150)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,876461146032,0,7009532710734,[(135, 3594095870),(23, 129371347150)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,875742326858,0,7005219795690,[(151, 4312915044),(143, 4312915044),(31, 155245616580)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,876461146032,0,7009532710734,[(135, 3594095870),(39, 129371347150)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,875742326858,0,7005219795690,[(167, 4312915044),(143, 4312915044),(47, 155245616580)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,875742326858,0,7005219795690,[(167, 4312915044),(151, 4312915044),(55, 155245616580)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,875023507684,0,7000188061472,[(183, 5031734218),(175, 5031734218),(159, 5031734218),(63, 181119886010)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,718819174,0,5750553392,[(159, 7862421162049),(95, 181119886010)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 5750553392),(191, 7000188061472),(127, 206994155440)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(29, 197, 144564449979215),(28, 39, 33438800638375),(27, 114, -701599705927730),(26, 20, -126490220714084),(25, 33, -193617494033909),(24, 7, -42609185959256),(23, 28, -189881975511272),(22, 6, -41609661599012),(21, 11, -74372625918538),(20, 3, -20853346262500),(19, 44, 5371901839114),(18, 11, 1180664866165),(17, 33, -197994542378453),(16, 7, -43414160367448),(15, 15, -79041998875607),(14, 3, -11309362436638),(13, 4, -22284107372966),(12, 1, -3548462241902),(11, 11, -75680709331850),(10, 3, -21155211665572),(9, 8, -54565032720848),(8, 2, -7769526024824),(7, 3, -20328251749072),(6, 1, -8317079965139),(5, 3, -21163837495660),(4, 1, -3550618699424),(3, 2, -14352305521919),(2, 1, -7487486191286),(1, 1, -8318517603487),(0, 1, -8266426465600)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,71,[1,41]⟩]
def batchB002 : List Choice := [⟨3,16,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00991

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00991

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00991

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00991

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00991

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00991

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00991

namespace NOTTKernel.R00991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,7],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00991
