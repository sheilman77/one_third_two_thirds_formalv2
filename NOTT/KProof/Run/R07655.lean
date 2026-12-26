import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,5,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014313354958,[],[[93052540364000000,2,1,2],[22918283594820000,7,3,4],[21869005643630000,7,4,5],[17991694615950000,7,5,6],[93052540364000000000,25,6,20,157],[20447649940000000,1,0],[20447649940000000,1,1],[20447649940000000,1,2],[20447649940000000,1,3],[20447649940000000,1,4],[20447649940000000,1,5],[20447649940000000,1,6]]⟩
def wire : List Int := (([7,1,-11357539163570,24,0,0,0,1875364162235,0,0,1,1,1,1873319397241,0,1,0,2044764994,2,1,1,12268589961,0,1,0,1863095572274,3,2,1,10223824967,0,2,2,4089529988,1,3726191144548,5,2,1,4723063144480,0,1,1,-5699487494478,7,3,1,3429601510956] ++ [0,2,5,3880384900572,3,-10258133057967,15,4,1,566094447731,0,1,7,11454028252900,23,4,1,2988930405809,0,1,7,1762684420588,31,5,1,125423342584,0,2,23,14317535316125,15,2203355525735,37,3,1,4661565912575,0,1,5,184491695715,39,4,1,3368104279051,0,2,37,5173846534096]) ++ ([7,245988927620,47,5,1,504597215826,0,2,39,14317535316125,15,307486159525,55,5,1,2927433173904,0,2,39,2203355525735,23,307486159525,63,6,1,63926110679,0,3,55,17181042379350,47,2644026630882,31,368983391430,69,3,1,4659137033801,0,1,5,191778332037,71,4,1,3365675400277,0,2] ++ ([69,5173846534096,7,255704442716,79,5,1,502168337052,0,2,71,14317535316125,15,319630553395,87,5,1,2925004295130,0,2,71,2203355525735,23,319630553395,95,6,1,61497231905,0,3,87,17181042379350,79,2644026630882,31,383556664074,101,4,1,4597639801896,0,2,69,245988927620,37,255704442716,103,5] ++ [1,3304178168372,0,3,101,6467308167620,71,307486159525,39,319630553395,111,6,1,440671105147,0,3,103,17181042379350,79,368983391430,47,383556664074,119,6,1,2863507063225,0,3,103,2644026630882,87,368983391430,55,383556664074,127,7,1,0,0,4,119,20044549442575,111,3084697736029,95,430480623335,63,447482774753])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127],24,127,-11357539163570,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1875364162235,0,6080473110339,[],[0,1,2,3,5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] [⟨1,1873319397241,0,7939479152625,[(0, 2044764994)],[1,3,5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,12268589961,0,4217377538065,[(0, 1863095572274)],[2,3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,10223824967,0,4213288008077,[(2, 4089529988),(1, 3726191144548)],[3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4723063144480,0,18351805966616,[(1, -5699487494478)],[5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3429601510956,0,14471421066044,[(5, 3880384900572),(3, -10258133057967)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,566094447731,0,3017392813144,[(7, 11454028252900)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2988930405809,0,15131572603534,[(7, 1762684420588)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,125423342584,0,814037287409,[(23, 14317535316125),(15, 2203355525735)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,4661565912575,0,22582891255856,[(5, 184491695715)],[37,39,47,55,63,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,3368104279051,0,17409044721760,[(37, 5173846534096),(7, 245988927620)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,504597215826,0,3091509405635,[(39, 14317535316125),(15, 307486159525)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2927433173904,0,17628525154103,[(39, 2203355525735),(23, 307486159525)],[55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,63926110679,0,447482774753,[(55, 17181042379350),(47, 2644026630882),(31, 368983391430)],[63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,4659137033801,0,22565889104438,[(5, 191778332037)],[69,71,79,87,95,101,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3365675400277,0,17392042570342,[(69, 5173846534096),(7, 255704442716)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,502168337052,0,3074507254217,[(71, 14317535316125),(15, 319630553395)],[79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2925004295130,0,17611523002685,[(71, 2203355525735),(23, 319630553395)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,61497231905,0,430480623335,[(87, 17181042379350),(79, 2644026630882),(31, 383556664074)],[95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨19,4597639801896,0,26733048282999,[(69, 245988927620),(37, 255704442716)],[101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,3304178168372,0,20265740115379,[(101, 6467308167620),(71, 307486159525),(39, 319630553395)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,440671105147,0,3084697736029,[(103, 17181042379350),(79, 368983391430),(47, 383556664074)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,2863507063225,0,20044549442575,[(103, 2644026630882),(87, 368983391430),(55, 383556664074)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 20044549442575),(111, 3084697736029),(95, 430480623335),(63, 447482774753)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119]⟩
def initial : Sparse.Cells := [(23, 88, 286083636755464),(22, 24, -304621533336408),(21, 24, -4189874534736),(20, 10, -141290878627760),(19, 2, -33232000388020),(18, 20, 11233508370328),(17, 7, -97482917521388),(16, 7, -19952166862892),(15, 4, -61732764122525),(14, 1, -16863203561017),(13, 20, 11000336008024),(12, 7, -97555783884608),(11, 7, -20025033226112),(10, 4, -61769197304135),(9, 1, -16870490197339),(8, 6, -12408230301460),(7, 3, -45522467161988),(6, 3, -16448435665052),(5, 3, -50810520423752),(4, 1, -17054981893054),(3, 2, -17119657315336),(2, 1, -9494443591296),(1, 1, -11355494398576),(0, 1, -11357539163570)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,16,[8,12,15]⟩,⟨3,7,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩]
def hB005P00000_1 : List Nat := (steps [(8,62,0,14203324621410664719967433861878646122140108517871489673)])
def hB005P00000_2 : List Nat := (steps [(128,58,0,1311456994782407409815022932137947490187347132040238584148204144417375130554544032467758794666041666787368633394215796961)])
def batchB005 : List Choice := [⟨15,182,(HAppend.hAppend hB005P00000_1 hB005P00000_2)⟩]
def batchB006 : List Choice := [⟨23,0,[]⟩,⟨31,5,[1,2,3,4]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB006))⟩
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB005P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 8, 54070808976457720678880439752400870798143000881314135687516057620059722706436007046257552142953077642661798380258488368943498627643230971587602485266236777543174111258916255036729039482480289299186044261563631325117135509245757774778957802786199908871690197916262423)] 2 63503)]
theorem rootB005 : Sparse.beginGate view 15 = some sB005P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB005P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(1125899906842624, 4, 1661801097027011251592958386269762380487280746577748683179569067002094637678361738750586963606639609043261769375944180469104356524055)] 1 95),(Sparse.frame 124 [(1125899906842624, 4, 1783254001188306215555173372142342320291167064877394399388343122954158341338084169207301213672692549436841585006924412254370965356567)] 2 194623),(Sparse.frame 125 [(1125899906842624, 4, 1904706905349601179517388358014922189469141201292943329645424744373954421369746066621382735982621716356191954164028663111146281304087)] 2 194623),(Sparse.frame 126 [(1125899906842624, 8, 47845276369475222754745872550694789303490709551901891364444431225362783497645567138687950087949757802554501829359452080098836099510844871908426289739693460279568550501079266814315749846990726633300674288824277612521775039831423330508918527501346170925352133181669399)] 4 816375265327),(Sparse.frame 127 [(1125899906842624, 8, 54070808976457720678880439752400870798143000881314135687516057620059722706436007046257552142953077642661798380258488368943498627643230971587602485266236777543174111258916255036729039482480289299186044261563631325117135509245757774778957802786199908871690197916262423)] 1 31)]
theorem passB005P00000_1 : Sparse.Segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 :=
  FilterStep.segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB005P00000_2 : Sparse.Segment view sB005P00000_1 96 hB005P00000_2 [] 182 :=
  FilterStep.segment view sB005P00000_1 96 hB005P00000_2 [] 86 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB005 (Sparse.join passB005P00000_1 passB005P00000_2)
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB006))
end NOTTKernel.R07655

namespace NOTTKernel.R07655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,5,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07655
