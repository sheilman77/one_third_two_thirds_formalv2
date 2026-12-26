import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,43],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001578322001,[],[[865888286976900000,0,0,1],[9421826785800000,0,4,5],[94202609820400000,0,6,7],[15243638208500000000,25,7,20,173],[1972902500000000,1,0],[1972902500000000,1,1],[1972902500000000,1,2],[1972902500000000,1,3],[1972902500000000,1,4],[1972902500000000,1,5],[1972902500000000,1,6],[1972902500000000,1,7]]⟩
def wire : List Int := (([8,1,-5881662345589,23,0,0,0,306451086170,0,0,1,1,1,306253795920,0,1,0,197290250,2,1,1,306253795920,0,1,0,8659080160019,3,2,1,306056505670,0,2,2,394580500,1,394580500,5,2,1,306056505670,0,1,1,394580500,7,3,1,305859215420] ++ [0,2,5,591870750,3,591870750,11,3,1,305859215420,0,1,3,591870750,15,4,1,305661925170,0,2,11,789161000,7,789161000,21,3,1,305859215420,0,1,5,591870750,23,4,1,305661925170,0,2,21,789161000,7,789161000,31,5,1,305464634920,0,2]) ++ ([23,986451250,15,986451250,43,4,1,305661925170,0,1,11,95007428858,47,5,1,305464634920,0,2,43,986451250,15,95204719108,63,6,1,305267344670,0,2,47,1183741500,31,1183741500,79,5,1,305464634920,0,1,15,986451250,95,6,1,305267344670,0,2,79,1183741500] ++ ([31,1183741500,111,6,1,305267344670,0,2,79,95402009358,47,1183741500,127,7,1,305070054420,0,3,111,1381031750,95,1381031750,63,1381031750,171,5,1,591870750,0,1,43,2467376370304,175,6,1,394580500,0,2,171,1183741500,47,2772446424724,191,7,1,197290250,0,2] ++ [175,1381031750,63,3077516479144,239,7,1,197290250,0,2,175,1381031750,111,2135490380940,255,8,1,0,0,3,239,1578322000,191,1578322000,127,2440560435360])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255],23,255,-5881662345589,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,306451086170,0,2235430066048,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] [⟨1,306253795920,0,2235232775798,[(0, 197290250)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,306253795920,0,2235232775798,[(0, 8659080160019)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨3,306056505670,0,2234838195298,[(2, 394580500),(1, 394580500)],[3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,306056505670,0,2234838195298,[(1, 394580500)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,305859215420,0,2234246324548,[(5, 591870750),(3, 591870750)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,305859215420,0,2234246324548,[(3, 591870750)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,305661925170,0,2233457163548,[(11, 789161000),(7, 789161000)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,305859215420,0,2444900820860,[(5, 591870750)],[21,23,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,305661925170,0,2444111659860,[(21, 789161000),(7, 789161000)],[23,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,305464634920,0,2443125208610,[(23, 986451250),(15, 986451250)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,305661925170,0,2139238895690,[(11, 95007428858)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,305464634920,0,2138252444440,[(43, 986451250),(15, 95204719108)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,305267344670,0,2441941467110,[(47, 1183741500),(31, 1183741500)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,305464634920,0,2232470712298,[(15, 986451250)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,305267344670,0,2441941467110,[(79, 1183741500),(31, 1183741500)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,305267344670,0,2137068702940,[(79, 95402009358),(47, 1183741500)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,305070054420,0,2440560435360,[(111, 1381031750),(95, 1381031750),(63, 1381031750)],[127,255]⟩] (List.replicate 43 (default : Site))) (HAppend.hAppend [⟨18,591870750,0,4143095250,[(43, 2467376370304)],[171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,394580500,0,2959353750,[(171, 1183741500),(47, 2772446424724)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,197290250,0,1578322000,[(175, 1381031750),(63, 3077516479144)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,197290250,0,1578322000,[(175, 1381031750),(111, 2135490380940)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 1578322000),(191, 1578322000),(127, 2440560435360)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(22, 88, 17303817893187),(21, 21, 6450557673526),(20, 25, 14742651297673),(19, 9, 6917441257423),(18, 2, 2022693259915),(17, 42, -106465532175132),(16, 12, -26105197440927),(15, 14, -38990855155901),(14, 5, -12075749219657),(13, 16, -41427482911804),(12, 7, -14514744458560),(11, 2, -2912059480693),(10, 9, -26931678317244),(9, 4, -14859874902587),(8, 1, -5880478604089),(7, 5, -12080681475907),(6, 2, -3102074338409),(5, 3, -8982552942498),(4, 1, -5881070474839),(3, 2, -3103258079909),(2, 1, 2777417814430),(1, 1, -5881465055339),(0, 1, -5881662345589)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,121,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,50,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨21,15,[]⟩,⟨23,5,[]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩]
def batchB014 : List Choice := [⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB014))⟩
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 21, 10938084044466776786634929713629640952501049509667893501069226565515355397901268580448555912922640182889824937998756104079967065179654515543471706823027972582981380442194330656991013533496471687499105366977861458831100332380354927172432751547440236545415012463225262115855922621679617162298714989920685190689256829790987504341565271665756175531460041918300173054885279814139864296866388786039559733301033987053242993532492894217932945966124378969883985069709189682546004811318249725810394811222071201573222799806024179612047431757744984775523396177266099319656017938804639550077653681257039922637937050354571505490109890850235518010008627774005753788567455381328446467004629780193052629792376927054756395283501078)] 16 5942078505730716630085421189406673657106868905973761)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 14, 49473746255394016367182538587398705409769309090624410619931759985799190373981591455570502316869207257196025664657512205686753439492003668297743893312399095095850222383004763364726119412078165599692660656799560068330744939558298491587457108224949820535367806056845704177569068467554031923876975645001578747744424524249521424270471451840739946437835100311952212201977125108571455837059738133450275644157410681508066116697576989088468973235720421937684367170693499840273873508062404630)] 4 816375199767),(Sparse.frame 127 [(2251799813685248, 21, 10938084044466776786634929713629640952501049509667893501069226565515355397901268580448555912922640182889824937998756104079967065179654515543471706823027972582981380442194330656991013533496471687499105366977861458831100332380354927172432751547440236545415012463225262115855922621679617162298714989920685190689256829790987504341565271665756175531460041918300173054885279814139864296866388786039559733301033987053242993532492894217932945966124378969883985069709189682546004811318249725810394811222071201573222799806024179612047431757744984775523396177266099319656017938804639550077653681257039922637937050354571505490109890850235518010008627774005753788567455381328446467004629780193052629792376927054756395283501078)] 12 337768057405055323561408680996389287947)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 121 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB014))
end NOTTKernel.R07006

namespace NOTTKernel.R07006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,43],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07006
