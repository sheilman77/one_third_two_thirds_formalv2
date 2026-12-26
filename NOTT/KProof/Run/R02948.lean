import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001879354256,[],[[464665354028800000,0,2,3],[508849844423300000,0,3,4],[1387380211320000000,1,6],[1265798329110000000,1,7],[2349192820000000,1,0],[2349192820000000,1,1],[2349192820000000,1,2],[2349192820000000,1,3],[2349192820000000,1,4],[2349192820000000,1,5]]⟩
def wire : List Int := (([8,2,-5600107566211,24,0,0,0,266727369735,0,0,1,1,0,266492450453,0,1,0,234919282,2,1,1,266492450453,0,1,0,234919282,3,2,1,266257531171,0,2,2,469838564,1,469838564,5,2,1,266257531171,0,1,1,469838564,7,3,1,266022611889] ++ [0,2,5,704757846,3,704757846,9,2,1,266257531171,0,1,1,4647123378852,11,3,1,266022611889,0,2,9,704757846,3,4647358298134,13,3,1,266022611889,0,2,9,704757846,5,704757846,15,4,1,265787692607,0,3,13,939677128,11,939677128,7,939677128,19,3]) ++ ([1,266022611889,0,1,3,5089203202079,23,4,1,265787692607,0,2,19,939677128,7,5089438121361,27,4,1,265787692607,0,2,19,4647593217416,11,939677128,31,5,1,265552773325,0,3,27,1174596410,23,1174596410,15,1174596410,39,4,1,265787692607,0,1,7,939677128,47,5] ++ ([1,265552773325,0,2,39,1174596410,15,1174596410,55,5,1,265552773325,0,2,39,5089673040643,23,1174596410,63,6,1,265317854043,0,3,55,1409515692,47,1409515692,31,1409515692,87,5,1,127049671475,0,1,23,693690105660,95,6,1,126814752193,0,2,87,1409515692,31,832428126792] ++ [119,6,1,126814752193,0,2,87,1409515692,55,832428126792,127,7,1,126579832911,0,3,119,1644434974,95,1644434974,63,971166147924,191,7,1,138738021132,0,1,63,886058830377,255,8,1,0,0,2,191,1109904169056,127,1012638663288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,191,255],24,255,-5600107566211,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,266727369735,0,1850235014284,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,191,255]⟩] [⟨1,266492450453,0,1850000095002,[(0, 234919282)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,266492450453,0,1850000095002,[(0, 234919282)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,266257531171,0,1849530256438,[(2, 469838564),(1, 469838564)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,266257531171,0,1849530256438,[(1, 469838564)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,266022611889,0,1848825498592,[(5, 704757846),(3, 704757846)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,266257531171,0,1849530256438,[(1, 4647123378852)],[9,11,13,15,27,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,266022611889,0,1848825498592,[(9, 704757846),(3, 4647358298134)],[11,15,27,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,266022611889,0,1848825498592,[(9, 704757846),(5, 704757846)],[13,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,265787692607,0,1847885821464,[(13, 939677128),(11, 939677128),(7, 939677128)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,266022611889,0,1710322396742,[(3, 5089203202079)],[19,23,27,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,265787692607,0,1709382719614,[(19, 939677128),(7, 5089438121361)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,265787692607,0,1847885821464,[(19, 4647593217416),(11, 939677128)],[27,31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,265552773325,0,1846711225054,[(27, 1174596410),(23, 1174596410),(15, 1174596410)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,265787692607,0,1986388923314,[(7, 939677128)],[39,47,55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,265552773325,0,1985214326904,[(39, 1174596410),(15, 1174596410)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,265552773325,0,1846711225054,[(39, 5089673040643),(23, 1174596410)],[55,63,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,265317854043,0,1983804811212,[(55, 1409515692),(47, 1409515692),(31, 1409515692)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,127049671475,0,1015692613954,[(23, 693690105660)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,126814752193,0,1014283098262,[(87, 1409515692),(31, 832428126792)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,126814752193,0,1014283098262,[(87, 1409515692),(55, 832428126792)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,126579832911,0,1012638663288,[(119, 1644434974),(95, 1644434974),(63, 971166147924)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,138738021132,0,1109904169056,[(63, 886058830377)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 1109904169056),(127, 1012638663288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,191]⟩
def initial : Sparse.Cells := [(23, 110, 39328359113502),(22, 37, -37503298256505),(21, 73, -38157419305089),(20, 13, 3523940813322),(19, 23, -7386232270209),(18, 5, 922150882510),(17, 37, -70287474980454),(16, 8, -4064682661984),(15, 11, -42975807385639),(14, 3, -16793275120173),(13, 18, -23299137013435),(12, 5, 5421472722951),(11, 5, -2546299645790),(10, 2, -1020399212572),(9, 8, -26195452825976),(8, 2, -6550742560750),(7, 3, -2856133530693),(6, 1, -952749268077),(5, 3, -16796094151557),(4, 1, -5599402808365),(3, 2, -11198805616730),(2, 1, -5599872646929),(1, 1, -5599872646929),(0, 1, -5600107566211)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,40,[]⟩]
def hB002P00000_1 : List Nat := [66,67,87]
def hB002P00000_2 : List Nat := [106]
def batchB002 : List Choice := [⟨5,131,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,16,[]⟩,⟨15,7,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 16, 18786940517494525069936134942636656845545706152218766940983676961381393433206787371913932548177046765357450825300017547975083808399714719280454702628919404251019065376438641657093353311322090521542001093139094204906475281456725246103613895536865474221911975184102335118349539696048105579498560014066935502867214055551344873083385988252100488095544209643270409483522170694400129729694825169188347362260473351678183193920067401017583048897206573095494004989303065056688092416422403077750532119054737926419490700733133302980631)] 10 39948022688047399734827875842053)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 8, 230354151496684994475643568674155176731485428634724486704575358339402125434592299734807597597451696411841760338427741553636020462741371447413096177975013258242083495668062793023865852492412646463259643856123208567638256105020765153610257422782113304675535318603259821627330583)] 2 391231),(Sparse.frame 126 [(2251799813685248, 9, 13163901585350410997163948812288527589569436638074017158063729089240849146470221425628580275916582725253019047847240945552749164815625659230911670951709633969495446667079000375470954612390308320212765630150930075118876796791180206838728708330720525171668247939884323987223900509540133670371265749221011479)] 4 1640941844511),(Sparse.frame 127 [(562949953421312, 16, 18786940517494525069936134942636656845545706152218766940983676961381393433206787371913932548177046765357450825300017547975083808399714719280454702628919404251019065376438641657093353311322090521542001093139094204906475281456725246103613895536865474221911975184102335118349539696048105579498560014066935502867214055551344873083385988252100488095544209643270409483522170694400129729694825169188347362260473351678183193920067401017583048897206573095494004989303065056688092416422403077750532119054737926419490700733133302980631)] 7 4650561917578731632655)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 131 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 35 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02948

namespace NOTTKernel.R02948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02948
