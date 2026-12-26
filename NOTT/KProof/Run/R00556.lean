import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012880452760,[],[[583251334664700000,0,2,3],[156572674481900000,0,4,5],[8865917386910000,7,2,3],[8285764311520000,7,5,6],[44329586934550000000,25,6,20,157],[18400646800000000,1,0],[18400646800000000,1,1],[18400646800000000,1,2],[18400646800000000,1,3],[18400646800000000,1,4],[18400646800000000,1,5],[18400646800000000,1,6]]⟩
def wire : List Int := (([7,4,-8926168828270,23,0,0,0,899472191449,0,0,1,1,1,1117994503421,0,1,0,-218522311972,2,1,1,897632126769,0,1,0,1840064680,3,2,1,1116154438741,0,2,2,-437044623944,1,3680129360,5,2,1,9200323399,0,1,1,2217588360044,7,3,1,7360258719] ++ [0,2,5,5520194040,3,3326382540066,9,2,1,2002746177432,0,1,1,4063009998625,11,3,1,2206848784715,0,2,9,-612307821849,3,2560430308725,13,3,1,893951997410,0,2,9,3326382540066,5,-2654255022033,15,4,1,1098054604693,0,3,13,-816410429132,11,4435176720088,7,-4362777383896,18,2]) ++ ([1,895792062089,0,1,2,3680129360,19,3,1,1114314374061,0,2,18,-655566935916,3,5520194040,23,4,1,5520194039,0,2,19,4435176720088,7,7360258720,27,4,1,2205008720035,0,2,19,1469735962751,11,7360258720,31,5,1,1096214540013,0,3,27,5543970900110,23,-5453471729870,15,9200323400] ++ ([47,5,1,61695436899,0,1,15,6747522583789,63,6,1,59855372219,0,2,47,11040388080,31,6218155006764,75,4,1,2146993412496,0,1,11,239421488876,79,5,1,1038199232474,0,2,75,5543970900110,15,299276861095,91,5,1,2145153347816,0,2,75,9200323400,27,299276861095,95,6] ++ [1,1036359167794,0,3,91,6652765080132,79,11040388080,31,359132233314,111,6,1,1840064680,0,2,79,7783881751583,47,359132233314,127,7,1,0,0,3,111,12880452760,95,7254514174558,63,418987605533])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,75,79,91,95,111,127],23,127,-8926168828270,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,899472191449,0,3195617383259,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,75,79,91,95,111,127]⟩] [⟨1,1117994503421,0,3414139695231,[(0, -218522311972)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend [⟨2,897632126769,0,4080369057269,[(0, 1840064680)],[2,3,7,11,15,18,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend [⟨3,1116154438741,0,4517413681213,[(2, -437044623944),(1, 3680129360)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,9200323399,0,1196551335187,[(1, 2217588360044)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,7360258719,0,1191031141147,[(5, 5520194040),(3, 3326382540066)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2002746177432,0,9156315046631,[(1, 4063009998625)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2206848784715,0,11081519655785,[(9, -612307821849),(3, 2560430308725)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,893951997410,0,5829932506565,[(9, 3326382540066),(5, -2654255022033)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1098054604693,0,6646342935697,[(13, -816410429132),(11, 4435176720088),(7, -4362777383896)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,895792062089,0,4963280666599,[(2, 3680129360)],[18,19,23,27,31,63,91,95,127]⟩] (HAppend.hAppend [⟨11,1114314374061,0,5618847602515,[(18, -655566935916),(3, 5520194040)],[19,23,27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5520194039,0,1183670882427,[(19, 4435176720088),(7, 7360258720)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2205008720035,0,12181113512407,[(19, 1469735962751),(11, 7360258720)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1096214540013,0,6637142612297,[(27, 5543970900110),(23, -5453471729870),(15, 9200323400)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,61695436899,0,372012686074,[(15, 6747522583789)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,59855372219,0,418987605533,[(47, 11040388080),(31, 6218155006764)],[63,127]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2146993412496,0,12809525462748,[(11, 239421488876)],[75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,1038199232474,0,7265554562638,[(75, 5543970900110),(15, 299276861095)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,2145153347816,0,13907279254690,[(75, 9200323400),(27, 299276861095)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,1036359167794,0,7254514174558,[(91, 6652765080132),(79, 11040388080),(31, 359132233314)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1840064680,0,12880452760,[(79, 7783881751583),(47, 359132233314)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 12880452760),(95, 7254514174558),(63, 418987605533)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,75,79,91,95,111]⟩
def initial : Sparse.Cells := [(22, 87, 177528817116752),(21, 19, 41946829310835),(20, 40, -168202240238950),(19, 9, -59245769801535),(18, 11, -49930114591058),(17, 3, -18357248277804),(16, 28, 1627279505183),(15, 8, 3381186767968),(14, 20, -126205330502705),(13, 6, -42711783660501),(12, 6, -33511150548500),(11, 3, -28067559580482),(10, 1, -8920648634230),(9, 8, -50598993902344),(8, 2, -11336656403782),(7, 3, -19075512744432),(6, 1, -5081681141617),(5, 3, -18771201904442),(4, 1, -6927102780198),(3, 2, -18502384398416),(2, 1, -8924328763590),(1, 1, -9144691140242),(0, 1, -8926168828270)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,31,[]⟩]
def batchB002 : List Choice := [⟨3,14,[]⟩]
def hB003P00000_1 : List Nat := [1,2,3,21,22,23,34,37,38,39,43,44,45,46,48,53,56,57,58,62,63,64,68,71,72,73,74,78,79,80,82,83,91,92,95]
def hB003P00000_2 : List Nat := [98,99,103,104,108,114,115]
def batchB003 : List Choice := [⟨5,119,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨7,12,[9]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,8,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 12, 9663818646480868549688503940045955802576304323738167435826217212279535062818924368381200134274820462266977192502741101048434466232389818406151303498360607214408922956612423387357281395676819717505267080610915577413189325084430888056468435426426277164482428648942622077492076114421847674182591743362836163042726121133852423193651576569042605577510408656971929137249732930740943037598230767713577729688772630)] 8 9523759934648518916978693)]
theorem rootB003 : Sparse.beginGate view 5 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 5, 4645009232371652588290740654607818858707641605897063567451170470993437226096851625850083019454023871182601276280325467042462350558722009371512174023521000816485243476512790)] 2 129055),(Sparse.frame 126 [(4503599627370496, 10, 174079962974422252478984307405955665825430083586799288853740519353067076275614835791172042448866649903413503113433808096208259469116002391011771569290147067881490609526796688534794124037052031472795655593382963348451686771388734386804809552375406583584133084153086338202645222865031101479513989156261257006198825814754945767115962408513566437398)] 3 264337439),(Sparse.frame 127 [(2251799813685248, 12, 9663818646480868549688503940045955802576304323738167435826217212279535062818924368381200134274820462266977192502741101048434466232389818406151303498360607214408922956612423387357281395676819717505267080610915577413189325084430888056468435426426277164482428648942622077492076114421847674182591743362836163042726121133852423193651576569042605577510408656971929137249732930740943037598230767713577729688772630)] 6 2270641311323289613)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  Sparse.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 119 :=
  Sparse.segment view sB003P00000_1 96 hB003P00000_2 [] 23 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB004))
end NOTTKernel.R00556

namespace NOTTKernel.R00556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00556
