import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001985707281,[],[[780680958385900000,0,0,1],[192080706179100000,0,5,6],[13619167717550000000,25,7,20,173],[2482134100000000,1,0],[2482134100000000,1,1],[2482134100000000,1,2],[2482134100000000,1,3],[2482134100000000,1,4],[2482134100000000,1,5],[2482134100000000,1,6],[2482134100000000,1,7]]⟩
def wire : List Int := (([8,1,-5613857944453,18,0,0,0,274369061631,0,0,1,1,1,274120848221,0,1,0,248213410,2,1,1,274120848221,0,1,0,7807057797269,3,2,1,273872634811,0,2,2,496426820,1,496426820,5,2,1,273872634811,0,1,1,496426820,7,3,1,273624421401] ++ [0,2,5,744640230,3,744640230,11,3,1,273624421401,0,1,3,744640230,15,4,1,273376207991,0,2,11,992853640,7,992853640,21,3,1,273624421401,0,1,5,744640230,23,4,1,273376207991,0,2,21,992853640,7,992853640,31,5,1,273127994581,0,2]) ++ ([23,1241067050,15,1241067050,43,4,1,273376207991,0,1,11,992853640,47,5,1,273127994581,0,2,43,1241067050,15,1241067050,63,6,1,272879781171,0,2,47,1489280460,31,1489280460,95,6,1,272879781171,0,1,31,1922296342251,127,7,1,272631567761,0,2,95,1737493870] ++ [63,1737493870,223,7,1,248213410,0,1,95,1908420974327,255,8,1,0,0,2,223,1985707280,127,2181052542088]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,223,255],18,255,-5613857944453,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,274369061631,0,2188002517568,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,223,255]⟩] [⟨1,274120848221,0,2187754304158,[(0, 248213410)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,274120848221,0,2187754304158,[(0, 7807057797269)],[2,3,7,11,15,23,31,43,47,63,95,127,223,255]⟩] [⟨3,273872634811,0,2187257877338,[(2, 496426820),(1, 496426820)],[3,7,11,15,23,31,43,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,273872634811,0,2187257877338,[(1, 496426820)],[5,7,15,21,23,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,273624421401,0,2186513237108,[(5, 744640230),(3, 744640230)],[7,15,23,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,273624421401,0,2186513237108,[(3, 744640230)],[11,15,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,273376207991,0,2185520383468,[(11, 992853640),(7, 992853640)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,273624421401,0,2186513237108,[(5, 744640230)],[21,23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,273376207991,0,2185520383468,[(21, 992853640),(7, 992853640)],[23,31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,273127994581,0,2184279316418,[(23, 1241067050),(15, 1241067050)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,273376207991,0,2185520383468,[(11, 992853640)],[43,47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,273127994581,0,2184279316418,[(43, 1241067050),(15, 1241067050)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,272879781171,0,2182790035958,[(47, 1489280460),(31, 1489280460)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,272879781171,0,1910406681607,[(31, 1922296342251)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,272631567761,0,2181052542088,[(95, 1737493870),(63, 1737493870)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,248213410,0,1985707280,[(95, 1908420974327)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 1985707280),(127, 2181052542088)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(17, 34, 9325707415297),(16, 9, 7405671911052),(15, 25, -52624149413475),(14, 9, -9770116857891),(13, 16, -42897469902334),(12, 7, -15850514451544),(11, 2, -3415942036847),(10, 9, -27070783938150),(9, 4, -14638693657553),(8, 1, -5612368663993),(7, 5, -12443259884047),(6, 2, -3417927744127),(5, 3, -9030296408120),(4, 1, -5613113304223),(3, 2, -3419417024587),(2, 1, 2193199852816),(1, 1, -5613609731043),(0, 1, -5613857944453)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,143,[]⟩]
def batchB001 : List Choice := [⟨2,4,[]⟩,⟨3,9,[]⟩,⟨5,60,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩]
def batchB007 : List Choice := [⟨21,13,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 40392636224368298009566245252268025916735061794719891537483470558754179204412898630440416803827116508665267656660616081536777798595787255413938342507381125395101751400944019647755464074941031018533431107444874381853881560026320543715250037958294929788158219332173581005115146671507847836612739442647309884779489482099169589166733683693784734091383012114132506793207031485685337859933435105996899495802792432960248120401843249293267328073979916927823072509893142974922466907897481976413208496247210703516286324939117901068552104853521)] 12 167543764221072601633707272016739964929)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 8, 328380237133959435197920118095867113532175529112745626896079587419021789765133865631770409258473726614971902261451152992204165762792521673177525095438751333809938859908521361125325467211814088545681089529194229800680379570367613482780708194495249153090577507222838321169)] 1 63),(Sparse.frame 126 [(2251799813685248, 12, 765161258510204293099311599541661113122633577537027671230487134481297088680396731256726906078318703552149230182064174547259152275536199802819683426779992545079820108485209260370787147463357776910110968922516909056644038170303677925223781312625707159169497871509762657066157124355208117897079681689702221070537791430693640664444998254369670859873809072015832508628333682026782506151008698269650530660818961)] 5 1108711577794581),(Sparse.frame 127 [(1125899906842624, 16, 40392636224368298009566245252268025916735061794719891537483470558754179204412898630440416803827116508665267656660616081536777798595787255413938342507381125395101751400944019647755464074941031018533431107444874381853881560026320543715250037958294929788158219332173581005115146671507847836612739442647309884779489482099169589166733683693784734091383012114132506793207031485685337859933435105996899495802792432960248120401843249293267328073979916927823072509893142974922466907897481976413208496247210703516286324939117901068552104853521)] 9 19504661231892253462423951367)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 143 :=
  Sparse.segment view sB000P00000_1 96 [] [] 47 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R07075

namespace NOTTKernel.R07075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07075
