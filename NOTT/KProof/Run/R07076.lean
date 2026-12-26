import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000896024376,[],[[762910100109000000,0,0,1],[210922787194000000,0,5,6],[13083556348500000000,25,7,20,173],[1120030470000000,1,0],[1120030470000000,1,1],[1120030470000000,1,2],[1120030470000000,1,3],[1120030470000000,1,4],[1120030470000000,1,5],[1120030470000000,1,6],[1120030470000000,1,7]]⟩
def wire : List Int := (([8,1,-5518386306065,17,0,0,0,262567151346,0,0,1,1,1,262455148299,0,1,0,112003047,2,1,1,262455148299,0,1,0,7629213004137,3,2,1,262343145252,0,2,2,224006094,1,224006094,5,2,1,262343145252,0,1,1,224006094,7,3,1,262231142205] ++ [0,2,5,336009141,3,336009141,11,3,1,262231142205,0,1,3,336009141,15,4,1,262119139158,0,2,11,448012188,7,448012188,21,3,1,262231142205,0,1,5,336009141,23,4,1,262119139158,0,2,21,448012188,7,448012188,31,5,1,262007136111,0,2]) ++ ([23,560015235,15,560015235,43,4,1,262119139158,0,1,11,448012188,47,5,1,262007136111,0,2,43,560015235,15,560015235,63,6,1,261895133064,0,2,47,672018282,31,672018282,95,6,1,261895133064,0,1,31,2109899890222,127,7,1,261783130017,0,2,95,784021329] ++ [63,784021329,255,8,1,0,0,1,127,2094265040136]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255],17,255,-5518386306065,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,262567151346,0,2097401125452,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255]⟩] (HAppend.hAppend [⟨1,262455148299,0,2097289122405,[(0, 112003047)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,255]⟩] [⟨2,262455148299,0,2097289122405,[(0, 7629213004137)],[2,3,7,11,15,23,31,43,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,262343145252,0,2097065116311,[(2, 224006094),(1, 224006094)],[3,7,11,15,23,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,262343145252,0,2097065116311,[(1, 224006094)],[5,7,15,21,23,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,262231142205,0,2096729107170,[(5, 336009141),(3, 336009141)],[7,15,23,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,262231142205,0,2096729107170,[(3, 336009141)],[11,15,31,43,47,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,262119139158,0,2096281094982,[(11, 448012188),(7, 448012188)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,262231142205,0,2096729107170,[(5, 336009141)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,262119139158,0,2096281094982,[(21, 448012188),(7, 448012188)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,262007136111,0,2095721079747,[(23, 560015235),(15, 560015235)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,262119139158,0,2096281094982,[(11, 448012188)],[43,47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,262007136111,0,2095721079747,[(43, 560015235),(15, 560015235)],[47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,261895133064,0,2095049061465,[(47, 672018282),(31, 672018282)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,261895133064,0,2095049061465,[(31, 2109899890222)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,261783130017,0,2094265040136,[(95, 784021329),(63, 784021329)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 2094265040136)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127]⟩
def initial : Sparse.Cells := [(16, 25, 2120330341945),(15, 25, -50236295661455),(14, 9, -7773954327972),(13, 16, -42481941866708),(12, 7, -15729640819250),(11, 2, -3405431550100),(10, 9, -26763053339970),(9, 4, -14439964101290),(8, 1, -5517714287783),(7, 5, -12328129375795),(6, 2, -3406327574476),(5, 3, -8924041862259),(4, 1, -5518050296924),(3, 2, -3406999592758),(2, 1, 2110826698072),(1, 1, -5518274303018),(0, 1, -5518386306065)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,164,[]⟩]
def batchB001 : List Choice := [⟨2,4,[]⟩,⟨3,9,[]⟩,⟨5,67,[]⟩,⟨7,12,[]⟩]
def batchB005 : List Choice := [⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,20,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 15314873233269216261702096929854927314707762245643311720738793636685672985967983182020433076649414575482099524456248241219108808018890481467862664071825164599361494855174671426555895472959461990747920694621502838269824654446904100961302461832352140071797527448828122371498223521994155615663210678572101997340480160418931376234744014494065538523991339206844244348591078106325985216943246872396284348394011805430263077091566021707213685233429291810584608227161926328146291325448490414178225423842537488)] 12 167543764221072601633707272016739964929)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 11, 58352068006999653747540813663181046532690332243714043736891824543946847733826114286694318433958895587374155918615137094871297107149122227075689423888867219880080429543317304051149511516785817968241343252938470182069606617737399861471906230115897302170019033623152624521616405516858428061462744767066166726880662775795257508161528173121957904)] 1 63),(Sparse.frame 126 [(2251799813685248, 11, 70580469641331015208417169413156591559627422382319236393325834557226581330572232934134229686538885618119231523777974878328349744721915789045174557521575187877141615814065733413968856265941357170857314776070523745302462049209536109478996921553169661190061987948613855920730712077933843979765987378116007621224973652023771651974148991644731642079143795441603881194739691536)] 7 4650273405590122297351),(Sparse.frame 127 [(1125899906842624, 15, 15314873233269216261702096929854927314707762245643311720738793636685672985967983182020433076649414575482099524456248241219108808018890481467862664071825164599361494855174671426555895472959461990747920694621502838269824654446904100961302461832352140071797527448828122371498223521994155615663210678572101997340480160418931376234744014494065538523991339206844244348591078106325985216943246872396284348394011805430263077091566021707213685233429291810584608227161926328146291325448490414178225423842537488)] 9 19504661231892253462423951367)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 164 :=
  Sparse.segment view sB000P00000_1 96 [] [] 68 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R07076

namespace NOTTKernel.R07076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07076
