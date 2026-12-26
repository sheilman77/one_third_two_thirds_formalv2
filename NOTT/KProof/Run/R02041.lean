import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,11,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001250644368,[],[[390502159917100000,0,2,3],[310408611492000000,0,3,4],[279841256090000000,0,4,5],[65823263360000000,1,6],[1862100597650000000,1,7],[1563305460000000,1,0],[1563305460000000,1,1],[1563305460000000,1,2],[1563305460000000,1,3],[1563305460000000,1,4],[1563305460000000,1,5]]⟩
def wire : List Int := (([8,2,-5075282532057,27,0,0,0,193730369377,0,0,1,1,0,193574038831,0,1,0,156330546,2,1,1,193574038831,0,1,0,156330546,3,2,1,193417708285,0,2,2,312661092,1,312661092,5,2,1,193417708285,0,1,1,312661092,7,3,1,193261377739] ++ ([0,2,5,468991638,3,468991638,9,2,1,193417708285,0,1,1,3905334260263,11,3,1,193261377739,0,2,9,468991638,3,3905490590809,13,3,1,193261377739,0,2,9,468991638,5,468991638,15,4,1,193105047193,0,3,13,625322184,11,625322184,7,625322184,18,2] ++ [1,193417708285,0,1,2,3104398776012,19,3,1,193261377739,0,2,18,468991638,3,3104555106558,23,4,1,193105047193,0,2,19,625322184,7,3104711437104,27,4,1,193105047193,0,2,19,3905646921355,11,625322184,31,5,1,192948716647,0,3,27,781652730,23,781652730,15,781652730])) ++ ([39,4,1,193105047193,0,1,7,2799037883084,47,5,1,192948716647,0,2,39,781652730,15,2799194213630,55,5,1,192948716647,0,2,39,3104867767650,23,781652730,63,6,1,192792386101,0,3,55,937983276,47,937983276,31,937983276,75,4,1,186679051403,0,1,11,26329305344] ++ ([79,5,1,186522720857,0,2,75,781652730,15,32911631680,91,5,1,186522720857,0,2,75,781652730,27,32911631680,95,6,1,186366390311,0,3,91,937983276,79,937983276,31,39493958016,111,6,1,186366390311,0,2,79,2799350544176,47,39493958016,127,7,1,186210059765,0,3] ++ [111,1094313822,95,1094313822,63,46076284352,191,7,1,6582326336,0,1,63,1303470418355,255,8,1,0,0,2,191,52658610688,127,1489680478120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255],27,255,-5075282532057,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,193730369377,0,1359411970509,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩] (HAppend.hAppend [⟨1,193574038831,0,1359255639963,[(0, 156330546)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩] [⟨2,193574038831,0,1359255639963,[(0, 156330546)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩])) (HAppend.hAppend [⟨3,193417708285,0,1358942978871,[(2, 312661092),(1, 312661092)],[3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,193417708285,0,1358942978871,[(1, 312661092)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,193261377739,0,1358473987233,[(5, 468991638),(3, 468991638)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,193417708285,0,1358942978871,[(1, 3905334260263)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,193261377739,0,1358473987233,[(9, 468991638),(3, 3905490590809)],[11,15,27,31,47,63,75,79,91,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,193261377739,0,1358473987233,[(9, 468991638),(5, 468991638)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,193105047193,0,1357848665049,[(13, 625322184),(11, 625322184),(7, 625322184)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,193417708285,0,1358942978871,[(2, 3104398776012)],[18,19,23,27,31,55,63,91,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,193261377739,0,1358473987233,[(18, 468991638),(3, 3104555106558)],[19,23,27,31,55,63,91,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,193105047193,0,1357848665049,[(19, 625322184),(7, 3104711437104)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,193105047193,0,1357848665049,[(19, 3905646921355),(11, 625322184)],[27,31,63,91,95,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,192948716647,0,1357067012319,[(27, 781652730),(23, 781652730),(15, 781652730)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,193105047193,0,1357848665049,[(7, 2799037883084)],[39,47,55,63,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,192948716647,0,1357067012319,[(39, 781652730),(15, 2799194213630)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,192948716647,0,1357067012319,[(39, 3104867767650),(23, 781652730)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,192792386101,0,1356129029043,[(55, 937983276),(47, 937983276),(31, 937983276)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨19,186679051403,0,1492494427948,[(11, 26329305344)],[75,79,91,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,186522720857,0,1491712775218,[(75, 781652730),(15, 32911631680)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,186522720857,0,1491712775218,[(75, 781652730),(27, 32911631680)],[91,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,186366390311,0,1490774791942,[(91, 937983276),(79, 937983276),(31, 39493958016)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,186366390311,0,1490774791942,[(79, 2799350544176),(47, 39493958016)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,186210059765,0,1489680478120,[(111, 1094313822),(95, 1094313822),(63, 46076284352)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,6582326336,0,52658610688,[(63, 1303470418355)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 52658610688),(127, 1489680478120)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,75,79,91,95,111,127,191]⟩
def initial : Sparse.Cells := [(26, 142, 32756123006637),(25, 40, -1019538579886),(24, 102, -120278091609237),(23, 22, -6305409559101),(22, 40, -62725225567094),(21, 9, -929093604324),(20, 11, -28133010337260),(19, 3, -3428980932798),(18, 40, -53158355314086),(17, 9, -9324425447823),(16, 11, -9399688745953),(15, 3, -6825919997091),(14, 20, -34471760451350),(13, 6, 2300072580204),(12, 6, -11817798670062),(11, 3, -5910775301583),(10, 1, -1970727425499),(9, 8, -24969667416092),(8, 2, -6243667498391),(7, 3, -3507968848830),(6, 1, -1169791941248),(5, 3, -15223033646343),(4, 1, -5074813540419),(3, 2, -10149627080838),(2, 1, -5075126201511),(1, 1, -5075126201511),(0, 1, -5075282532057)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,88,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩]
def hB002P00000_2 : List Nat := [124,145,149,150,151,152,153,154,162,163,164,165,166,168,174,178,179,180,181,189,190,191]
def hB002P00000_3 : List Nat := [197,201,202,203,213,214]
def batchB002 : List Choice := [⟨5,215,(HAppend.hAppend [] (HAppend.hAppend hB002P00000_2 hB002P00000_3))⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,15,[]⟩,⟨11,9,[]⟩,⟨13,25,[]⟩]
def batchB007 : List Choice := [⟨15,10,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,2,[]⟩,⟨79,2,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 79300587220876042423231936120035067077927686217328012482870020063891955988522763730772699870619537784307465663332900950522368503232573401644231221632526708528966890296311049124495208808623749520576497387318259671401849116108055910914544025039108423342400360733930834622104128779199713212552417280505208862238750704567088792187270248922411308703709634268415726876023633441358664004626276326471488365650662012367922908207442845277266978198123666002243308787344450271542543551756242946861210312941595395214397366694340621228144154882973419683866)] 13 1040155569217398057110817586865067297617925)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 5, 937822805932857769064048886881521263332176520140515541837089640837989698689401377269725455964423941034074022799178170159015999744232148849975117222094225137899700250)] 1 95),(Sparse.frame 126 [(2251799813685248, 16, 3142162277631313913798207774293500212845512595522784620299980157806484237493650505943388309350797527171184274951605217982653170873894422115135991721558610181303102416782623716606393907276717429272054453180709484658622800401262397011689924932335925212964751052642002782998866950185310713311696492478491238816593141184338209102683849798867667768531718948185165150389122913589583463538697490931476499552697099696397650757414539577673686085367635371020492549959812181034438041438509927685680139975397400981963771834497780834932162106616548585498)] 1 95),(Sparse.frame 127 [(2251799813685248, 16, 79300587220876042423231936120035067077927686217328012482870020063891955988522763730772699870619537784307465663332900950522368503232573401644231221632526708528966890296311049124495208808623749520576497387318259671401849116108055910914544025039108423342400360733930834622104128779199713212552417280505208862238750704567088792187270248922411308703709634268415726876023633441358664004626276326471488365650662012367922908207442845277266978198123666002243308787344450271542543551756242946861210312941595395214397366694340621228144154882973419683866)] 12 507888461531932645073641399836458641415)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB002P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 79300587220876042423231936120035067077927686217328012482870020063891955988522763730772699870619537784307465663332900950522368503232573401644231221632526708528966890296311049124495208808623749520576497387318259671401849116108055910914544025039108423342400360733930834622104128779199713212552417280505208862238750704567088792187270248922411308703709634268415726876023633441358664004626276326471488365650662012367922908207442845277266978198123666002243308787344450271542543551756242946861210312941595395214397366694340621228144154882973419683866)] 9 59125998701426741326418868247)]
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 sB002P00000_2 192 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 sB002P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_3 : Sparse.Segment view sB002P00000_2 192 hB002P00000_3 [] 215 :=
  FilterStep.segment view sB002P00000_2 192 hB002P00000_3 [] 23 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 (Sparse.join passB002P00000_2 passB002P00000_3))
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R02041

namespace NOTTKernel.R02041
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,11,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02041
