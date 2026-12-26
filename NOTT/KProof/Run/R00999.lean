import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024941783255,[],[[302215695659300000,4,1,2],[31995412479640000,7,4,5],[756144838849000000000,5,5,7],[28938027373900000,25,6,20000,159707],[122169820455750000000,25,7,20,173],[31177229070000000,1,0],[31177229070000000,1,1],[31177229070000000,1,2],[31177229070000000,1,3],[31177229070000000,1,4],[31177229070000000,1,5],[31177229070000000,1,6],[31177229070000000,1,7]]⟩
def wire : List Int := (([8,4,-23661899329376,25,0,0,0,3267111766286,0,0,1,1,1,3484007069819,0,1,0,-216895303533,2,1,1,21824060347,0,1,0,3245287705939,3,2,1,238719363880,0,2,2,-433790607066,1,6490575411878,5,2,1,7834424093097,0,1,1,-8700834046556,7,3,1,4589136387158] ++ ([0,2,5,9735863117817,3,-13051251069834,9,2,1,3480889346912,0,1,1,6235445814,11,3,1,235601640973,0,2,9,9735863117817,3,9353168721,13,3,1,7831306370190,0,2,9,-13051251069834,5,9353168721,15,4,1,4586018664251,0,3,13,12981150823756,11,-17401668093112,7,12470891628,23,4] ++ [1,591231439106,0,1,7,15991619792208,31,5,1,588113716199,0,2,23,15588614535,15,19989524740260,37,3,1,9518557940456,0,1,5,-5052401542077,39,4,1,6273270234517,0,2,37,12981150823756,7,-6736535389436,45,4,1,9515440217549,0,2,37,12470891628,13,-6736535389436,47,5,1,6270152511610])) ++ ([0,3,45,16226438529695,39,15588614535,15,-8420669236795,55,5,1,2275365286465,0,2,39,19989524740260,23,-8420669236795,63,6,1,2272247563558,0,3,55,18706337442,47,23987429688312,31,-10104803084154,95,6,1,6235445814,0,1,31,3491269622310,127,7,1,1690369293173,0,2,95,-11788936931513,63,4073147892695] ++ ([167,5,1,4582900941344,0,1,39,8451846465865,175,6,1,4579783218437,0,2,167,18706337442,47,10142215759038,183,6,1,584995993292,0,2,167,23987429688312,55,10142215759038,191,7,1,581878270385,0,3,183,21824060349,175,27985334636364,63,11832585052211,255,8,1,0,0,2,191,4655026163080] ++ [127,13522954345384])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255],25,255,-23661899329376,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3267111766286,0,10633993950923,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,3484007069819,0,14313072263928,[(0, -216895303533)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,21824060347,0,7388706244984,[(0, 3245287705939)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,238719363880,0,7822496852050,[(2, -433790607066),(1, 6490575411878)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7834424093097,0,30968358560741,[(1, -8700834046556)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4589136387158,0,21232495442924,[(5, 9735863117817),(3, -13051251069834)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3480889346912,0,17549006801146,[(1, 6235445814)],[9,11,13,15,31,45,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,235601640973,0,7813143683329,[(9, 9735863117817),(3, 9353168721)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,7831306370190,0,38195962600197,[(9, -13051251069834),(5, 9353168721)],[13,15,31,45,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4586018664251,0,25214811776441,[(13, 12981150823756),(11, -17401668093112),(7, 12470891628)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,591231439106,0,5240875650716,[(7, 15991619792208)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,588113716199,0,5225287036181,[(23, 15588614535),(15, 19989524740260)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,9518557940456,0,47789741546483,[(5, -5052401542077)],[37,39,45,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6273270234517,0,34808590722727,[(37, 12981150823756),(7, -6736535389436)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,9515440217549,0,56701479433298,[(37, 12470891628),(13, -6736535389436)],[45,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6270152511610,0,40475040903603,[(45, 16226438529695),(39, 15588614535),(15, -8420669236795)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2275365286465,0,14819065982467,[(39, 19989524740260),(23, -8420669236795)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,2272247563558,0,16487611215291,[(55, 18706337442),(47, 23987429688312),(31, -10104803084154)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,6235445814,0,1734017413871,[(31, 3491269622310)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1690369293173,0,13522954345384,[(95, -11788936931513),(63, 4073147892695)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend [⟨20,4582900941344,0,28664279911741,[(39, 8451846465865)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4579783218437,0,32640360799444,[(167, 18706337442),(47, 10142215759038)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,584995993292,0,4676850223429,[(167, 23987429688312),(55, 10142215759038)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,581878270385,0,4655026163080,[(183, 21824060349),(175, 27985334636364),(63, 11832585052211)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 4655026163080),(127, 13522954345384)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(24, 107, 261477616161620),(23, 63, -66696271237464),(22, 11, -47852073033485),(21, 19, -452526577623517),(20, 4, -98237988855484),(19, 44, -560102752071852),(18, 11, -76083976225964),(17, 33, -488754350058180),(16, 7, -116559313244515),(15, 15, -506496650503371),(14, 3, -120586715876459),(13, 4, -132045374718944),(12, 1, -37632030221542),(11, 11, -114487942071374),(10, 3, -39210029776226),(9, 8, -235240876060833),(8, 2, -69494085767673),(7, 3, -52356611183370),(6, 1, -23872559187095),(5, 3, -87184889152850),(4, 1, -32579628679465),(3, 2, -38238621451534),(2, 1, -20416611623437),(1, 1, -23878794632909),(0, 1, -23661899329376)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩]
def batchB001 : List Choice := [⟨2,123,[]⟩]
def batchB002 : List Choice := [⟨3,57,[]⟩,⟨5,12,[]⟩,⟨7,23,[]⟩]
def batchB005 : List Choice := [⟨9,8,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 18, 42182302303965542070080275408394765596493563728496596475783272516996774661907458235468333730577929328690310701026554194479063424577693379902031237459961127655579828546439173227383234979833690703107678191751322952382323230906910795370695320515124802414210575631537940145814086211568470580357298109509374395129647358923409336736376920563593423042337300916090696082654064248540711381981558917251173596860187898717436402853046627869390161307357740328177721033281808752990273445260359293192027327322508652192535804796273931280257726048954821027730936172062304164718633907517284936262944228199612444887862555512720308497030812776645959704)] 10 60230431082182666362639221790722)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 15, 3578529317628502391860149967838448962505558517793797264664116607665703735610940567547226128675897482072504399020538145731745258768941106860118962284950290176178427255130880057210787219287456560880779701326064574606156555565156473981011300773841072885710112375633646131803092675839020441408173964381659917283100788962133748281921416936945777443605124505266215126230420386448003046442131986170972169950224785059270660976896684046966055004328860243152199335280000472691701715869761346667767200511518412935859121553337906165089375503704200963891224)] 1 95),(Sparse.frame 127 [(9007199254740992, 18, 42182302303965542070080275408394765596493563728496596475783272516996774661907458235468333730577929328690310701026554194479063424577693379902031237459961127655579828546439173227383234979833690703107678191751322952382323230906910795370695320515124802414210575631537940145814086211568470580357298109509374395129647358923409336736376920563593423042337300916090696082654064248540711381981558917251173596860187898717436402853046627869390161307357740328177721033281808752990273445260359293192027327322508652192535804796273931280257726048954821027730936172062304164718633907517284936262944228199612444887862555512720308497030812776645959704)] 7 7011745018207312836619)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 123 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 27 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R00999

namespace NOTTKernel.R00999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00999
