import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004540560831,[],[[356051840924100000,0,1,2],[259983332966600000,0,3,4],[204391698364600000,0,6,7],[81973972560800000,4,1,2],[15625182623000000,4,6,7],[819739725608000000,27,8688],[5675701040000000,1,0],[5675701040000000,1,1],[5675701040000000,1,2],[5675701040000000,1,3],[5675701040000000,1,4],[5675701040000000,1,5],[5675701040000000,1,6],[5675701040000000,1,7]]⟩
def wire : List Int := (([8,6,-9506707790769,24,0,0,0,883957338461,-4918438353648,0,1,1,0,943066820382,-4918438353648,1,0,-59109481921,2,1,1,3972990725,0,1,0,879984347736,3,2,1,63082472646,0,2,2,-118218963842,1,1759968695472,5,2,1,1702561923862,-4918438353648,1,1,2041528202281,7,3,1,822577576126] ++ [0,2,5,2639953043208,3,-2278485310440,9,2,1,942499250278,-4918438353648,1,1,1135140208,11,3,1,62514902542,0,2,9,2639953043208,3,1702710312,13,3,1,1701994353758,-4918438353648,2,9,1282033098801,5,1702710312,15,4,1,822010006022,0,3,13,3519937390944,11,-3037980413920,7,2270280416,21,3]) ++ ([1,1701994353758,-4918438353648,1,5,2601536039978,23,4,1,822010006022,0,2,21,3519937390944,7,2602103610082,29,4,1,1712801916604,-4918438353648,2,21,-43230251384,13,-43230251384,31,5,1,832817568868,0,3,29,4399921738680,23,-54037814230,15,-54037814230,39,4,1,822010006022,0,1,7,2270280416,47,5] ++ ([1,821442435918,0,2,39,2837850520,15,2837850520,55,5,1,832817568868,0,2,39,2545795515436,23,-54037814230,63,6,1,843625131714,0,3,55,-64845377076,47,-133096174776,31,-64845377076,93,5,1,1544607387321,-4918438353648,1,29,840972646415,95,6,1,664623039585,0,2,93,5279906086416,31,1009167175698] ++ [127,7,1,675430602431,0,2,95,-75652939922,63,1177361704981,183,6,1,157386966437,0,1,55,6096500598232,191,7,1,168194529283,0,2,183,-75652939922,63,6771931200663,255,8,1,0,0,2,191,1345556234264,127,5403444819448])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,183,191,255],24,255,-9506707790769,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,883957338461,-4918438353648,4008408921280,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,183,191,255]⟩] [⟨1,943066820382,-4918438353648,5006612232858,[(0, -59109481921)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,3972990725,0,3128424573544,[(0, 879984347736)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,63082472646,0,3246643537386,[(2, -118218963842),(1, 1759968695472)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1702561923862,-4918438353648,8925144564618,[(1, 2041528202281)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,822577576126,0,6285191521410,[(5, 2639953043208),(3, -2278485310440)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,942499250278,-4918438353648,5884893870282,[(1, 1135140208)],[9,11,13,15,29,31,47,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,62514902542,0,3244940827074,[(9, 2639953043208),(3, 1702710312)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1701994353758,-4918438353648,9802858631938,[(9, 1282033098801),(5, 1702710312)],[13,15,29,31,47,63,93,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,822010006022,0,6282921240994,[(13, 3519937390944),(11, -3037980413920),(7, 2270280416)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,1701994353758,-4918438353648,9802858631938,[(5, 2601536039978)],[21,23,29,31,55,63,93,95,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,822010006022,0,6282921240994,[(21, 3519937390944),(7, 2602103610082)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1712801916604,-4918438353648,10736880793904,[(21, -43230251384),(13, -43230251384)],[29,31,63,93,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,832817568868,0,6336959055224,[(29, 4399921738680),(23, -54037814230),(15, -54037814230)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,822010006022,0,6450548200173,[(7, 2270280416)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,821442435918,0,6447710349653,[(39, 2837850520),(15, 2837850520)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,832817568868,0,6515961147353,[(39, 2545795515436),(23, -54037814230)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,843625131714,0,6580806524429,[(55, -64845377076),(47, -133096174776),(31, -64845377076)],[63,127,191,255]⟩] (List.replicate 29 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1544607387321,-4918438353648,10607697965942,[(29, 840972646415)],[93,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,664623039585,0,5327791879526,[(93, 5279906086416),(31, 1009167175698)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,675430602431,0,5403444819448,[(95, -75652939922),(63, 1177361704981)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,157386966437,0,1269903294342,[(55, 6096500598232)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,168194529283,0,1345556234264,[(183, -75652939922),(63, 6771931200663)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 1345556234264),(127, 5403444819448)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,183,191]⟩
def initial : Sparse.Cells := [(23, 91, 52635404248066),(22, 40, -2098748078405),(21, 7, 4522850244671),(20, 51, -274663782835937),(19, 18, -82589208816213),(18, 3, -33090076300060),(17, 33, -229565757365501),(16, 7, -38152653942953),(15, 11, -93290773732525),(14, 3, -25985286790926),(13, 15, -95231673471815),(12, 3, -35612994239305),(11, 4, -19588602441415),(10, 1, -9841191384079),(9, 8, -67336703297319),(8, 2, -25642112101074),(7, 3, -23472114652743),(6, 1, -14483120486130),(5, 3, -25992097632174),(4, 1, -12442727424057),(3, 2, -16550790984093),(2, 1, -8626723443033),(1, 1, -14484255626338),(0, 1, -14425146144417)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,98,[]⟩]
def batchB001 : List Choice := [⟨3,35,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,29,[]⟩,⟨11,9,[]⟩,⟨13,6,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 16, 300820937503234535160673962958781460378988008435599690906688188889348847146007724250546266044465489155962523975254374890475853441213894834668475732271820768011771541022139102796046395011073164033973756573077325609843537792558979848726602534327553247797199601382761086969102362438308791328129167245744808184290753584679749049731779835016371685108537573541635845488867013083618533490807992126454001025309506360512841269534341943804205215074428538066226669343662294228041203912386936880977546306280722616994812708726465442595534428167890621190242398593047)] 13 691706404716096556894503582570278815799298)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 16, 300820937503234535160673962958781460378988008435599690906688188889348847146007724250546266044465489155962523975254374890475853441213894834668475732271820768011771541022139102796046395011073164033973756573077325609843537792558979848726602534327553247797199601382761086969102362438308791328129167245744808184290753584679749049731779835016371685108537573541635845488867013083618533490807992126454001025309506360512841269534341943804205215074428538066226669343662294228041203912386936880977546306280722616994812708726465442595534428167890621190242398593047)] 2 260191)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R03530

namespace NOTTKernel.R03530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03530
