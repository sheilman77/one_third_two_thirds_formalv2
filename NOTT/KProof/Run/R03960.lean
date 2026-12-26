import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003488258937,[],[[80344320426700000,0,3,4],[483206194639500000,0,4,5],[413301741451500000,0,5,6],[2319134671910000000,1,7],[4360323670000000,1,0],[4360323670000000,1,1],[4360323670000000,1,2],[4360323670000000,1,3],[4360323670000000,1,4],[4360323670000000,1,5],[4360323670000000,1,6]]⟩
def wire : List Int := (([8,2,-5446825977321,27,0,0,0,234965693760,0,0,1,1,0,234529661393,0,1,0,436032367,2,1,1,234529661393,0,1,0,436032367,3,2,1,234093629026,0,2,2,872064734,1,872064734,5,2,1,234093629026,0,1,1,872064734,7,3,1,233657596659] ++ ([0,2,5,1308097101,3,1308097101,9,2,1,234093629026,0,1,1,872064734,11,3,1,233657596659,0,2,9,1308097101,3,1308097101,13,3,1,233657596659,0,2,9,1308097101,5,1308097101,15,4,1,233221564292,0,3,13,1744129468,11,1744129468,7,1744129468,23,4] ++ [1,233221564292,0,1,7,805187333735,31,5,1,232785531925,0,2,23,2180161835,15,2180161835,34,2,1,234093629026,0,1,2,4832934011129,35,3,1,233657596659,0,2,34,1308097101,3,4833370043496,39,4,1,233221564292,0,2,35,1744129468,7,4833806075863,43,4,1,233221564292])) ++ ([0,2,35,1744129468,11,4833806075863,47,5,1,232785531925,0,3,43,2180161835,39,2180161835,15,4834242108230,55,5,1,232785531925,0,2,39,805623366102,23,2180161835,63,6,1,232349499558,0,3,55,2616194202,47,2616194202,31,2616194202,87,5,1,232785531925,0,1,23,4135197576350] ++ ([95,6,1,232349499558,0,2,87,2616194202,31,4135633608717,119,6,1,232349499558,0,2,87,2616194202,55,2616194202,127,7,1,231913467191,0,3,119,3052226569,95,3052226569,63,3052226569,215,6,1,872064734,0,1,87,1391480803146,223,7,1,436032367,0,2,215,3052226569] ++ [95,1623394270337,247,7,1,436032367,0,2,215,3052226569,119,1623394270337,255,8,1,0,0,3,247,3488258936,223,3488258936,127,1855307737528])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,215,223,247,255],27,255,-5446825977321,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,234965693760,0,1867516643804,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,234529661393,0,1867080611437,[(0, 436032367)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩] [⟨2,234529661393,0,1867080611437,[(0, 436032367)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,234093629026,0,1866208546703,[(2, 872064734),(1, 872064734)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,234093629026,0,1866208546703,[(1, 872064734)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,233657596659,0,1864900449602,[(5, 1308097101),(3, 1308097101)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,234093629026,0,1866208546703,[(1, 872064734)],[9,11,13,15,31,43,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,233657596659,0,1864900449602,[(9, 1308097101),(3, 1308097101)],[11,15,31,43,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,233657596659,0,1864900449602,[(9, 1308097101),(5, 1308097101)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,233221564292,0,1863156320134,[(13, 1744129468),(11, 1744129468),(7, 1744129468)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,233221564292,0,1631678885310,[(7, 805187333735)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,232785531925,0,1860976158299,[(23, 2180161835),(15, 2180161835)],[31,63,95,127,223,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,234093629026,0,1866208546703,[(2, 4832934011129)],[34,35,39,43,47,55,63,119,127,247,255]⟩] (HAppend.hAppend [⟨13,233657596659,0,1864900449602,[(34, 1308097101),(3, 4833370043496)],[35,39,43,47,55,63,119,127,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,233221564292,0,1863156320134,[(35, 1744129468),(7, 4833806075863)],[39,47,55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,233221564292,0,1863156320134,[(35, 1744129468),(11, 4833806075863)],[43,47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,232785531925,0,1860976158299,[(43, 2180161835),(39, 2180161835),(15, 4834242108230)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,232785531925,0,1629498723475,[(39, 805623366102),(23, 2180161835)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,232349499558,0,1858359964097,[(55, 2616194202),(47, 2616194202),(31, 2616194202)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,232785531925,0,1398021288651,[(23, 4135197576350)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,232349499558,0,1626882529273,[(87, 2616194202),(31, 4135633608717)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,232349499558,0,1626882529273,[(87, 2616194202),(55, 2616194202)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,231913467191,0,1855307737528,[(119, 3052226569),(95, 3052226569),(63, 3052226569)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,872064734,0,6540485505,[(87, 1391480803146)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,436032367,0,3488258936,[(215, 3052226569),(95, 1623394270337)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,436032367,0,3488258936,[(215, 3052226569),(119, 1623394270337)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(247, 3488258936),(223, 3488258936),(127, 1855307737528)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(26, 98, 32756526366050),(25, 15, 7933566515838),(24, 17, 11955177116977),(23, 3, 2662967790336),(22, 66, -109694152229565),(21, 12, -14219289198249),(20, 14, -13444467137784),(19, 3, -1511474619102),(18, 40, -82231842847086),(17, 9, -12739208909571),(16, 20, -12164470908420),(15, 6, -3662422243536),(14, 6, -3662422243536),(13, 3, -1836443510172),(12, 1, -613455933825),(11, 11, -57432810797175),(10, 3, -13917067348152),(9, 8, -43539725229208),(8, 2, -10888419566238),(7, 3, -16332629349357),(6, 1, -5445517880220),(5, 3, -16332629349357),(4, 1, -5445517880220),(3, 2, -10891035760440),(2, 1, -5446389944954),(1, 1, -5446389944954),(0, 1, -5446825977321)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,140,[]⟩]
def batchB001 : List Choice := [⟨3,69,[]⟩]
def batchB002 : List Choice := [⟨5,77,[]⟩]
def batchB003 : List Choice := [⟨7,34,[]⟩,⟨9,56,[]⟩]
def batchB005 : List Choice := [⟨11,22,[]⟩,⟨13,25,[]⟩,⟨15,10,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 22, 12071809927729594540332021565555977760162095841169484030349949633100068562630289592924787179931893840150688796043220028010667580300894832912403082846825912977229966549484831588591260546050547667525467933557005851757082608809990961791521751412831993338310849797080849746492731957062144026567112425845672973732357598833759098977489388316247431979239893038556755965941841157025688280466693982818298853392782973994067117688580955153615805727494727031648563115901734513500530899684182421613811635193701915001235740096867152335708190308261698655139117507601041128225817206493655410683912204632142929739494478644363529907474031225107944367576268483495956969483302153415125058187231530883191348526913964995026410625782485366579098846644305946)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 20, 72940896584994141332173861444521267765656335331511764335021340414563996493751007612804608452097083441440863283372288844741187076466411179081182569612600898446157823407825261304273332243879753494622147547544613471678672866574939524384984740361782492051504403078807612418129272010070717852544028113787393409207727437457327783465681729318089549650855256405503093607625919069084228519097622129617968982022436285471797621168790196316718216231206309624440436970002021713210947007080205688183131431528859818280204072060830252184423449563120835415043960226983331990243270395022365936138829947196464881836295354815920224291038258977370521755603048197760376278788361116233567221683145053765023711258)] 1 31),(Sparse.frame 127 [(1125899906842624, 22, 12071809927729594540332021565555977760162095841169484030349949633100068562630289592924787179931893840150688796043220028010667580300894832912403082846825912977229966549484831588591260546050547667525467933557005851757082608809990961791521751412831993338310849797080849746492731957062144026567112425845672973732357598833759098977489388316247431979239893038556755965941841157025688280466693982818298853392782973994067117688580955153615805727494727031648563115901734513500530899684182421613811635193701915001235740096867152335708190308261698655139117507601041128225817206493655410683912204632142929739494478644363529907474031225107944367576268483495956969483302153415125058187231530883191348526913964995026410625782485366579098846644305946)] 5 545555398809607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 140 :=
  Sparse.segment view sB000P00000_1 96 [] [] 44 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R03960

namespace NOTTKernel.R03960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03960
