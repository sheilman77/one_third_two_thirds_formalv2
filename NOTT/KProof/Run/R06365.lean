import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002321159817,[],[[365156091017800000,0,1,2],[64074916714300000,0,3,4],[233464074634000000,0,5,6],[297295234724200000,0,6,7],[277884085100000,4,6,7],[397317988247000000,27,8688],[2901449770000000,1,0],[2901449770000000,1,1],[2901449770000000,1,2],[2901449770000000,1,3],[2901449770000000,1,4],[2901449770000000,1,5],[2901449770000000,1,6],[2901449770000000,1,7]]⟩
def wire : List Int := (([8,6,-6667907685338,26,0,0,0,399639148061,-2383907929482,0,1,1,0,399349003084,-2383907929482,1,0,290144977,2,1,1,399349003084,0,1,0,290144977,3,2,1,399058858107,0,2,2,580289954,1,580289954,5,2,1,399058858107,-2383907929482,1,1,3652141200132,7,3,1,398768713130] ++ ([0,2,5,870434931,3,870434931,9,2,1,399261157721,-2383907929482,1,1,175690726,11,3,1,398971012744,0,2,9,870434931,3,263536089,13,3,1,398971012744,-2383907929482,2,9,3652431345109,5,263536089,15,4,1,398680867767,0,3,13,1160579908,11,1160579908,7,351381452,23,4] ++ [1,398680867767,0,1,7,641100548595,31,5,1,398593022404,0,2,23,439226815,15,439226815,55,5,1,398390722790,0,1,23,1450724885,63,6,1,398302877427,0,2,55,527072178,31,1740869862,73,3,1,395989872280,-2383907929482,1,9,2344454602663,75,4,1,395699727303,0,2])) ++ ([73,1160579908,11,2347725888104,77,4,1,395699727303,-2383907929482,2,73,3652721490086,13,2347725888104,79,5,1,395409582326,0,3,77,1450724885,75,1450724885,15,2350997173545,95,6,1,395321736963,0,2,79,527072178,31,2354268458986,127,7,1,395031591986,0,2,95,2031014839,63,22898998087,151,5] ++ ([1,3649275781,0,1,23,4948110307172,159,6,1,3561430418,0,2,151,527072178,31,5343141899158,183,6,1,3359130804,0,2,151,1740869862,55,5343141899158,191,7,1,3271285441,0,3,183,614917541,159,2031014839,63,5738173491144,223,7,1,290144977,0,2,159,2357539744427,95,2765221143902] ++ [255,8,1,0,0,3,223,2321159816,191,26170283528,127,3160252735888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,151,159,183,191,223,255],26,255,-6667907685338,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,399639148061,-2383907929482,3187424081966,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,399349003084,-2383907929482,3187133936989,[(0, 290144977)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,151,159,183,191,223,255]⟩] [⟨2,399349003084,0,3187133936989,[(0, 290144977)],[2,3,7,11,15,23,31,55,63,75,79,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,399058858107,0,3186553647035,[(2, 580289954),(1, 580289954)],[3,7,11,15,23,31,55,63,75,79,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,399058858107,-2383907929482,3186553647035,[(1, 3652141200132)],[5,7,13,15,23,31,55,63,77,79,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,398768713130,0,3185683212104,[(5, 870434931),(3, 870434931)],[7,15,23,31,55,63,79,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,399261157721,-2383907929482,3187362845491,[(1, 175690726)],[9,11,13,15,31,63,73,75,77,79,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,398971012744,0,3186492410560,[(9, 870434931),(3, 263536089)],[11,15,31,63,75,79,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,398971012744,-2383907929482,3186492410560,[(9, 3652431345109),(5, 263536089)],[13,15,31,63,77,79,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,398680867767,0,3185331830652,[(13, 1160579908),(11, 1160579908),(7, 351381452)],[15,31,63,79,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,398680867767,0,3185129531038,[(7, 641100548595)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,398593022404,0,3184892603837,[(23, 439226815),(15, 439226815)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,398390722790,0,3183678806153,[(23, 1450724885)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,398302877427,0,3183151733975,[(55, 527072178),(31, 1740869862)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨14,395989872280,-2383907929482,2770680680689,[(9, 2344454602663)],[73,75,77,79,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,395699727303,0,2769520100781,[(73, 1160579908),(11, 2347725888104)],[75,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,395699727303,-2383907929482,2769520100781,[(73, 3652721490086),(13, 2347725888104)],[77,79,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,395409582326,0,2768069375896,[(77, 1450724885),(75, 1450724885),(15, 2350997173545)],[79,95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,395321736963,0,2767542303718,[(79, 527072178),(31, 2354268458986)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,395031591986,0,3160252735888,[(95, 2031014839),(63, 22898998087)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,3649275781,0,28526070931,[(23, 4948110307172)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3561430418,0,28201298367,[(151, 527072178),(31, 5343141899158)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,3359130804,0,26785201069,[(151, 1740869862),(55, 5343141899158)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3271285441,0,26170283528,[(183, 614917541),(159, 2031014839),(63, 5738173491144)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,290144977,0,2321159816,[(159, 2357539744427),(95, 2765221143902)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 2321159816),(191, 26170283528),(127, 3160252735888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(25, 114, 30068750006331),(24, 40, 33588441036308),(23, 34, 13622426339118),(22, 6, 2036055622301),(21, 14, 2407604098463),(20, 3, 420693031051),(19, 40, -144534862837207),(18, 26, -73720469225585),(17, 15, -42836097317241),(16, 3, -9156761077790),(15, 4, -17278767846092),(14, 1, -6706895176454),(13, 14, -71187785970654),(12, 3, -14419285715810),(11, 11, -56789231039860),(10, 3, -14423637890465),(9, 8, -42370424644360),(8, 2, -10798039167630),(7, 3, -20000118843340),(6, 1, -9051349779117),(5, 3, -16346939536250),(4, 1, -5399384269711),(3, 2, -13334074500814),(2, 1, -6667617540361),(1, 1, -9051525469843),(0, 1, -9051815614820)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,148,[]⟩]
def batchB001 : List Choice := [⟨3,87,[]⟩]
def batchB002 : List Choice := [⟨5,39,[]⟩,⟨7,24,[]⟩]
def batchB004 : List Choice := [⟨9,67,[]⟩,⟨11,20,[]⟩]
def batchB006 : List Choice := [⟨13,17,[]⟩,⟨15,11,[]⟩,⟨23,12,[]⟩,⟨31,6,[]⟩,⟨55,4,[3]⟩,⟨63,3,[2]⟩,⟨73,6,[]⟩,⟨75,2,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 114037713528418357249346199140324433324134769130547876851022416257932378161718520799695729862872752054509813208911945406981120388482337446695031604623741103553582344018384434476622904812846934877676987042955377703438754707955025066463400792386659531116251732375264260850185924995317657870284862875715159439530045320711936840636882124548604525891919136384608545879306030667242252471608809330216895519591179753892620583776442439062145871678495238051883331683559237103180176600792235783726785082351587443735031580777052312348203764683397773477253923229227531341461839958827131154184276302708250681881872497937682931205349412684718095997153573765145)] 13 691706425497965451214105171457589110642690)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 15, 61121664465544107869087445112891380372482161631136745939754266958234563178949202432944314940169011131070705936000266067539880179937672893187398302518457498387900025576082630850710593152999650800463388892019800801735722782630133140839566323897369370778553472684214660794421283616106455037284790643291234009644313090422705531884363236902491294386578716252206586231901190137374207896780888545672253432135790688898420779893066419647244438864500633939568199445621581179036185539287376545232678207513)] 2 129079),(Sparse.frame 126 [(4503599627370496, 15, 2009486388026171263562918799832521967671815493796588762723731317683527616852044627582781926239618284431496547849671577326211713459015109565363054960330595582151449992975601468021394718895507057578712001791674821671983410753499791681380372860175788453595850812475074202811022908638700757032708223630898472003619949735815110587187380911522326258944719953807630091863490841463772640339650870893923819291962827639579762380592752915904746630076711350205548853319555012429618128564796427675451132892822283275878375605469209)] 8 19198709996513992573499407),(Sparse.frame 127 [(2251799813685248, 19, 114037713528418357249346199140324433324134769130547876851022416257932378161718520799695729862872752054509813208911945406981120388482337446695031604623741103553582344018384434476622904812846934877676987042955377703438754707955025066463400792386659531116251732375264260850185924995317657870284862875715159439530045320711936840636882124548604525891919136384608545879306030667242252471608809330216895519591179753892620583776442439062145871678495238051883331683559237103180176600792235783726785082351587443735031580777052312348203764683397773477253923229227531341461839958827131154184276302708250681881872497937682931205349412684718095997153573765145)] 10 80525226134104357475194285094923)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 148 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 52 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R06365

namespace NOTTKernel.R06365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06365
