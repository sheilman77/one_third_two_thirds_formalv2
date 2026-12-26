import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003864293951,[],[[244140817197000000,0,3,4],[331153614415900000,0,4,5],[383788587733600000,0,5,6],[155392426430000,7,5,6],[19681528194600000000,25,6,20,157],[5520419930000000,1,0],[5520419930000000,1,1],[5520419930000000,1,2],[5520419930000000,1,3],[5520419930000000,1,4],[5520419930000000,1,5],[5520419930000000,1,6]]⟩
def wire : List Int := (([7,1,-6305995689007,21,0,0,0,397494857842,0,0,1,1,1,396942815849,0,1,0,552041993,2,1,1,396942815849,0,1,0,552041993,3,2,1,396390773856,0,2,2,1104083986,1,1104083986,5,2,1,396390773856,0,1,1,1104083986,7,3,1,399701010622] ++ [0,2,5,-9930710298,3,-9930710298,15,4,1,399148968629,0,1,7,2208167972,23,4,1,399148968629,0,1,7,2443616339942,31,5,1,398596926636,0,2,23,2760209965,15,2760209965,39,4,1,379747447228,0,1,7,3391350397735,47,5,1,379195405235,0,2,39,2760209965]) ++ ([15,3411303961129,55,5,1,379195405235,0,2,39,2444168381935,23,99767816970,63,6,1,378643363242,0,3,55,3312251958,47,3312251958,31,119721380364,71,4,1,21057647380,0,1,7,5352459330304,79,5,1,20505605387,0,2,71,2760209965,15,5731102693546,87,5,1,20505605387,0,2] ++ ([71,2444168381935,23,5731102693546,95,6,1,19953563394,0,3,87,3312251958,79,3312251958,31,6109746056788,103,5,1,1104083986,0,2,71,3411303961129,39,1893216816210,111,6,1,552041993,0,3,103,3312251958,79,3431257524523,47,2271860179452,119,6,1,552041993,0,3,103,2444720423928,87,119721380364] ++ [55,2271860179452,127,7,1,0,0,4,119,3864293951,111,3864293951,95,139674943758,63,2650503542694])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127],21,127,-6305995689007,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,397494857842,0,2766918716676,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,396942815849,0,2766366674683,[(0, 552041993)],[1,3,5,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,396942815849,0,2766366674683,[(0, 552041993)],[2,3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨3,396390773856,0,2765262590697,[(2, 1104083986),(1, 1104083986)],[3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,396390773856,0,2765262590697,[(1, 1104083986)],[5,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,399701010622,0,2775193300995,[(5, -9930710298),(3, -9930710298)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,399148968629,0,2772985133023,[(7, 2208167972)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,399148968629,0,2375492290373,[(7, 2443616339942)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,398596926636,0,2770224923058,[(23, 2760209965),(15, 2760209965)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,379747447228,0,1900393362119,[(7, 3391350397735)],[39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,379195405235,0,2275724473403,[(39, 2760209965),(15, 3411303961129)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,379195405235,0,2275724473403,[(39, 2444168381935),(23, 99767816970)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,378643363242,0,2650503542694,[(55, 3312251958),(47, 3312251958),(31, 119721380364)],[63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,21057647380,0,145747405681,[(7, 5352459330304)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,20505605387,0,142987195716,[(71, 2760209965),(15, 5731102693546)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,20505605387,0,123585674315,[(71, 2444168381935),(23, 5731102693546)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,19953563394,0,139674943758,[(87, 3312251958),(79, 3312251958),(31, 6109746056788)],[95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1104083986,0,7176545909,[(71, 3411303961129),(39, 1893216816210)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,552041993,0,3864293951,[(103, 3312251958),(79, 3431257524523),(47, 2271860179452)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,552041993,0,3864293951,[(103, 2444720423928),(87, 119721380364),(55, 2271860179452)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 3864293951),(111, 3864293951),(95, 139674943758),(63, 2650503542694)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(20, 72, 48924027491580),(19, 18, 30556687545657),(18, 18, 16415165747628),(17, 6, 4259369876178),(16, 18, 11575024670430),(15, 6, 10028418597225),(14, 6, -4620030434595),(13, 3, -2885432829066),(12, 18, -59985177810507),(11, 6, -12748912830210),(10, 6, -17462753429553),(9, 3, -8768759626773),(8, 6, -30531586856424),(7, 3, -11611961800152),(6, 3, -18936186316062),(5, 3, -18942810819978),(4, 1, -6304339563028),(3, 2, -12608679126056),(2, 1, -6305443647014),(1, 1, -6305443647014),(0, 1, -6305995689007)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [63,68,69,70,71,75,76,77,78,79,81,82,83,84,85,86,88,89,90,91,92,93]
def hB000P00000_2 : List Nat := [97,98,99,100,101,102,103,105,106,107,108,109,110]
def batchB000 : List Choice := [⟨1,113,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def hB001P00000_1 : List Nat := [52,57,58,59,60,64,65,66,67,68,72,73,74,75,76,77,81,82,83,84,85,86,87,89,90,91,92,93,94,95]
def hB001P00000_2 : List Nat := [97,98,99,100,101,102,103]
def batchB001 : List Choice := [⟨2,104,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,78,[23,28,29,30,31,35,36,37,38,39,40,42,43,44,45,46,47,51,52,53,54,55,56,57,59,60,61,62,63,64,65,69,70,71,72,73,74,75]⟩]
def batchB003 : List Choice := [⟨5,78,[21,26,27,28,29,33,34,35,36,37,38,42,43,44,45,46,47,48,50,51,52,53,54,55,56,60,61,62,63,64,65,66,67,69,70,71,72,73,74,75]⟩]
def batchB004 : List Choice := [⟨7,74,[15,20,21,22,23,29,30,31,32,33,34,38,39,40,41,42,43,44,48,49,50,51,52,53,54,55,57,58,59,60,61,62,63,64,66,67,68,69,70,71,72,73]⟩]
def batchB005 : List Choice := [⟨15,21,[6,8,11,13,14,15,16,17,18,19,20]⟩,⟨23,5,[4]⟩,⟨31,5,[4]⟩,⟨39,3,[1]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩]
def hB012P00000_1 : List Nat := (steps [(8,79,0,31820439909142753220220169688000923471563740784966207365865360763163209)])
def hB012P00000_2 : List Nat := (steps [(128,61,0,5436856116685480760925043587444430207714937437841281207182666008597743593790127093443776732432213626908386268595888356285497569)])
def batchB012 : List Choice := [⟨71,177,(HAppend.hAppend hB012P00000_1 hB012P00000_2)⟩]
def batchB013 : List Choice := [⟨79,59,(steps [(4,49,0,186108507183778000736766743893)])⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB012 batchB013)))⟩
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 782110954426733688399673657502707844277819188840358686499290294667238512292653148700665697128260516149088887325635126511910562739910975954422631721456241487723100961605940353558219225043417939727454688199092672384136466275558952852972020591026445515027936763360226203694777913059724277951470930967607224609510348567883147304902396835692968041786523708537375672883909609469188075435660839424674959684907069488953526438744770584936555572748659212755341604958551995968790336638389970416714629393478037093408765802499411794414006695827351628691924668707237673879710052835796893198323364203361101311731529449576704180340020213473955676180)] 13 430305743977018140992732501323753004734465)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 8, 27957937628803047189086616869243465777231897575073774623923205978001479181729268922109056657724470415549258520996364248705754480164609950615663081632558805483130141591264102425648036346489577842101098185391439106218108478978507529214482340595157931740818462606140944261562388)] 1 79),(Sparse.frame 127 [(1125899906842624, 19, 782110954426733688399673657502707844277819188840358686499290294667238512292653148700665697128260516149088887325635126511910562739910975954422631721456241487723100961605940353558219225043417939727454688199092672384136466275558952852972020591026445515027936763360226203694777913059724277951470930967607224609510348567883147304902396835692968041786523708537375672883909609469188075435660839424674959684907069488953526438744770584936555572748659212755341604958551995968790336638389970416714629393478037093408765802499411794414006695827351628691924668707237673879710052835796893198323364203361101311731529449576704180340020213473955676180)] 1 79)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 113 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 301258181392745433444871648949149363515194437123842297159406865421389919296700063079197342661781042611065702528787893409295518282553545328433455515120721945995215497485969431461284027388181425356550186476322340017734257355894541398567225517963683490540190433925984740890410250241987894827400896496306111883917974931613823553195455565448096031875773533443359973398447044363405271494064284424696185072903471531532741575651279698048693149720838402991495311343837783888068648989353002532972901936140681495442163967112643554068829328743632140661173119121110587248409437518753498062967646466398681078366228)] 12 210110226551278389156607666661988767746)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 301258181392745433444871648949149363515194437123842297159406865421389919296700063079197342661781042611065702528787893409295518282553545328433455515120721945995215497485969431461284027388181425356550186476322340017734257355894541398567225517963683490540190433925984740890410250241987894827400896496306111883917974931613823553195455565448096031875773533443359973398447044363405271494064284424696185072903471531532741575651279698048693149720838402991495311343837783888068648989353002532972901936140681495442163967112643554068829328743632140661173119121110587248409437518753498062967646466398681078366228)] 1 79)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 104 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB012P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 8, 315728241150880479996820142923366753109570903990098627808122168901810142011129316587871625421229764061443709380181812548955382483573175761811434052986220421035181576093063474879841407954843415584197305240185370159890380678076323871698493654038454107961878593556)] 2 161863)]
theorem rootB012 : Sparse.beginGate view 71 = some sB012P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB012P00000_1 : Sparse.Jobs := [(Sparse.frame 122 [(4503599627370496, 4, 11757492367099929571898473279568385712055350169133000273374783417947002668282650523875079750720675897989570540273418712203851218335006740)] 1 79),(Sparse.frame 127 [(562949953421312, 8, 315728241150880479996820142923366753109570903990098627808122168901810142011129316587871625421229764061443709380181812548955382483573175761811434052986220421035181576093063474879841407954843415584197305240185370159890380678076323871698493654038454107961878593556)] 1 79)]
theorem passB012P00000_1 : Sparse.Segment view sB012P00000_0 0 hB012P00000_1 sB012P00000_1 96 :=
  Sparse.segment view sB012P00000_0 0 hB012P00000_1 sB012P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB012P00000_2 : Sparse.Segment view sB012P00000_1 96 hB012P00000_2 [] 177 :=
  Sparse.segment view sB012P00000_1 96 hB012P00000_2 [] 81 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 71 rootB012 (Sparse.join passB012P00000_1 passB012P00000_2)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB012 passB013)))
end NOTTKernel.R07669

namespace NOTTKernel.R07669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07669
