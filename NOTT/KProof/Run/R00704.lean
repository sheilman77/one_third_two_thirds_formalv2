import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002390432687,[],[[137805884734500000,0,1,2],[618923172080100000,0,2,3],[203103048134000000,0,5,6],[8235323914800000,4,5,6],[15966285568250000000,25,6,20,157],[3414903840000000,1,0],[3414903840000000,1,1],[3414903840000000,1,2],[3414903840000000,1,3],[3414903840000000,1,4],[3414903840000000,1,5],[3414903840000000,1,6]]⟩
def wire : List Int := (([7,4,-5690452122935,20,0,0,0,321716144051,0,0,1,1,1,321374653667,0,1,0,341490384,2,1,1,321374653667,0,1,0,341490384,3,2,1,321033163283,0,2,2,682980768,1,682980768,5,2,1,321033163283,0,1,1,1378741828113,7,3,1,320691672899] ++ [0,2,5,1024471152,3,1024471152,9,2,1,321033163283,0,1,1,6189914701569,11,3,1,320691672899,0,2,9,1024471152,3,6190256191953,13,3,1,326686988709,0,2,9,1361097371067,5,-16961476278,15,4,1,326345498325,0,3,13,1365961536,11,-22615301704,7,-22615301704,19,3]) ++ ([1,320691672899,0,1,3,1024471152,23,4,1,326345498325,0,2,19,-22615301704,7,-22615301704,27,4,1,320350182515,0,2,19,6190597682337,11,1365961536,31,5,1,331999323751,0,3,27,-58245706180,23,-28269127130,15,-28269127130,45,4,1,237996943368,0,1,13,354760181364,47,5] ++ [1,237655452984,0,2,45,1707451920,15,443450226705,63,6,1,243309278410,0,2,47,-33922952556,31,532140272046,87,5,1,83036219915,0,1,23,3247576873390,95,6,1,88690045341,0,2,87,-33922952556,31,3490886151800,127,7,1,0,0,2,95,620830317387,63,1703164948870]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127],20,127,-5690452122935,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,321716144051,0,2092125863619,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127]⟩] [⟨1,321374653667,0,2091784373235,[(0, 341490384)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,321374653667,0,2091784373235,[(0, 341490384)],[2,3,7,11,15,19,23,27,31,47,63,87,95,127]⟩] [⟨3,321033163283,0,2091101392467,[(2, 682980768),(1, 682980768)],[3,7,11,15,19,23,27,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,321033163283,0,2008748153320,[(1, 1378741828113)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,320691672899,0,2090076921315,[(5, 1024471152),(3, 1024471152)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,321033163283,0,2091101392467,[(1, 6189914701569)],[9,11,13,15,27,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,320691672899,0,2090076921315,[(9, 1024471152),(3, 6190256191953)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,326686988709,0,2025709629598,[(9, 1361097371067),(5, -16961476278)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,326345498325,0,2112692223019,[(13, 1365961536),(11, -22615301704),(7, -22615301704)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,320691672899,0,2184420792082,[(3, 1024471152)],[19,23,27,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,326345498325,0,2207036093786,[(19, -22615301704),(7, -22615301704)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,320350182515,0,2177059514736,[(19, 6190597682337),(11, 1365961536)],[27,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,331999323751,0,2235305220916,[(27, -58245706180),(23, -28269127130),(15, -28269127130)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,237996943368,0,1670949448234,[(13, 354760181364)],[45,47,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,237655452984,0,1669241996314,[(45, 1707451920),(15, 443450226705)],[47,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,243309278410,0,1703164948870,[(47, -33922952556),(31, 532140272046)],[63,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,83036219915,0,586907364831,[(23, 3247576873390)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,88690045341,0,620830317387,[(87, -33922952556),(31, 3490886151800)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 620830317387),(63, 1703164948870)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95]⟩
def initial : Sparse.Cells := [(19, 51, 23722568367103),(18, 23, 9617344731029),(17, 5, -10939149197380),(16, 28, -47862492232187),(15, 10, -14991945562244),(14, 2, -1757908477903),(13, 18, -42109842041211),(12, 5, 2510972508530),(11, 5, -27177033564330),(10, 2, -11376806361262),(9, 8, -16785053801821),(8, 2, -2467428840631),(7, 3, 1502485620510),(6, 1, 499804069018),(5, 3, -15687150694548),(4, 1, -4311368804438),(3, 2, -11378855303566),(2, 1, -5690110632551),(1, 1, -5690110632551),(0, 1, -5690452122935)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,45,46,48,69,70,90]
def hB000P00000_2 : List Nat := [99,100,101,109,110,111,112]
def batchB000 : List Choice := [⟨1,115,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def hB001P00000_1 : List Nat := [1,42,43,44,48,69,70,71,75,89,90,91,95]
def hB001P00000_2 : List Nat := [104,105,106,110,116,117,118,122,123,124,125,126]
def batchB001 : List Choice := [⟨2,127,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,75,[1,22,23,24,26,39,40,41,43,52,53,54,58,64,65,66,70,71,72,73,74]⟩]
def batchB003 : List Choice := [⟨5,47,[12,29,30,43,44,45,46]⟩,⟨7,42,[1,17,20,22,23,36,37,38,39]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB009 : List Choice := [⟨19,27,[1,10,11,12,22,23,24,25,26]⟩,⟨23,13,[8,9,10,11,12]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,8,[1,2,3,4,5]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 7966796938872984135351605465927070320792992603854967045538133444575710079788439823840522056747553033309970123537126854005502803035386993890642778817871439817858923869770440168524721133495484353270911691422808835048609470807302017991147470949941609709033748491323089425166146369961444989922611891840541376059571764293945276079619846143839046749716141542115232480307261731207021920476202078807312667295892259187512837218520018227105402997069343850189567421581703666411584664564416464417656403436048170108108726657214595657789114932588110184575789985135381003812194630434697928031823560265747)] 7 6420295934294045497345)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 6, 8360701906623810969184903801650345129751180394738128699831366302937866376434830396499952311260442065844544596422049114111738569704261651960579521794100901239919594855084748660107481658885742313850318867)] 2 178207),(Sparse.frame 126 [(2251799813685248, 8, 3031082827958024908506095901671623147018928239560866065894478063864131655852333299732148401695747312056350553264489357648877346609482380076973642134719592310820782728946578339429055421434083687245269509958799693516732490126403508376673211309661045287045980435074304872467)] 1 87),(Sparse.frame 127 [(562949953421312, 18, 7966796938872984135351605465927070320792992603854967045538133444575710079788439823840522056747553033309970123537126854005502803035386993890642778817871439817858923869770440168524721133495484353270911691422808835048609470807302017991147470949941609709033748491323089425166146369961444989922611891840541376059571764293945276079619846143839046749716141542115232480307261731207021920476202078807312667295892259187512837218520018227105402997069343850189567421581703666411584664564416464417656403436048170108108726657214595657789114932588110184575789985135381003812194630434697928031823560265747)] 2 178199)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 115 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 44895792107455515145016376238723959906056001604389049858895290664388973883392960251408821915161600028617979873726340243228598760903293877977681824819457988757092866398271406343303040977502709322878988446194762409607726817934554533791214347424782814094861129450902714740670471980352798807528985780202341752983062460000006710878906745292712156290955770257441977988191516935762553277421774348404938411921755220707192111701842825646946152630085816136450798931987)] 6 3134910124167010306)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 8, 192607850491741976584292846391538529434902601675365483648609530179196702262452518966871204644694265060892194835790209461515868513241632395701605063638905768128262982246160897880594061053534291199298697181627586533443900244445855736765645882211318119825847097410660630547)] 3 364951571),(Sparse.frame 126 [(2251799813685248, 8, 3031082827958024908506095901671623061759460029592966761472153035240823141670796246671433527693786294475414268137098356426906831121013697677364395361316797099019072052173476424367302189528349779568439513466858677587064091524437480873817455522843545857892277236558046826515)] 2 178199),(Sparse.frame 127 [(562949953421312, 14, 44895792107455515145016376238723959906056001604389049858895290664388973883392960251408821915161600028617979873726340243228598760903293877977681824819457988757092866398271406343303040977502709322878988446194762409607726817934554533791214347424782814094861129450902714740670471980352798807528985780202341752983062460000006710878906745292712156290955770257441977988191516935762553277421774348404938411921755220707192111701842825646946152630085816136450798931987)] 2 178199)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 127 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R00704

namespace NOTTKernel.R00704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00704
