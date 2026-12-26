import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003186074010,[],[[172300929444300000,0,1,2],[204017217644000000,0,3,4],[301426822934300000,0,4,5],[298171684237900000,0,5,6],[2283200641100000,4,5,6],[10900072549200000000,25,6,20,157],[4551534300000000,1,0],[4551534300000000,1,1],[4551534300000000,1,2],[4551534300000000,1,3],[4551534300000000,1,4],[4551534300000000,1,5],[4551534300000000,1,6]]⟩
def wire : List Int := (([7,1,-4976143264896,20,0,0,0,221187524992,0,0,1,1,1,220732371562,0,1,0,455153430,2,1,1,220732371562,0,1,0,455153430,3,2,1,221939388199,0,2,2,-2414033274,1,-2414033274,5,2,1,220277218132,0,1,1,1723919601303,7,3,1,221484234769] ++ [0,2,5,-3621049911,3,1365460290,13,3,1,221484234769,0,1,5,-3621049911,15,4,1,222691251406,0,2,13,-4828066548,7,-4828066548,23,4,1,221029081339,0,1,7,2041992790160,31,5,1,222236097976,0,2,23,-6035083185,15,2275767150,35,3,1,196990058292,0,1]) ++ ([3,3089116219064,39,4,1,196534904862,0,2,35,1820613720,7,3114065548971,47,5,1,197741921499,0,2,39,-6035083185,15,3139014878878,55,5,1,196079751432,0,2,39,2042447943590,23,124746649535,63,6,1,197286768069,0,3,55,-7242099822,47,2730920580,31,149695979442,77,4,1,24197466700] ++ [0,1,13,3770863914655,79,5,1,25404483337,0,2,77,-6035083185,15,3968150682724,95,6,1,24949329907,0,2,79,2730920580,31,4165437450793,111,6,1,455153430,0,2,79,3163964208785,47,1183720608414,127,7,1,0,0,3,111,3186074010,95,174645309349,63,1381007376483]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111,127],20,127,-4976143264896,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,221187524992,0,1527557636973,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111,127]⟩] [⟨1,220732371562,0,1527102483543,[(0, 455153430)],[1,3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,220732371562,0,1527102483543,[(0, 455153430)],[2,3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩] [⟨3,221939388199,0,1529516516817,[(2, -2414033274),(1, -2414033274)],[3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,220277218132,0,1524530006616,[(1, 1723919601303)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,221484234769,0,1528151056527,[(5, -3621049911),(3, 1365460290)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,221484234769,0,1528151056527,[(5, -3621049911)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,222691251406,0,1532979123075,[(13, -4828066548),(7, -4828066548)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,221029081339,0,1498511926196,[(7, 2041992790160)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,222236097976,0,1530703355925,[(23, -6035083185),(15, 2275767150)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,196990058292,0,1182692212959,[(3, 3089116219064)],[35,39,47,55,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,196534904862,0,1180871599239,[(35, 1820613720),(7, 3114065548971)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,197741921499,0,1186906682424,[(39, -6035083185),(15, 3139014878878)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,196079751432,0,1373765276661,[(39, 2042447943590),(23, 124746649535)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,197286768069,0,1381007376483,[(55, -7242099822),(47, 2730920580),(31, 149695979442)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,24197466700,0,171341146744,[(13, 3770863914655)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,25404483337,0,177376229929,[(77, -6035083185),(15, 3968150682724)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,24949329907,0,174645309349,[(79, 2730920580),(31, 4165437450793)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,455153430,0,3186074010,[(79, 3163964208785),(47, 1183720608414)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 3186074010),(95, 174645309349),(63, 1381007376483)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,23,31,35,39,47,55,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(19, 50, 17255356988322),(18, 14, 14773106205077),(17, 12, 5494742510814),(16, 5, -101522752948),(15, 1, 515474354581),(14, 24, -38297017511489),(13, 8, -4137401797912),(12, 9, -11598677561626),(11, 5, -7640996905973),(10, 2, -3777971851352),(9, 7, -23575451494689),(8, 3, -7082884558494),(7, 4, -16483564755240),(6, 1, -3255389560074),(5, 3, -13208862928974),(4, 1, -3251768510163),(3, 2, -9956204289480),(2, 1, -4975688111466),(1, 1, -4975688111466),(0, 1, -4976143264896)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [99]
def batchB000 : List Choice := [⟨1,105,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,96,[71,77,81,86,87]⟩]
def batchB002 : List Choice := [⟨3,52,[29,35,43]⟩,⟨5,34,[30]⟩]
def batchB004 : List Choice := [⟨7,22,[14]⟩,⟨13,23,[12,13,15,16,18,19,22]⟩,⟨15,25,[1,5,9,12,14,15,17,18,20,21,24]⟩,⟨23,6,[2]⟩,⟨31,9,[1,5,6,8]⟩,⟨35,3,[]⟩,⟨39,1,[]⟩]
def batchB011 : List Choice := [⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 7055993623478155471026006934388811391831248889097411845184927818415743278063171438648096087737481541923012105258987185307310472550906418634975593439155447914174348451833733988373790506604010147620329041656883763578108491345381564036879895009979049785578877220641309955714300668664284320954261111107182002168069281193668112115248581299633799457283627160510451417920723606939963766888118204963717372198702606253140664939120487453353027738077078980681383654393139005211769997708990956011614997862031967058674834482848472138597181610073497350924707626190992088238718181017728553630403443093523)] 10 24730023366079412528774264133633)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 8, 12245056036802661338283494344484562486278771219547168390728331333003867159755521409749952825060207770442711915534227259635925556503642912594787311313685980105282053569943106751759889870920439358759885562309310593239008049984714043585526740809787633697180127347331091)] 1 63),(Sparse.frame 127 [(562949953421312, 18, 7055993623478155471026006934388811391831248889097411845184927818415743278063171438648096087737481541923012105258987185307310472550906418634975593439155447914174348451833733988373790506604010147620329041656883763578108491345381564036879895009979049785578877220641309955714300668664284320954261111107182002168069281193668112115248581299633799457283627160510451417920723606939963766888118204963717372198702606253140664939120487453353027738077078980681383654393139005211769997708990956011614997862031967058674834482848472138597181610073497350924707626190992088238718181017728553630403443093523)] 4 335154313239)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 105 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB011)))
end NOTTKernel.R07492

namespace NOTTKernel.R07492
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07492
