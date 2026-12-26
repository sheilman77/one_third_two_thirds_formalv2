import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004606922040,[],[[170243462461200000,0,3,4],[311080021756300000,0,4,5],[392909534431600000,0,5,6],[3886667381080000,7,3,4],[3109582671480000,7,4,5],[28966769180000000,4,5,6],[2689529817080000000,1,7],[5758652550000000,1,0],[5758652550000000,1,1],[5758652550000000,1,2],[5758652550000000,1,3],[5758652550000000,1,4],[5758652550000000,1,5],[5758652550000000,1,6]]⟩
def wire : List Int := (([8,7,-5110590130550,21,0,0,0,272984038490,0,0,1,1,0,272408173235,0,1,0,575865255,2,1,0,272408173235,0,1,0,575865255,3,2,1,271832307980,0,2,2,1151730510,1,1151730510,5,2,1,271832307980,0,1,1,1151730510,7,3,1,466236045745] ++ [0,2,5,-583211213295,3,-583211213295,15,4,1,1478132590,0,1,7,1859031652620,23,4,1,466079974151,0,1,7,1703058910988,31,5,1,1322060996,0,2,23,2323789565775,15,780357970,39,4,1,465862947875,0,1,7,3112292609043,47,5,1,1105034720,0,2,39,2323789565775]) ++ ([15,3112665706913,55,5,1,465706876281,0,2,39,1703214982582,23,1865489350,63,6,1,948963126,0,3,55,2788547478930,47,936429564,31,2238587220,79,5,1,269482151172,0,1,15,2589075251406,95,6,1,269326079578,0,2,79,936429564,31,2321071232824,111,6,1,269109053302,0,2] ++ ([79,3113038804783,47,-1608024111492,127,7,1,268952981708,0,3,111,1092501158,95,2611685090,63,-1876028130074,207,6,1,529169464,0,1,79,1613717890248,223,7,1,373097870,0,2,207,1092501158,95,1882670871956,239,7,1,156071594,0,2,207,3113411902653,111,1882670871956,255,8,1,0] ++ [0,3,239,1248572752,223,2984782960,127,2151623853664])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255],21,255,-5110590130550,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,272984038490,0,1556162703870,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨1,272408173235,0,1555586838615,[(0, 575865255)],[1,3,5,7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,272408173235,0,1555586838615,[(0, 575865255)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨3,271832307980,0,1554435108105,[(2, 1151730510),(1, 1151730510)],[3,7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,271832307980,0,1554435108105,[(1, 1151730510)],[5,7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,466236045745,0,2137646321400,[(5, -583211213295),(3, -583211213295)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1478132590,0,278614668780,[(7, 1859031652620)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,466079974151,0,2601623876585,[(7, 1703058910988)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1322060996,0,277834310810,[(23, 2323789565775),(15, 780357970)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,465862947875,0,2599684898991,[(7, 3112292609043)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1105034720,0,275895333216,[(39, 2323789565775),(15, 3112665706913)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,465706876281,0,3064143202520,[(39, 1703214982582),(23, 1865489350)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,948963126,0,275595723590,[(55, 2788547478930),(47, 936429564),(31, 2238587220)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,269482151172,0,1617795174366,[(15, 2589075251406)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,269326079578,0,1885655654916,[(79, 936429564),(31, 2321071232824)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,269109053302,0,1883919444708,[(79, 3113038804783),(47, -1608024111492)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,268952981708,0,2151623853664,[(111, 1092501158),(95, 2611685090),(63, -1876028130074)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨17,529169464,0,4077284118,[(79, 1613717890248)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,373097870,0,2984782960,[(207, 1092501158),(95, 1882670871956)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,156071594,0,1248572752,[(207, 3113411902653),(111, 1882670871956)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 1248572752),(223, 2984782960),(127, 2151623853664)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(20, 60, 45431493978720),(19, 12, 20423494021953),(18, 12, 11761443616713),(17, 3, 1109253138582),(16, 36, -64262702660394),(15, 9, -6970032672192),(14, 9, -6295124872947),(13, 3, -3731900532162),(12, 18, -17262376450155),(11, 6, -14591146512591),(10, 6, -2929103885427),(9, 3, -7739343417111),(8, 6, -16492461026421),(7, 3, -11967044511276),(6, 3, -11499126286380),(5, 3, -17076221244240),(4, 1, -5108862534785),(3, 2, -10217725069570),(2, 1, -5110014265295),(1, 1, -5110014265295),(0, 1, -5110590130550)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,99,[]⟩]
def batchB001 : List Choice := [⟨5,99,[]⟩]
def batchB002 : List Choice := [⟨7,56,[]⟩,⟨15,27,[14,18]⟩]
def batchB004 : List Choice := [⟨23,14,[]⟩,⟨31,9,[6]⟩,⟨39,0,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 189994411758107684024797761124545248423806681364906186379485457346769834818447620188952455913088632009327080186896313869704416422680844046564473039281070651660558798341953464405803105881366983748480736792193636567679597633236778619726432660537840364529229337403467370149418471079388471931707265554575856232656040714919067688141901178708851120964246889221231338183171202940561019108149128906134060079101235969641606066554386436818785752296339590764127478189315296499311095147049010726701073319286167463899208630285889793910587467594138402467964979337555697593172426772)] 9 19505870453148144401771411459)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 189994411758107684024797761124545248423806681364906186379485457346769834818447620188952455913088632009327080186896313869704416422680844046564473039281070651660558798341953464405803105881366983748480736792193636567679597633236778619726432660537840364529229337403467370149418471079388471931707265554575856232656040714919067688141901178708851120964246889221231338183171202940561019108149128906134060079101235969641606066554386436818785752296339590764127478189315296499311095147049010726701073319286167463899208630285889793910587467594138402467964979337555697593172426772)] 3 264353839)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 94997205879048932119271036332018959025326619892364243798698017761451274028811345430260032136402659650614977484225395682100566260037480403272482819783092122218442068806312483841935361801951377020577196101381953275178350357608431120217310260592917606066987581954881094115330410396314440929026077515351736020357231536492872656061672752043062291884421005792492760027993806407437395884193235355903918205560127473763670947047596891390370932084412190337438540602368625591952836847023842316614755515997608021843141935452357770321348530402023533001957975155209986181267177492)] 9 19505870453148144401771411461)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 94997205879048932119271036332018959025326619892364243798698017761451274028811345430260032136402659650614977484225395682100566260037480403272482819783092122218442068806312483841935361801951377020577196101381953275178350357608431120217310260592917606066987581954881094115330410396314440929026077515351736020357231536492872656061672752043062291884421005792492760027993806407437395884193235355903918205560127473763670947047596891390370932084412190337438540602368625591952836847023842316614755515997608021843141935452357770321348530402023533001957975155209986181267177492)] 3 264353839)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R10164

namespace NOTTKernel.R10164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10164
