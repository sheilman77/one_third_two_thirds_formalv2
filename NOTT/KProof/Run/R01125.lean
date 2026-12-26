import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,159],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078004254060,[],[[500000000000000000,4,6,7],[183750000000000000000,5,3,7],[240812500000000000000,26,8,20,177],[86671393400000000,1,0],[86671393400000000,1,1],[86671393400000000,1,2],[86671393400000000,1,3],[86671393400000000,1,4],[86671393400000000,1,5],[86671393400000000,1,6],[86671393400000000,1,7],[86671393400000000,1,8]]⟩
def wire : List Int := (([9,4,-41175419565900,31,0,0,0,4894254254060,0,0,1,1,1,5069337114720,0,1,0,-175082860660,2,1,1,4885587114720,0,1,0,8667139340,3,2,1,5060669975380,0,2,2,-350165721320,1,17334278680,5,2,1,5060669975380,0,1,1,17334278680,7,3,1,5052002836040] ++ ([0,2,5,26001418020,3,26001418020,9,2,1,4693169975380,0,1,1,752334278680,11,3,1,5048502836040,0,2,9,-1065998581980,3,36501418020,13,3,1,4684502836040,0,2,9,26001418020,5,1128501418020,15,4,1,5039835696700,0,3,13,-1421331442640,11,34668557360,7,48668557360,23,4] ++ [1,5407335696700,0,1,7,-1421331442640,31,5,1,5395168557360,0,2,23,60835696700,15,-1776664303300,39,4,1,5043335696700,0,1,7,34668557360,47,5,1,5031168557360,0,2,39,60835696700,15,43335696700,55,5,1,5398668557360,0,2,39,-1776664303300,23,43335696700,63,6,1,5386501418020])) ++ (([0,3,55,73002836040,47,-2131997163960,31,52002836040,87,5,1,34668557360,0,1,23,26863335696700,95,6,1,22501418020,0,2,87,73002836040,31,32236002836040,119,6,1,26001418020,0,2,87,52002836040,55,32236002836040,127,7,1,13834278680,0,3,119,85169975380,95,60669975380,63,37608669975380] ++ [139,4,1,9859585696700,0,1,11,-19244331442640,143,5,1,9850918557360,0,2,139,43335696700,15,-24055414303300,159,6,1,10206251418020,0,2,143,-2131997163960,31,-28866497163960,175,6,1,9842251418020,0,2,143,52002836040,47,-28866497163960,191,7,1,10197584278680,0,3,175,-2487330024620,159,60669975380]) ++ ([63,-33677580024620,223,7,1,4833584278680,0,2,159,37608669975380,95,-33677580024620,255,8,1,4824917139340,0,3,223,69337114720,191,42981337114720,127,-38488662885280,415,7,1,5381334278680,0,1,159,33774419975380,447,8,1,5372667139340,0,2,415,69337114720,191,38599337114720,479,8,1,8667139340,0,2] ++ [415,42981337114720,223,38599337114720,511,9,1,0,0,3,479,78004254060,447,48354004254060,255,43424254254060])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511],31,511,-41175419565900,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4894254254060,0,30195771270300,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,5069337114720,0,30554604130960,[(0, -175082860660)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,4885587114720,0,30187104130960,[(0, 8667139340)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5060669975380,0,30537269852280,[(2, -350165721320),(1, 17334278680)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5060669975380,0,30537269852280,[(1, 17334278680)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5052002836040,0,30511268434260,[(5, 26001418020),(3, 26001418020)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4693169975380,0,34060269852280,[(1, 752334278680)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5048502836040,0,35490268434260,[(9, -1065998581980),(3, 36501418020)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4684502836040,0,34034268434260,[(9, 26001418020),(5, 1128501418020)],[13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5039835696700,0,35455599876900,[(13, -1421331442640),(11, 34668557360),(7, 48668557360)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5407335696700,0,31932599876900,[(7, -1421331442640)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5395168557360,0,37232264180200,[(23, 60835696700),(15, -1776664303300)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5043335696700,0,35480099876900,[(7, 34668557360)],[39,47,55,63,119,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5031168557360,0,40412264180200,[(39, 60835696700),(15, 43335696700)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,5398668557360,0,37256764180200,[(39, -1776664303300),(23, 43335696700)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5386501418020,0,42544261344160,[(55, 73002836040),(47, -2131997163960),(31, 52002836040)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,34668557360,0,5069264180200,[(23, 26863335696700)],[87,95,119,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,22501418020,0,4996261344160,[(87, 73002836040),(31, 32236002836040)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,26001418020,0,5020761344160,[(87, 52002836040),(55, 32236002836040)],[119,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,13834278680,0,4935591368780,[(119, 85169975380),(95, 60669975380),(63, 37608669975380)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,9859585696700,0,74197349876900,[(11, -19244331442640)],[139,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,9850918557360,0,74154014180200,[(139, 43335696700),(15, -24055414303300)],[143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,10206251418020,0,76286011344160,[(143, -2131997163960),(31, -28866497163960)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,9842251418020,0,83918261344160,[(143, 52002836040),(47, -28866497163960)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,10197584278680,0,86405591368780,[(175, -2487330024620),(159, 60669975380),(63, -33677580024620)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4833584278680,0,38677341368780,[(159, 37608669975380),(95, -33677580024620)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4824917139340,0,43424254254060,[(223, 69337114720),(191, 42981337114720),(127, -38488662885280)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨27,5381334278680,0,43059341368780,[(159, 33774419975380)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,5372667139340,0,48354004254060,[(415, 69337114720),(191, 38599337114720)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,8667139340,0,78004254060,[(415, 42981337114720),(223, 38599337114720)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 78004254060),(447, 48354004254060),(255, 43424254254060)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(30, 311, 2633667880068400),(29, 58, 223421152119720),(28, 94, -3204517339668040),(27, 22, -778665772616360),(26, 159, -5839493005395940),(25, 36, -1333078627917680),(24, 72, -5206529255835360),(23, 22, -1478751012074720),(22, 22, -1521703012074720),(21, 11, -706403537233800),(20, 3, -182174244517500),(19, 51, -434115722883380),(18, 9, -111777686757840),(17, 14, -167280234956640),(16, 3, -47779237427400),(15, 28, -1209716469913280),(14, 6, -257570474854800),(13, 11, -455388037233800),(12, 3, -124001244517500),(11, 11, -474316037233800),(10, 3, -128369244517500),(9, 8, -331915985380000),(8, 2, -80776833459720),(7, 3, -124441250189580),(6, 1, -40598168147880),(5, 3, -124105250189580),(4, 1, -41333168147880),(3, 2, -82850086295760),(2, 1, -41166752426560),(1, 1, -41350502426560),(0, 1, -41175419565900)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,97,[]⟩]
def batchB001 : List Choice := [⟨2,78,[]⟩]
def batchB002 : List Choice := [⟨3,59,[]⟩]
def batchB003 : List Choice := [⟨5,53,[]⟩,⟨7,36,[]⟩]
def batchB005 : List Choice := [⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,24,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩]
def batchB015 : List Choice := [⟨87,20,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB015)))⟩
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(144115188075855872, 29, 86245362601109787727118326148528416148224101618168546761185749323835889283557208482950517658167182030240266918724596940856509284089061396318110866571992074253066692340465142673142585244194802899434595772368185996236942289579742350884809475142596830383373886987493648018022453542514950489443306503159537512449461384059222309708206900083987868141961722565096922961096589087248906016789020309101238730522689828896734160413632701334306134720240958767125967497392785957444867573139221189143022582597365183008950914683393890637704736082406643791965179344035655933112620919054458076448348853531341637969238421388143791948917815242234508224859559636232228732321274292856262764258877794735695586222032376457980304121019863910697532130617336773864181850811181563527169258461132795805974606812072339063389630860584650581438828477912958065683303276907916908923092292517918021803867292073810128486997620896394156044102493561630536219760854930558902761934961115210195273486567827395232544261948002685016679427829237181501748887393488988498876263836667963307723258659787705604586965850161051995858370590)] 15 2718539366128398296166956760515025635034884216833)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 4, 470625347988385666674332589657708738934105734309417143139931577253665357836844697047959458816334741397981342385706873937528665203479826921766942)] 1 127)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB015)))
end NOTTKernel.R01125

namespace NOTTKernel.R01125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,159],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01125
