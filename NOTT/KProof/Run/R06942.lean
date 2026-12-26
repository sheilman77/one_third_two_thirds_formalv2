import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,15,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003737571687,[],[[410817762795900000,0,3,4],[534774572148200000,0,4,5],[27203832527900000000,25,7,20,173],[4671964610000000,1,0],[4671964610000000,1,1],[4671964610000000,1,2],[4671964610000000,1,3],[4671964610000000,1,4],[4671964610000000,1,5],[4671964610000000,1,6],[4671964610000000,1,7]]⟩
def wire : List Int := (([8,1,-7883606829131,22,0,0,0,547814222246,0,0,1,1,1,547347025785,0,1,0,467196461,2,1,1,547347025785,0,1,0,467196461,3,2,1,546879829324,0,2,2,934392922,1,934392922,5,2,1,546879829324,0,1,1,934392922,7,3,1,546412632863] ++ [0,2,5,1401589383,3,1401589383,11,3,1,546412632863,0,1,3,1401589383,15,4,1,545945436402,0,2,11,1868785844,7,1868785844,21,3,1,546412632863,0,1,5,4109579217342,23,4,1,545945436402,0,2,21,1868785844,7,4110046413803,31,5,1,545478239941,0,2]) ++ ([23,2335982305,15,2335982305,39,4,1,545945436402,0,1,7,5349614507326,47,5,1,545478239941,0,2,39,2335982305,15,5350081703787,55,5,1,545478239941,0,2,39,4110513610264,23,2335982305,63,6,1,545011043480,0,3,55,2803178766,47,2803178766,31,2803178766,79,5,1,545478239941] ++ ([0,1,15,2335982305,95,6,1,545011043480,0,2,79,2803178766,31,2803178766,111,6,1,545011043480,0,2,79,5350548900248,47,2803178766,127,7,1,544543847019,0,3,111,3270375227,95,3270375227,63,3270375227,183,6,1,934392922,0,1,55,3267263082114,191,7,1,467196461] ++ [0,2,183,3270375227,63,3811806929133,255,8,1,0,0,2,191,3737571688,127,4356350776152])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,183,191,255],22,255,-7883606829131,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,547814222246,0,3825355626502,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] [⟨1,547347025785,0,3824888430041,[(0, 467196461)],[1,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,547347025785,0,3824888430041,[(0, 467196461)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,546879829324,0,3823954037119,[(2, 934392922),(1, 934392922)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,546879829324,0,3823954037119,[(1, 934392922)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,546412632863,0,3822552447736,[(5, 1401589383),(3, 1401589383)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,546412632863,0,3822552447736,[(3, 1401589383)],[11,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,545945436402,0,3820683661892,[(11, 1868785844),(7, 1868785844)],[15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,546412632863,0,3278475797178,[(5, 4109579217342)],[21,23,31,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,545945436402,0,3276607011334,[(21, 1868785844),(7, 4110046413803)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,545478239941,0,3818347679587,[(23, 2335982305),(15, 2335982305)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,545945436402,0,3820683661892,[(7, 5349614507326)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,545478239941,0,3818347679587,[(39, 2335982305),(15, 5350081703787)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,545478239941,0,3274271029029,[(39, 4110513610264),(23, 2335982305)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,545011043480,0,3815544500821,[(55, 2803178766),(47, 2803178766),(31, 2803178766)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,545478239941,0,4362424330145,[(15, 2335982305)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,545011043480,0,4359621151379,[(79, 2803178766),(31, 2803178766)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,545011043480,0,4359621151379,[(79, 5350548900248),(47, 2803178766)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,544543847019,0,4356350776152,[(111, 3270375227),(95, 3270375227),(63, 3270375227)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,934392922,0,7007946915,[(55, 3267263082114)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,467196461,0,3737571688,[(183, 3270375227),(63, 3811806929133)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 3737571688),(127, 4356350776152)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(21, 82, 29946973147937),(20, 31, 19085448846277),(19, 7, 12535129959445),(18, 51, -211428230004420),(17, 13, -32838649765584),(16, 14, -93800429336464),(15, 5, -39382994411080),(14, 24, -84955940038949),(13, 7, -10335711615353),(12, 8, -20230825285872),(11, 3, -7593567429117),(10, 9, -54456679428108),(9, 4, -15083028946248),(8, 1, -3772626022406),(7, 5, -39394674322605),(6, 2, -15761607300730),(5, 3, -23642410951095),(4, 1, -7882205239748),(3, 2, -15764410479496),(2, 1, -7883139632670),(1, 1, -7883139632670),(0, 1, -7883606829131)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,100,[]⟩]
def batchB001 : List Choice := [⟨2,89,[]⟩]
def batchB002 : List Choice := [⟨3,50,[]⟩,⟨5,28,[]⟩]
def batchB004 : List Choice := [⟨7,18,[]⟩,⟨11,18,[]⟩,⟨15,10,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 20, 761916349644721885041161619542068978377557350423002823936728096995376332725636760382830681685092224209095092379231969898528584517289290902324448062931623862832307015903434731062573732286098635662062562499721871815979277330741299922320213631187034392926929455035722556188526573195745446090434710984580628426825952364414437433547521067557122947345374387286743057604632310761737134661252273907678690086421658734466153088517920583843180807910318673797824390239902971425141873918924363765045797546617032467741510943154992844529377240200512372812996504895997066961541887410280565586660022449074782621410871625363908753186683184718415629229176416926178331875598157843322617920809997938143869222933)] 11 123367132186423687499175318024886273)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 20, 761916349644721885041161619542068978377557350423002823936728096995376332725636760382830681685092224209095092379231969898528584517289290902324448062931623862832307015903434731062573732286098635662062562499721871815979277330741299922320213631187034392926929455035722556188526573195745446090434710984580628426825952364414437433547521067557122947345374387286743057604632310761737134661252273907678690086421658734466153088517920583843180807910318673797824390239902971425141873918924363765045797546617032467741510943154992844529377240200512372812996504895997066961541887410280565586660022449074782621410871625363908753186683184718415629229176416926178331875598157843322617920809997938143869222933)] 2 194639)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 100 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R06942

namespace NOTTKernel.R06942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,15,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06942
