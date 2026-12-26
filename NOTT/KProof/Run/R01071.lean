import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008591966007,[],[[318665981457600000,4,1,2],[24347289220760000,7,4,5],[97194117063600000,4,6,7],[220010278135000000000,5,5,7],[159332990728800000000,25,7,20,173],[10739957510000000,1,0],[10739957510000000,1,1],[10739957510000000,1,2],[10739957510000000,1,3],[10739957510000000,1,4],[10739957510000000,1,5],[10739957510000000,1,6],[10739957510000000,1,7]]⟩
def wire : List Int := (([8,4,-25186546463360,25,0,0,0,3427240615081,0,0,1,1,1,3658155453832,0,1,0,-230914838751,2,1,1,7517970253,0,1,0,3419722644828,3,2,1,238432809004,0,2,2,-461829677502,1,6839445289656,5,2,1,6611752438156,0,1,1,-5907193968648,7,3,1,4017191945045] ++ ([0,2,5,7783681479333,3,-11336277408123,9,2,1,3657081458081,0,1,1,2147991502,11,3,1,237358813253,0,2,9,10259167934484,3,3221987253,13,3,1,6681435759628,0,2,9,-9073062904641,5,-209049964416,15,4,1,4086875266517,0,3,13,10378241972444,11,-15398065813056,7,-278733285888,23,4] ++ [1,976237153637,0,1,7,12163819165632,31,5,1,1045920475109,0,2,23,-348416607360,15,15204773957040,39,4,1,6010826315100,0,1,7,-7974537480220,47,5,1,6151266953795,0,2,39,-702203193475,15,-10321958436390,55,5,1,2969871523692,0,2,39,15204773957040,23,-9968171850275,63,6,1,3110312162387])) ++ ([0,3,55,-842643832170,47,18245728748448,31,-12386350123668,77,4,1,5637663276019,0,1,13,4175089934436,79,5,1,3043102782908,0,2,77,12972802465555,15,5218862418045,95,6,1,2147991500,0,2,79,18245728748448,31,6262634901654,111,6,1,5107494470186,0,2,79,-12386350123668,47,6262634901654,127,7] ++ ([1,2066539678778,0,3,111,21286683539856,95,-14450741810946,63,7306407385263,175,6,1,4084727275017,0,1,47,12399238072668,191,7,1,1043772483609,0,2,175,21286683539856,63,14465777751446,239,7,1,3040954791408,0,2,175,7306407385263,111,14465777751446,255,8,1,0,0,3,239,24327638331264,191,8350179868872] ++ [127,16532317430224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255],25,255,-25186546463360,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3427240615081,0,11112033619495,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩] [⟨1,3658155453832,0,14993585941825,[(0, -230914838751)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,7517970253,0,7692310974667,[(0, 3419722644828)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,238432809004,0,8154140652169,[(2, -461829677502),(1, 6839445289656)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6611752438156,0,27943294558537,[(1, -5907193968648)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4017191945045,0,20159613079204,[(5, 7783681479333),(3, -11336277408123)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3657081458081,0,18410086599400,[(1, 2147991502)],[9,11,13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,237358813253,0,8150918664916,[(9, 10259167934484),(3, 3221987253)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6681435759628,0,33927226450416,[(9, -9073062904641),(5, -209049964416)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4086875266517,0,23548984477972,[(13, 10378241972444),(11, -15398065813056),(7, -278733285888)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,976237153637,0,7995793913572,[(7, 12163819165632)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1045920475109,0,8344210520932,[(23, -348416607360),(15, 15204773957040)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,6010826315100,0,37178087745188,[(7, -7974537480220)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6151266953795,0,41061686368766,[(39, -702203193475),(15, -10321958436390)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2969871523692,0,21973313788148,[(39, 15204773957040),(23, -9968171850275)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3110312162387,0,22815957620318,[(55, -842643832170),(47, 18245728748448),(31, -12386350123668)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,5637663276019,0,33300106833281,[(13, 4175089934436)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,3043102782908,0,20327304367726,[(77, 12972802465555),(15, 5218862418045)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,2147991500,0,2081575619278,[(79, 18245728748448),(31, 6262634901654)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5107494470186,0,37819000970080,[(79, -12386350123668),(47, 6262634901654)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,2066539678778,0,16532317430224,[(111, 21286683539856),(95, -14450741810946),(63, 7306407385263)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,4084727275017,0,29636863408728,[(47, 12399238072668)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1043772483609,0,8350179868872,[(175, 21286683539856),(63, 14465777751446)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,3040954791408,0,24327638331264,[(175, 7306407385263),(111, 14465777751446)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 24327638331264),(191, 8350179868872),(127, 16532317430224)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(24, 141, 117573663118533),(23, 32, -621476348549608),(22, 39, -337784193725650),(21, 11, -294507032657656),(20, 70, -1184569456208345),(19, 21, -711121129910211),(18, 21, -139110052345710),(17, 10, -225247961134721),(16, 2, -57671901581553),(15, 28, -682472457046898),(14, 6, -145762744855791),(13, 11, -430898651457004),(12, 3, -110943810556821),(11, 11, -165208362613663),(10, 3, -50528740619265),(9, 8, -235272563828638),(8, 2, -66022081450425),(7, 3, -55956370910108),(6, 1, -25415313310609),(5, 3, -87020198116161),(4, 1, -31324655270759),(3, 2, -40806669508489),(2, 1, -21766823818532),(1, 1, -25417461302111),(0, 1, -25186546463360)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩]
def batchB001 : List Choice := [⟨2,135,[]⟩]
def batchB002 : List Choice := [⟨3,50,[]⟩,⟨5,14,[]⟩,⟨7,11,[]⟩,⟨9,10,[]⟩]
def batchB006 : List Choice := [⟨11,16,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 19, 1027721548833968530182271954360632766057376814168173022923300639593879843857208402016959396207204732025780857805035280741572867769626530626529665374914847933334515956037784708843305370894743076013189667178295133401273348193494485636279090145445849833655708230586511743354656513912523341207920059305160057617374940291557808550361132165250542555255660973755361421520494213506964880159842295804894449480418303860271920074685761981680711423760457738876525065330769793290135451667137972803811069117084359133164865941961579832145992338891888967015168572300022729824024775560114945994985256511362271707798878331482371604545000578405711110783985276938897051996895034021912388949849509912)] 11 123367139616482513008749953415124994)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 16, 8327711535791577097493901093750982072054807122960482021063747359587544217496918833288722232712804860878648865483667137011306242138255762833453677838322484660596938892284040286296739708207998083745216224097668804712744076719078451504076261368811387989480646014990969396025891047050731779577876088418238288470026131261060985700561344472127952038296677656929767318255475624547830509368954061216946849623765191592174242131218386185179396895312671094862120322247022355452567412648179153202823106586202144567713699193949724358985959851648016343241118816636709984256575257695649875329048)] 5 1671936409122831),(Sparse.frame 127 [(18014398509481984, 19, 1027721548833968530182271954360632766057376814168173022923300639593879843857208402016959396207204732025780857805035280741572867769626530626529665374914847933334515956037784708843305370894743076013189667178295133401273348193494485636279090145445849833655708230586511743354656513912523341207920059305160057617374940291557808550361132165250542555255660973755361421520494213506964880159842295804894449480418303860271920074685761981680711423760457738876525065330769793290135451667137972803811069117084359133164865941961579832145992338891888967015168572300022729824024775560114945994985256511362271707798878331482371604545000578405711110783985276938897051996895034021912388949849509912)] 8 14361825261321211351169035)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 135 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 39 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R01071

namespace NOTTKernel.R01071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01071
