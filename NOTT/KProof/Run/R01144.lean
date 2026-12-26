import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003813087743,[],[[430124924001300000,0,3,4],[308510598577800000,0,6,7],[154890474741200000,0,7,8],[31467905284600000,4,7,8],[37503048697500000000,26,8,20,177],[4236764160000000,1,0],[4236764160000000,1,1],[4236764160000000,1,2],[4236764160000000,1,3],[4236764160000000,1,4],[4236764160000000,1,5],[4236764160000000,1,6],[4236764160000000,1,7],[4236764160000000,1,8]]⟩
def wire : List Int := (([9,4,-9521608436920,32,0,0,0,753874061692,0,0,1,1,1,753450385276,0,1,0,423676416,2,1,1,753450385276,0,1,0,423676416,3,2,1,753026708860,0,2,2,847352832,1,847352832,5,2,1,753026708860,0,1,1,847352832,7,3,1,752603032444] ++ ([0,2,5,1271029248,3,1271029248,9,2,1,753026708860,0,1,1,847352832,11,3,1,752603032444,0,2,9,1271029248,3,1271029248,13,3,1,752603032444,0,2,9,1271029248,5,1271029248,15,4,1,752179356028,0,3,13,1694705664,11,1694705664,7,1694705664,23,4] ++ [1,752179356028,0,1,7,4302943945677,31,5,1,774664314660,0,2,23,-112424793160,15,-112424793160,39,4,1,775087991076,0,1,7,-89939834528,47,5,1,774664314660,0,2,39,2118382080,15,-112424793160,55,5,1,774664314660,0,2,39,4303367622093,23,-112424793160,63,6,1,797149273292])) ++ (([0,3,55,-134909751792,47,-134909751792,31,-134909751792,87,5,1,751755679612,0,1,23,2118382080,95,6,1,774240638244,0,2,87,-134909751792,31,2542058496,119,6,1,774240638244,0,2,87,-134909751792,55,2542058496,127,7,1,796725596876,0,3,119,-157394710424,95,-157394710424,63,2965734912] ++ [159,6,1,436652950351,0,1,31,5113174171632,191,7,1,459137908983,0,2,159,-157394710424,63,5451185535941,223,7,1,436229273935,0,2,159,2965734912,95,2366079550163,255,8,1,458714232567,0,3,223,-179879669056,191,3389411328,127,2704090914472,295,5,1,316373758509,0,1,39,3842475910247]) ++ ([303,6,1,315950082093,0,2,295,2542058496,47,4301190142814,311,6,1,315950082093,0,2,295,4303791298509,55,4301190142814,319,7,1,338435040725,0,3,311,-157394710424,303,-157394710424,63,4759904375381,375,7,1,315526405677,0,2,311,2965734912,119,4759904375381,383,8,1,338011364309,0,3] ++ [375,-179879669056,319,3389411328,127,5218618607948,447,8,1,423676416,0,2,319,5789196900250,191,3669713860536,511,9,1,0,0,3,447,3813087744,383,3042102278781,255,4128428093103])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447,511],32,511,-9521608436920,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,753874061692,0,6208982003706,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447,511]⟩] (HAppend.hAppend [⟨1,753450385276,0,6208558327290,[(0, 423676416)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447,511]⟩] [⟨2,753450385276,0,6208558327290,[(0, 423676416)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,753026708860,0,6207710974458,[(2, 847352832),(1, 847352832)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,753026708860,0,6207710974458,[(1, 847352832)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,752603032444,0,6206439945210,[(5, 1271029248),(3, 1271029248)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,753026708860,0,6207710974458,[(1, 847352832)],[9,11,13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,752603032444,0,6206439945210,[(9, 1271029248),(3, 1271029248)],[11,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,752603032444,0,6206439945210,[(9, 1271029248),(5, 1271029248)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,752179356028,0,6204745239546,[(13, 1694705664),(11, 1694705664),(7, 1694705664)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,752179356028,0,6181836604498,[(7, 4302943945677)],[23,31,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,774664314660,0,6317170032706,[(23, -112424793160),(15, -112424793160)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,775087991076,0,6702693372775,[(7, -89939834528)],[39,47,55,63,119,127,191,255,295,303,311,319,375,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,774664314660,0,6700574990695,[(39, 2118382080),(15, -112424793160)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,774664314660,0,6677666355647,[(39, 4303367622093),(23, -112424793160)],[55,63,119,127,191,255,311,319,375,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,797149273292,0,6835484742487,[(55, -134909751792),(47, -134909751792),(31, -134909751792)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,751755679612,0,6179718222418,[(23, 2118382080)],[87,95,119,127,223,255,375,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,774240638244,0,6314627974210,[(87, -134909751792),(31, 2542058496)],[95,127,223,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,774240638244,0,6675124297151,[(87, -134909751792),(55, 2542058496)],[119,127,255,375,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,796725596876,0,6832519007575,[(119, -157394710424),(95, -157394710424),(63, 2965734912)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,436652950351,0,3516132237856,[(31, 5113174171632)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,459137908983,0,3673526948280,[(159, -157394710424),(63, 5451185535941)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,436229273935,0,3948548424047,[(159, 2965734912),(95, 2366079550163)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,458714232567,0,4128428093103,[(223, -179879669056),(191, 3389411328),(127, 2704090914472)],[255,511]⟩] (List.replicate 39 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,316373758509,0,2890639038181,[(39, 3842475910247)],[295,303,311,319,375,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,315950082093,0,2888096979685,[(295, 2542058496),(47, 4301190142814)],[303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,315950082093,0,2865188344637,[(295, 4303791298509),(55, 4301190142814)],[311,319,375,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,338435040725,0,3045491690109,[(311, -157394710424),(303, -157394710424),(63, 4759904375381)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨28,315526405677,0,2862222609725,[(311, 2965734912),(119, 4759904375381)],[375,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,338011364309,0,3042102278781,[(375, -179879669056),(319, 3389411328),(127, 5218618607948)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,423676416,0,3813087744,[(319, 5789196900250),(191, 3669713860536)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 3813087744),(383, 3042102278781),(255, 4128428093103)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,295,303,311,319,375,383,447]⟩
def initial : Sparse.Cells := [(31, 325, 133455657491450),(30, 90, 126700182080412),(29, 120, -338771606685710),(28, 18, -15551849120064),(27, 51, -191227376942266),(26, 9, -10483633606002),(25, 14, -75837908381649),(24, 3, -17299590908115),(23, 115, -494637599960777),(22, 25, -112664152899817),(21, 39, -120440323450976),(20, 11, -36779097517129),(19, 51, -395076955563448),(18, 9, -47934046506699),(17, 14, -109042792169002),(16, 3, -15642012152001),(15, 28, -234563079125531),(14, 6, -31902557450298),(13, 11, -105859035219976),(12, 3, -28827018638856),(11, 11, -93024013405081),(10, 3, -15648367298241),(9, 8, -76138973382080),(8, 2, -19038132756848),(7, 3, -28557199135272),(6, 1, -9520337407672),(5, 3, -28557199135272),(4, 1, -9520337407672),(3, 2, -19040674815344),(2, 1, -9521184760504),(1, 1, -9521184760504),(0, 1, -9521608436920)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,97,[]⟩]
def batchB001 : List Choice := [⟨2,63,[]⟩]
def batchB002 : List Choice := [⟨3,55,[]⟩]
def batchB003 : List Choice := [⟨5,54,[]⟩,⟨7,33,[]⟩]
def batchB005 : List Choice := [⟨9,59,[]⟩,⟨11,34,[]⟩]
def batchB007 : List Choice := [⟨13,34,[]⟩,⟨15,22,[]⟩,⟨23,6,[]⟩,⟨31,7,[]⟩,⟨39,18,[]⟩]
def batchB012 : List Choice := [⟨47,9,[]⟩,⟨55,2,[]⟩,⟨63,3,[]⟩,⟨87,3,[]⟩,⟨95,3,[]⟩,⟨119,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨295,8,[]⟩,⟨303,4,[]⟩,⟨311,2,[]⟩,⟨319,1,[]⟩,⟨375,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB007 batchB012)))⟩
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 30, 8028092912642710697923674104937049888071683083458303720544034605113913673507828565321398246270661831392603185049026128645273822727980320876204310141106185086756354692642128101145490910035908392249062535799949168431967735415826551268935214482185384484842775479667764949585251173662643571269336184830854581993681555954429724504636126209156120276606509281923300415105139901418031401727207633115885939937592650386536393983365471015283035796580804423363955233072309285661478560698533768373997324869760697260391627980733190080450289529849430462713449789696021406701349277920262300355828471332904906210126849248764113588279596407252608737537083648461942611764687427725629914365506847131318216886121940721341926569610484352855023413940949546909728947149367166407799068204766884063303119753998491531032053658289864037631791474527106863163035671225817716729438780829552498739778747409348322889430601944435150634904565930963807449775286404496176610495090274910059037590564158860904196326091522813430727128920692026125518449631498444063430286825874726534841451470879)] 22 1101352825688914703233561172926367461617587163422182312233984199858591745)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 30, 8028092912642710697923674104937049888071683083458303720544034605113913673507828565321398246270661831392603185049026128645273822727980320876204310141106185086756354692642128101145490910035908392249062535799949168431967735415826551268935214482185384484842775479667764949585251173662643571269336184830854581993681555954429724504636126209156120276606509281923300415105139901418031401727207633115885939937592650386536393983365471015283035796580804423363955233072309285661478560698533768373997324869760697260391627980733190080450289529849430462713449789696021406701349277920262300355828471332904906210126849248764113588279596407252608737537083648461942611764687427725629914365506847131318216886121940721341926569610484352855023413940949546909728947149367166407799068204766884063303119753998491531032053658289864037631791474527106863163035671225817716729438780829552498739778747409348322889430601944435150634904565930963807449775286404496176610495090274910059037590564158860904196326091522813430727128920692026125518449631498444063430286825874726534841451470879)] 1 319)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB007 passB012)))
end NOTTKernel.R01144

namespace NOTTKernel.R01144
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01144
