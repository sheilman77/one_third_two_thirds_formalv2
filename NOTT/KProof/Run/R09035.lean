import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037236084094,[],[[26741425137470000,7,5,6],[306543774333500000,4,6,7],[710299108747000000000,5,4,7],[23592759772650000000,1,8],[1194981999584000000000,5,7,8],[41373426770000000,1,0],[41373426770000000,1,1],[41373426770000000,1,2],[41373426770000000,1,3],[41373426770000000,1,4],[41373426770000000,1,5],[41373426770000000,1,6],[41373426770000000,1,7]]⟩
def wire : List Int := (([9,7,-22553018442363,31,0,0,0,2392374718678,0,0,1,1,0,2388237376001,0,1,0,4137342677,2,1,0,2388237376001,0,1,0,4137342677,3,2,1,2384100033324,0,2,2,8274685354,1,8274685354,5,2,1,3982221131578,0,1,1,-3187967511154,7,3,1,3978083788901] ++ ([0,2,5,12412028031,3,-4781951266731,11,3,1,2379962690647,0,1,3,12412028031,15,4,1,3973946446224,0,2,11,-6375935022308,7,16549370708,21,3,1,2557485571407,0,1,5,4274206680513,23,4,1,3971494096029,0,2,21,-5656034098488,7,26358771488,31,5,1,3967356753352,0,2] ++ [23,20686713385,15,32948464360,47,5,1,631008468009,0,1,15,16714689891075,63,6,1,624418775137,0,2,47,39538157232,31,20057627869290,69,3,1,3363624691599,0,1,5,1855789319937,71,4,1,3359487348922,0,2,69,16549370708,7,2474385759916,79,5,1,3355350006245,0,2,71,20686713385])) ++ (([15,3092982199895,85,4,1,1938889131428,0,2,69,5698942240684,21,2474385759916,87,5,1,3352897656050,0,3,85,-7070042623110,71,32948464360,23,3092982199895,95,6,1,3348760313373,0,3,87,24824056062,79,39538157232,31,3711578639874,111,6,1,12412028030,0,2,79,20057627869290,47,3711578639874,127,7] ++ [1,5822335158,0,3,111,46127850104,95,23400565847505,63,4330175079853,151,5,1,5129965738552,0,1,23,-5792358212615,159,6,1,5125828395875,0,2,151,24824056062,31,-6950829855138,191,7,1,1782890417660,0,2,159,23400565847505,63,-8109301497661,215,6,1,4511369298573,0,2,151,3711578639874,87,-6950829855138]) ++ ([223,7,1,4507231955896,0,3,215,28961398739,159,4330175079853,95,-8109301497661,255,8,1,1164293977681,0,3,223,26743503825720,191,4948771519832,127,-9267773140184,415,7,1,3961534418194,0,1,159,8150057843767,447,8,1,618596439979,0,2,415,26743503825720,191,9314351821448,479,8,1,3342937978215,0,2] ++ [415,4948771519832,223,9314351821448,511,9,1,0,0,3,479,30086441803935,447,5567367959811,255,10478645799129])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,415,447,479,511],31,511,-22553018442363,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2392374718678,0,15332158073752,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2388237376001,0,15328020731075,[(0, 4137342677)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩] [⟨2,2388237376001,0,15328020731075,[(0, 4137342677)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2384100033324,0,15319746045721,[(2, 8274685354),(1, 8274685354)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3982221131578,0,21712230438737,[(1, -3187967511154)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3978083788901,0,21699818410706,[(5, 12412028031),(3, -4781951266731)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2379962690647,0,15307334017690,[(3, 12412028031)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3973946446224,0,21683269039998,[(11, -6375935022308),(7, 16549370708)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2557485571407,0,19963328222985,[(5, 4274206680513)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3971494096029,0,25619362321473,[(21, -5656034098488),(7, 26358771488)],[23,31,63,87,95,127,151,159,191,215,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3967356753352,0,25598675608088,[(23, 20686713385),(15, 32948464360)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,631008468009,0,4968579148923,[(15, 16714689891075)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,624418775137,0,5541047738798,[(47, 39538157232),(31, 20057627869290)],[63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,3363624691599,0,21351864462432,[(5, 1855789319937)],[69,71,79,85,87,95,111,127,215,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3359487348922,0,21335315091724,[(69, 16549370708),(7, 2474385759916)],[71,79,87,95,111,127,215,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,3355350006245,0,21314628378339,[(71, 20686713385),(15, 3092982199895)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1938889131428,0,17566219939402,[(69, 5698942240684),(21, 2474385759916)],[85,87,95,127,215,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3352897656050,0,24636262562512,[(85, -7070042623110),(71, 32948464360),(23, 3092982199895)],[87,95,127,215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3348760313373,0,24611438506450,[(87, 24824056062),(79, 39538157232),(31, 3711578639874)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,12412028030,0,1257000509049,[(79, 20057627869290),(47, 3711578639874)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5822335158,0,1210872658945,[(111, 46127850104),(95, 23400565847505),(63, 4330175079853)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5129965738552,0,38307109684826,[(23, -5792358212615)],[151,159,191,215,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,5125828395875,0,38282285628764,[(151, 24824056062),(31, -6950829855138)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1782890417660,0,14881719781259,[(159, 23400565847505),(63, -8109301497661)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,4511369298573,0,37251111023588,[(151, 3711578639874),(87, -6950829855138)],[215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4507231955896,0,37222149624849,[(215, 28961398739),(159, 4330175079853),(95, -8109301497661)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1164293977681,0,10478645799129,[(223, 26743503825720),(191, 4948771519832),(127, -9267773140184)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨27,3961534418194,0,32310871785531,[(159, 8150057843767)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,618596439979,0,5567367959811,[(415, 26743503825720),(191, 9314351821448)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3342937978215,0,30086441803935,[(415, 4948771519832),(223, 9314351821448)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 30086441803935),(447, 5567367959811),(255, 10478645799129)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(30, 246, 1005083414924372),(29, 68, -1466408834031499),(28, 40, -100000425017551),(27, 13, -332375830146744),(26, 138, -1143133207366400),(25, 55, -1710656383822211),(24, 14, -428267360556128),(23, 27, -366777643784263),(22, 13, -438326582115715),(21, 4, -130578584509746),(20, 56, -151213425359686),(19, 14, -74869578554070),(18, 28, -673699734836295),(17, 10, -243026792054498),(16, 2, -37170373220630),(15, 9, -219391409382396),(14, 4, -96810904585382),(13, 1, -23881059290903),(12, 14, -119128196718859),(11, 5, -54554713194654),(10, 9, -245289825133975),(9, 4, -107409151659286),(8, 1, -21462641930327),(7, 5, -138128162650029),(6, 2, -45056388772602),(5, 3, -80369551944935),(4, 1, -25736848610840),(3, 2, -45081212828664),(2, 1, -22548881099686),(1, 1, -22548881099686),(0, 1, -22553018442363)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,16,[]⟩,⟨7,17,[]⟩,⟨11,21,[]⟩]
def batchB004 : List Choice := [⟨15,20,[]⟩,⟨21,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨69,6,[]⟩,⟨71,5,[]⟩,⟨79,4,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09035

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09035

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09035

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09035

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09035

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09035

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09035

namespace NOTTKernel.R09035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09035
