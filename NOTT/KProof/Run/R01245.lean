import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003893924020,[],[[368607978010900000,0,1,2],[190274913138700000,0,4,5],[391933330184100000,0,5,6],[24591889333150000000,25,6,20,157],[5562748600000000,1,0],[5562748600000000,1,1],[5562748600000000,1,2],[5562748600000000,1,3],[5562748600000000,1,4],[5562748600000000,1,5],[5562748600000000,1,6]]⟩
def wire : List Int := (([7,4,-7054671798647,24,0,0,0,495731710683,0,0,1,1,1,495175435823,0,1,0,556274860,2,1,1,495175435823,0,1,0,556274860,3,2,1,494619160963,0,2,2,1112549720,1,1112549720,5,2,1,494619160963,0,1,1,3687192329829,7,3,1,494062886103] ++ [0,2,5,1668824580,3,1668824580,9,2,1,494619160963,0,1,1,1112549720,11,3,1,494062886103,0,2,9,1668824580,3,1668824580,13,3,1,494062886103,0,2,9,3687748604689,5,1668824580,15,4,1,493506611243,0,3,13,2225099440,11,2225099440,7,2225099440,23,4]) ++ ([1,493506611243,0,1,7,2225099440,31,5,1,492950336383,0,2,23,2781374300,15,2781374300,45,4,1,493506611243,0,1,13,1904974230827,47,5,1,492950336383,0,2,45,2781374300,15,1905530505687,63,6,1,492394061523,0,2,47,3337649160,31,3337649160,69,3,1,2225099440] ++ ([0,1,5,5396515486410,71,4,1,1668824580,0,2,69,2225099440,7,5888909547933,77,4,1,1668824580,0,2,69,2225099440,13,5888909547933,79,5,1,1112549720,0,3,77,2781374300,71,2781374300,15,6381303609456,87,5,1,1112549720,0,2,71,2781374300,23,6381303609456,95,6] ++ [1,556274860,0,3,87,3337649160,79,3337649160,31,6873697670979,109,5,1,1112549720,0,2,77,1905530505687,45,2461970307615,111,6,1,556274860,0,3,109,3337649160,79,1906086780547,47,2954364369138,127,7,1,0,0,3,111,3893924020,95,3893924020,63,3446758430661])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111,127],24,127,-7054671798647,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,495731710683,0,3458440202721,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111,127]⟩] [⟨1,495175435823,0,3457883927861,[(0, 556274860)],[1,3,5,7,9,11,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111,127]⟩]) (HAppend.hAppend [⟨2,495175435823,0,3457883927861,[(0, 556274860)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend [⟨3,494619160963,0,3456771378141,[(2, 1112549720),(1, 1112549720)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,494619160963,0,3456771378141,[(1, 3687192329829)],[5,7,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,494062886103,0,3455102553561,[(5, 1668824580),(3, 1668824580)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,494619160963,0,3456771378141,[(1, 1112549720)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,494062886103,0,3455102553561,[(9, 1668824580),(3, 1668824580)],[11,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,494062886103,0,3455102553561,[(9, 3687748604689),(5, 1668824580)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,493506611243,0,3452877454121,[(13, 2225099440),(11, 2225099440),(7, 2225099440)],[15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,493506611243,0,3452877454121,[(7, 2225099440)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,492950336383,0,3450096079821,[(23, 2781374300),(15, 2781374300)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,493506611243,0,2469201880795,[(13, 1904974230827)],[45,47,63,109,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,492950336383,0,2958258293158,[(45, 2781374300),(15, 1905530505687)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,492394061523,0,3446758430661,[(47, 3337649160),(31, 3337649160)],[63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2225099440,0,12238046920,[(5, 5396515486410)],[69,71,77,79,87,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1668824580,0,10012947480,[(69, 2225099440),(7, 5888909547933)],[71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,1668824580,0,10012947480,[(69, 2225099440),(13, 5888909547933)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1112549720,0,7231573180,[(77, 2781374300),(71, 2781374300),(15, 6381303609456)],[79,95,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1112549720,0,7231573180,[(71, 2781374300),(23, 6381303609456)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,556274860,0,3893924020,[(87, 3337649160),(79, 3337649160),(31, 6873697670979)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨21,1112549720,0,7231573180,[(77, 1905530505687),(45, 2461970307615)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,556274860,0,3893924020,[(109, 3337649160),(79, 1906086780547),(47, 2954364369138)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 3893924020),(95, 3893924020),(63, 3446758430661)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111]⟩
def initial : Sparse.Cells := [(23, 84, 63805272516649),(22, 30, 54990363258561),(21, 5, 14799099604191),(20, 33, 31888246224423),(19, 7, 3924412322875),(18, 15, 15045016552040),(17, 3, 7079127749002),(16, 4, 2230623367339),(15, 1, 2029592292452),(14, 21, -95700581223476),(13, 10, -33005386543055),(12, 2, -2920560277102),(11, 11, -62765285312781),(10, 3, -17461247370032),(9, 8, -45334633060049),(8, 2, -6730508738756),(7, 3, -21154002448461),(6, 1, -7053002974067),(5, 3, -17467922668352),(4, 1, -3366923193958),(3, 2, -14106005948134),(2, 1, -7054115523787),(1, 1, -7054115523787),(0, 1, -7054671798647)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[59]⟩]
def hB001P00000_1 : List Nat := [1,47,49,85,87]
def hB001P00000_2 : List Nat := [102,104,114,121,127,128,130,132,134,137,138]
def batchB001 : List Choice := [⟨2,139,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,74,[1,33,35,48,61,64,69,72,73]⟩,⟨5,19,[]⟩]
def batchB004 : List Choice := [⟨7,20,[19]⟩,⟨9,21,[]⟩,⟨11,15,[14]⟩,⟨13,6,[]⟩,⟨15,7,[6]⟩,⟨23,10,[8,9]⟩,⟨31,4,[2,3]⟩,⟨45,3,[]⟩]
def batchB012 : List Choice := [⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB012)))⟩
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 19112022890207050780041221008211552751638415629327735359461457677429780974291916534688064027817538237626754575407057905147282622177820751839077430398936312400132238736044155698623896591037218360285864300170402664944629809562354350834889531316808812136363756776219300086693959771806501141787425273520065986467714450384679238046377419952532107680168269010696776850022826768911375309013047493085814947892872438824513834673452868036002993178065065463233226311553094274932379010224475671466630902993027095)] 9 19504660346160166724792489986)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 6, 4026164903998642285133961550585711790355814294958452187514290527243155748121157072947069137884437583196015166242544526650501275965439823825821226130514858968744686314358502516072402872945280694997015)] 3 264304663),(Sparse.frame 126 [(2251799813685248, 12, 45666930048115865651138098723831544255902473646563216274628842317281208111061020166484028819198491218161691787329149383712579023923024146456667787630965952827220739931667426663284236676796445340104116255649221178007770837933292482317375448432318978193163674156347378855234532623792783942802557657858250454217797787506393318813165840771719194375341121926655072582812830157902202433590217645930483780764520471)] 3 264337439),(Sparse.frame 127 [(1125899906842624, 15, 19112022890207050780041221008211552751638415629327735359461457677429780974291916534688064027817538237626754575407057905147282622177820751839077430398936312400132238736044155698623896591037218360285864300170402664944629809562354350834889531316808812136363756776219300086693959771806501141787425273520065986467714450384679238046377419952532107680168269010696776850022826768911375309013047493085814947892872438824513834673452868036002993178065065463233226311553094274932379010224475671466630902993027095)] 6 2270641311323289611)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 139 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 43 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB012)))
end NOTTKernel.R01245

namespace NOTTKernel.R01245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01245
