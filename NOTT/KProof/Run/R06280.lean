import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001053747036,[],[[521637558648700000,0,1,2],[447527206120000000,0,4,5],[308352352313000000,27,9418],[1170830040000000,1,0],[1170830040000000,1,1],[1170830040000000,1,2],[1170830040000000,1,3],[1170830040000000,1,4],[1170830040000000,1,5],[1170830040000000,1,6],[1170830040000000,1,7],[1170830040000000,1,8]]⟩
def wire : List Int := (([9,6,-6144867115267,20,0,0,0,309406099349,-1850114113878,0,1,1,0,309289016345,-1850114113878,1,0,117083004,2,1,1,309289016345,0,1,0,117083004,3,2,1,309171933341,0,2,2,234166008,1,234166008,5,2,1,309171933341,-1850114113878,1,1,5216609752495,7,3,1,309054850337] ++ [0,2,5,351249012,3,351249012,9,2,1,309171933341,-1850114113878,1,1,234166008,11,3,1,309054850337,0,2,9,351249012,3,351249012,13,3,1,309054850337,-1850114113878,2,9,5216726835499,5,351249012,15,4,1,308937767333,0,3,13,468332016,11,468332016,7,468332016,23,4]) ++ ([1,308937767333,0,1,7,468332016,31,5,1,308820684329,0,2,23,585415020,15,585415020,39,4,1,308937767333,0,1,7,4475740393216,47,5,1,308820684329,0,2,39,585415020,15,4475857476220,55,5,1,308820684329,0,2,39,585415020,23,585415020,63,6,1,308703601325] ++ [0,3,55,702498024,47,702498024,31,702498024,95,6,1,308703601325,0,1,31,702498024,127,7,1,308586518321,0,2,95,819581028,63,819581028,255,8,1,308469435317,0,1,127,936664032,511,9,1,0,0,1,255,2776224917853]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,511],20,511,-6144867115267,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,309406099349,-1850114113878,2780439905997,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,511]⟩] [⟨1,309289016345,-1850114113878,2780322822993,[(0, 117083004)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,511]⟩]) (HAppend.hAppend [⟨2,309289016345,0,2780322822993,[(0, 117083004)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,511]⟩] [⟨3,309171933341,0,2780088656985,[(2, 234166008),(1, 234166008)],[3,7,11,15,23,31,39,47,55,63,95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,309171933341,-1850114113878,2780088656985,[(1, 5216609752495)],[5,7,13,15,23,31,39,47,55,63,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,309054850337,0,2779737407973,[(5, 351249012),(3, 351249012)],[7,15,23,31,39,47,55,63,95,127,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,309171933341,-1850114113878,2780088656985,[(1, 234166008)],[9,11,13,15,31,47,63,95,127,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,309054850337,0,2779737407973,[(9, 351249012),(3, 351249012)],[11,15,31,47,63,95,127,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,309054850337,-1850114113878,2779737407973,[(9, 5216726835499),(5, 351249012)],[13,15,31,47,63,95,127,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,308937767333,0,2779269075957,[(13, 468332016),(11, 468332016),(7, 468332016)],[15,31,47,63,95,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,308937767333,0,2779269075957,[(7, 468332016)],[23,31,55,63,95,127,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,308820684329,0,2778683660937,[(23, 585415020),(15, 585415020)],[31,63,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,308937767333,0,2779269075957,[(7, 4475740393216)],[39,47,55,63,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,308820684329,0,2778683660937,[(39, 585415020),(15, 4475857476220)],[47,63,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,308820684329,0,2778683660937,[(39, 585415020),(23, 585415020)],[55,63,127,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,308703601325,0,2777981162913,[(55, 702498024),(47, 702498024),(31, 702498024)],[63,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,308703601325,0,2777981162913,[(31, 702498024)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,308586518321,0,2777161581885,[(95, 819581028),(63, 819581028)],[127,255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,308469435317,0,2776224917853,[(127, 936664032)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 2776224917853)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255]⟩
def initial : Sparse.Cells := [(19, 39, 4470405906088),(18, 39, -103802365890179),(17, 39, -103838895787427),(16, 11, -46700989748065),(15, 28, -57169869699454),(14, 6, -13000097864668),(13, 11, 2519275446871),(12, 3, 211102914406),(11, 11, -46708717226329),(10, 3, -13214713269194),(9, 8, -33500443522355),(8, 2, -5555806289268),(7, 3, -18432493851729),(6, 1, -7994629980133),(5, 3, -13216118265242),(4, 1, -2778254393646),(3, 2, -12289031732510),(2, 1, -6144750032263),(1, 1, -7994864146141),(0, 1, -7994981229145)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,234,[]⟩]
def batchB001 : List Choice := [⟨3,81,[]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,19,[]⟩]
def batchB004 : List Choice := [⟨9,54,[]⟩,⟨11,23,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,9,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 15, 9128891373015562667369159470185039517260934835739665441708699455911621615450183840975846563527750308690414916085146709129154031503353398754183940973068882689441357848545010375598203047184839198482039778386788729097030901197317517147761513120623597805574205943273181018416666772178910539907448829188776165505226370878002665994910088573529250427661442808874190856730751063837692069205003185698475986654847559079453196201921781122338102474467929248539326496913980148473137949643787678005294928578918711433543699)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 9, 26492394578300733564591155874652127084555494517472603303245546419715067912895744923157478756511471898643084237890177240818640709441402086040522878283579844764998911952628336622995093160873434684043002053111157743177110864732049162779425904079416346280074384497511555744349856543838803216318819619124637951786983443)] 2 194591),(Sparse.frame 126 [(4503599627370496, 15, 259762968627826451659701908176402293283507712678396029244982968105310022528276471565081397221257245125439631464998261542890282646844516465402588834988057928181767184046776911202260268641923566015436291752823318421650982182665907072261534721868125154899408784446241425595921852868550901233278014019511714147703842423795348980891069276246342618043964501768042456682388760102536892957464576265316625904238182442763485923163450823909138593871416765005970780214253960913936147955075625553413447168788538776354177933119507)] 4 816173856783),(Sparse.frame 127 [(2251799813685248, 15, 9128891373015562667369159470185039517260934835739665441708699455911621615450183840975846563527750308690414916085146709129154031503353398754183940973068882689441357848545010375598203047184839198482039778386788729097030901197317517147761513120623597805574205943273181018416666772178910539907448829188776165505226370878002665994910088573529250427661442808874190856730751063837692069205003185698475986654847559079453196201921781122338102474467929248539326496913980148473137949643787678005294928578918711433543699)] 7 7010880045466391689219)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 12, 21729565965984680639577753176980135292761778843617139856681097073395904050220685580407741093549663470563492151960464693067871662382585884099580735277208984900565936288346995185732665361517466175685637907070156725487866663417295799206424497958157854995123247822369611871971376211486188268812746358539362933337512513153378200175279725893756990141390972759760840151747412534671580712995291281707615306064295205023763)] 4 816173856783),(Sparse.frame 127 [(2251799813685248, 15, 9128891373015562667369159470185039517260934835739665441708699455911621615450183840975846563527750308690414916085146709129154031503353398754183940973068882689441357848545010375598203047184839198482039778386788729097030901197317517147761513120623597805574205943273181018416666772178910539907448829188776165505226370878002665994910088573529250427661442808874190856730751063837692069205003185698475986654847559079453196201921781122338102474467929248539326496913980148473137949643787678005294928578918711433543699)] 5 1671524058691595)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 [] sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 [] [] 234 :=
  FilterStep.segment view sB000P00000_2 192 [] [] 42 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R06280

namespace NOTTKernel.R06280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06280
