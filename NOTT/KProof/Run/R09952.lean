import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,7,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001386965222,[],[[365158657546600000,0,1,2],[207412000004600000,0,3,4],[243958622137400000,0,4,5],[161317439722300000,0,5,6],[755892353180000000,1,5],[1463398463500000000,1,6],[1981378890000000,1,0],[1981378890000000,1,1],[1981378890000000,1,2],[1981378890000000,1,3],[1981378890000000,1,4]]⟩
def wire : List Int := (([7,7,-5047131806083,18,0,0,0,222919771113,0,0,1,1,0,222721633224,0,1,0,198137889,2,1,0,222721633224,0,1,0,198137889,3,2,1,222523495335,0,2,2,396275778,1,396275778,5,2,1,222523495335,0,1,1,3651982851244,7,3,1,222325357446] ++ [0,2,5,594413667,3,594413667,13,3,1,222325357446,0,1,5,594413667,15,4,1,222127219557,0,2,13,792551556,7,792551556,23,4,1,222127219557,0,1,7,2074912551602,31,5,1,221929081668,0,2,23,990689445,15,990689445,39,4,1,146736122128,0,1]) ++ ([7,2741943162646,47,5,1,146537984239,0,2,39,990689445,15,2817532397964,55,5,1,146537984239,0,2,39,2075110689491,23,377946176590,63,6,1,146339846350,0,3,55,1188827334,47,1188827334,31,453535411908,79,5,1,75787373207,0,1,15,2344873628973,95,6,1,75589235318,0,2] ++ [79,1188827334,31,2491213475323,111,6,1,198137889,0,2,79,2893121633282,47,878039078100,127,7,1,0,0,3,111,1386965223,95,529124647226,63,1024378924450]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,39,47,55,63,79,95,111,127],18,127,-5047131806083,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,222919771113,0,1480886404693,[],[0,1,2,3,5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨1,222721633224,0,1480688266804,[(0, 198137889)],[1,3,5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,222721633224,0,1480688266804,[(0, 198137889)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,222523495335,0,1480291991026,[(2, 396275778),(1, 396275778)],[3,7,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,222523495335,0,1480291991026,[(1, 3651982851244)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,222325357446,0,1479697577359,[(5, 594413667),(3, 594413667)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,222325357446,0,1479697577359,[(5, 594413667)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,222127219557,0,1478905025803,[(13, 792551556),(7, 792551556)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,222127219557,0,1403513928374,[(7, 2074912551602)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,221929081668,0,1477914336358,[(23, 990689445),(15, 990689445)],[31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,146736122128,0,880416732768,[(7, 2741943162646)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,146537984239,0,879426043323,[(39, 990689445),(15, 2817532397964)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,146537984239,0,1025567751784,[(39, 2075110689491),(23, 377946176590)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,146339846350,0,1024378924450,[(55, 1188827334),(47, 1188827334),(31, 453535411908)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,75787373207,0,530313474560,[(15, 2344873628973)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,75589235318,0,529124647226,[(79, 1188827334),(31, 2491213475323)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,198137889,0,1386965223,[(79, 2893121633282),(47, 878039078100)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 1386965223),(95, 529124647226),(63, 1024378924450)],[127]⟩])))))).toArray,[3,5,7,13,15,23,31,39,47,55,63,79,95,111]⟩
def initial : Sparse.Cells := [(17, 42, 10523327100207),(16, 11, 9356086267388),(15, 11, -4186682843051),(14, 4, -3497934041948),(13, 20, -20969282550069),(12, 6, -1162746980575),(11, 7, -4864739770492),(10, 3, -3260412872843),(9, 7, -18131998437700),(8, 3, -5261504705975),(7, 4, -12877428557840),(6, 1, -1394356403283),(5, 3, -11486242360781),(4, 1, -1394950816950),(3, 2, -10093074784832),(2, 1, -5046933668194),(1, 1, -5046933668194),(0, 1, -5047131806083)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,34,49,59,62,69,70,73,87,90,94]
def hB000P00000_2 : List Nat := [101,103,107,110,119,120]
def batchB000 : List Choice := [⟨3,122,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,19,[]⟩,⟨7,15,[12]⟩,⟨13,12,[8]⟩,⟨15,9,[4]⟩,⟨23,2,[]⟩,⟨31,4,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 3704697210250718768652936718992821913992814904962957241309675826111184466548981698990502019251015006356424323832254487967181650669692835947968005054710360712509420757433401409468764619911998119560234512690293644799129331496414208062523092771763283160760280467470740402198300304250059355044695125852067133444598955459638748349170041848220535045865773685124512044605856285841130637145694004680528855706619587414522216465)] 10 50091704579468209503521548023811)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 8, 223645784715383742283394122643675342671537728321955300075022907289673973010732586952469945280341621168943580378950461671837785485498993515923943012458328660060796647424011339608078916887329492707294371066192276196254802601926199977547032283181429499209735012369)] 4 678869170207),(Sparse.frame 126 [(562949953421312, 8, 3406677854903738885505279504543428961786715088490465550547902255178796300158682710500603953052020273604448749370425675175174215074608554698960734351804725079932297464827450474983831730320619412911174345848658810245608986174194454273422543790258058518461736607761)] 4 678869170207),(Sparse.frame 127 [(281474976710656, 13, 3704697210250718768652936718992821913992814904962957241309675826111184466548981698990502019251015006356424323832254487967181650669692835947968005054710360712509420757433401409468764619911998119560234512690293644799129331496414208062523092771763283160760280467470740402198300304250059355044695125852067133444598955459638748349170041848220535045865773685124512044605856285841130637145694004680528855706619587414522216465)] 7 5831441909478536050711)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 122 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09952

namespace NOTTKernel.R09952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,7,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09952
