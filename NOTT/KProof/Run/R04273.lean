import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,73],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058699714007,[],[[27768670132620000,7,4,5],[280562424434500000,4,5,6],[909048940003000000000,5,3,6],[19039127685930000000,1,7],[1611884498047000000000,5,6,7],[73374642510000000,1,0],[73374642510000000,1,1],[73374642510000000,1,2],[73374642510000000,1,3],[73374642510000000,1,4],[73374642510000000,1,5],[73374642510000000,1,6]]⟩
def wire : List Int := ((([8,2,-16079704668693,34,0,0,0,1955275018348,0,0,1,1,0,2856986494100,0,1,0,-901711475752,2,1,1,1947937554097,0,1,0,7337464251,3,2,1,3744088770984,0,2,2,-3592302433774,1,-1774204553768,5,2,1,2849649029849,0,1,1,14674928502,7,3,1,3736751306733] ++ [0,2,5,-2661306830652,3,22012392753,9,2,1,2847685092879,0,1,1,18602802442,11,3,1,3734787369763,0,2,9,-2661306830652,3,27904203663,13,3,1,2840347628628,0,2,9,22012392753,5,27904203663,15,4,1,3727449905512,0,3,13,-3548409107536,11,29349857004,7,37205604884,23,4]) ++ ([1,262356533074,0,1,7,13897579094636,31,5,1,253055131853,0,2,23,46507006105,15,17371973868295,35,3,1,3503744630662,0,1,3,721032420966,39,4,1,3496407166411,0,2,35,29349857004,7,961376561288,43,4,1,3494443229441,0,2,35,37205604884,11,961376561288,47,5,1,3487105765190] ++ [0,3,43,36687321255,39,46507006105,15,1201720701610,55,5,1,22012392752,0,2,39,17371973868295,23,1201720701610,63,6,1,12710991531,0,3,55,55808407326,47,20846368641954,31,1442064841932,73,3,1,3127002371894,0,1,9,-837951837045,75,4,1,4014104648778,0,2,73,-3548409107536,11,-1117269116060])) ++ (([77,4,1,3119664907643,0,2,73,29349857004,13,-1117269116060,79,5,1,4006767184527,0,3,77,-4435511384420,75,36687321255,15,-1396586395075,95,6,1,532372410868,0,2,79,20846368641954,31,-1675903674090,107,5,1,3773760508456,0,2,75,1201720701610,43,-1396586395075,111,6,1,3766423044205,0,3] ++ [107,44024785506,79,1442064841932,47,-1675903674090,127,7,1,292028270546,0,3,111,24320763415613,95,1682408982254,63,-1955220953105,201,4,1,2834974101348,0,1,73,1168113082184,203,5,1,3722076378232,0,2,201,-4435511384420,75,1460141352730,205,5,1,2827636637097,0,2,201,36687321255,77,1460141352730,207,6]) ++ ([1,3714738913981,0,3,205,-5322613661304,203,44024785506,79,1752169623276,223,7,1,240344140322,0,2,207,24320763415613,95,2044197893822,235,6,1,3481732237910,0,2,203,1442064841932,107,1752169623276,239,7,1,3474394773659,0,3,235,51362249757,207,1682408982254,111,2044197893822,255,8,1,0,0,3] ++ [239,27795158189272,223,1922753122576,127,2336226164368])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,201,203,205,207,223,235,239,255],34,255,-16079704668693,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1955275018348,0,11973160838065,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,201,203,205,207,223,235,239,255]⟩] [⟨1,2856986494100,0,12889481512685,[(0, -901711475752)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,201,203,205,207,223,235,239,255]⟩]) (HAppend.hAppend [⟨2,1947937554097,0,11965823373814,[(0, 7337464251)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] [⟨3,3744088770984,0,15558125807588,[(2, -3592302433774),(1, -1774204553768)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2849649029849,0,12874806584183,[(1, 14674928502)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3736751306733,0,15536113414835,[(5, -2661306830652),(3, 22012392753)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2847685092879,0,15668647206707,[(1, 18602802442)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,201,203,205,207,223,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3734787369763,0,19224393778494,[(9, -2661306830652),(3, 27904203663)],[11,15,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2840347628628,0,15646634813954,[(9, 22012392753),(5, 27904203663)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3727449905512,0,19195043921490,[(13, -3548409107536),(11, 29349857004),(7, 37205604884)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,262356533074,0,1638534320199,[(7, 13897579094636)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,253055131853,0,1823070053195,[(23, 46507006105),(15, 17371973868295)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3503744630662,0,17838137343888,[(3, 721032420966)],[35,39,43,47,55,63,107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3496407166411,0,17808787486884,[(35, 29349857004),(7, 961376561288)],[39,47,55,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3494443229441,0,21264061174472,[(35, 37205604884),(11, 961376561288)],[43,47,63,107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3487105765190,0,21227373853217,[(43, 36687321255),(39, 46507006105),(15, 1201720701610)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,22012392752,0,436813618589,[(39, 17371973868295),(23, 1201720701610)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,12710991531,0,381005211263,[(55, 55808407326),(47, 20846368641954),(31, 1442064841932)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,3127002371894,0,20407158130936,[(9, -837951837045)],[73,75,77,79,95,107,111,127,201,203,205,207,223,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4014104648778,0,24850006979607,[(73, -3548409107536),(11, -1117269116060)],[75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,3119664907643,0,20377808273932,[(73, 29349857004),(13, -1117269116060)],[77,79,95,111,127,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4006767184527,0,24813319658352,[(77, -4435511384420),(75, 36687321255),(15, -1396586395075)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,532372410868,0,3966951016398,[(79, 20846368641954),(31, -1675903674090)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨23,3773760508456,0,26701014365487,[(75, 1201720701610),(43, -1396586395075)],[107,111,127,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,3766423044205,0,26656989579981,[(107, 44024785506),(79, 1442064841932),(47, -1675903674090)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,292028270546,0,2336226164368,[(111, 24320763415613),(95, 1682408982254),(63, -1955220953105)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 73 (default : Site)) [⟨26,2834974101348,0,20957590198140,[(73, 1168113082184)],[201,203,205,207,223,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,3722076378232,0,26287541323695,[(201, -4435511384420),(75, 1460141352730)],[203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,2827636637097,0,20920902876885,[(201, 36687321255),(77, 1460141352730)],[205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,3714738913981,0,26243516538189,[(205, -5322613661304),(203, 44024785506),(79, 1752169623276)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,240344140322,0,1922753122576,[(207, 24320763415613),(95, 2044197893822)],[223,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨31,3481732237910,0,27846520439029,[(203, 1442064841932),(107, 1752169623276)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,3474394773659,0,27795158189272,[(235, 51362249757),(207, 1682408982254),(111, 2044197893822)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 27795158189272),(223, 1922753122576),(127, 2336226164368)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,201,203,205,207,223,235,239]⟩
def initial : Sparse.Cells := [(33, 235, 1344129610469980),(32, 80, -1434819820616155),(31, 14, -251811250595822),(30, 50, 102981272638170),(29, 24, -476483457179815),(28, 4, -66101132233113),(27, 5, -97917181806886),(26, 1, -16632652096864),(25, 105, 110914099918765),(24, 42, -833478311451736),(23, 9, -176873919608080),(22, 26, -57382737396099),(21, 15, -317677356771270),(20, 3, -53885591515694),(19, 4, -82689583736522),(18, 1, -17800765179048),(17, 37, 8903627037135),(16, 8, -17886254561448),(15, 18, -330787964637300),(14, 5, -92008286702623),(13, 5, -92039709694143),(12, 2, -36978225494497),(11, 11, -33965969839149),(10, 3, -16311576313610),(9, 8, -156769705490214),(8, 2, -33879637961530),(7, 3, -57988602101758),(6, 1, -16962813342003),(5, 3, -58004313597518),(4, 1, -16966741215943),(3, 2, -38420290336429),(2, 1, -16072367204442),(1, 1, -16981416144445),(0, 1, -16079704668693)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,14,[]⟩,⟨7,13,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,66,[1,2,3,18,19,30,31,32,44,45,46]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨201,0,[]⟩,⟨203,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04273

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04273

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04273

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04273

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04273

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04273

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04273

namespace NOTTKernel.R04273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,73],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04273
