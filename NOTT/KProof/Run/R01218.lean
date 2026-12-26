import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001779786609,[],[[506614763071200000,0,1,2],[72367727029100000,0,3,4],[379360656889000000,0,4,5],[20828426505400000000,25,7,20,173],[2224733260000000,1,0],[2224733260000000,1,1],[2224733260000000,1,2],[2224733260000000,1,3],[2224733260000000,1,4],[2224733260000000,1,5],[2224733260000000,1,6],[2224733260000000,1,7]]⟩
def wire : List Int := (([8,4,-6811738426463,21,0,0,0,418348316716,0,0,1,1,1,418125843390,0,1,0,222473326,2,1,1,418125843390,0,1,0,222473326,3,2,1,417903370064,0,2,2,444946652,1,444946652,5,2,1,417903370064,0,1,1,5066592577364,7,3,1,417680896738] ++ [0,2,5,667419978,3,667419978,9,2,1,417903370064,0,1,1,444946652,11,3,1,417680896738,0,2,9,667419978,3,667419978,13,3,1,417680896738,0,2,9,5066815050690,5,667419978,15,4,1,417458423412,0,3,13,889893304,11,889893304,7,889893304,23,4]) ++ ([1,417458423412,0,1,7,724567163595,31,5,1,417235950086,0,2,23,1112366630,15,1112366630,39,4,1,417458423412,0,1,7,3794496462194,47,5,1,417235950086,0,2,39,1112366630,15,3794718935520,55,5,1,417235950086,0,2,39,724789636921,23,1112366630,63,6,1,417013476760] ++ ([0,3,55,1334839956,47,1334839956,31,1334839956,95,6,1,417013476760,0,1,31,1334839956,127,7,1,416791003434,0,2,95,1557313282,63,1557313282,175,6,1,444946652,0,1,47,2500746020604,191,7,1,222473326,0,2,175,1557313282,63,2917537024038,255,8,1,0] ++ [0,2,191,1779786608,127,3334328027472])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255],21,255,-6811738426463,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,418348316716,0,2923988750492,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨1,418125843390,0,2923766277166,[(0, 222473326)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,418125843390,0,2923766277166,[(0, 222473326)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨3,417903370064,0,2923321330514,[(2, 444946652),(1, 444946652)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,417903370064,0,2923321330514,[(1, 5066592577364)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,417680896738,0,2922653910536,[(5, 667419978),(3, 667419978)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,417903370064,0,2923321330514,[(1, 444946652)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,417680896738,0,2922653910536,[(9, 667419978),(3, 667419978)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,417680896738,0,2922653910536,[(9, 5066815050690),(5, 667419978)],[13,15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,417458423412,0,2921764017232,[(13, 889893304),(11, 889893304),(7, 889893304)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,417458423412,0,2921764017232,[(7, 724567163595)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,417235950086,0,2920651650602,[(23, 1112366630),(15, 1112366630)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,417458423412,0,2505195487124,[(7, 3794496462194)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,417235950086,0,2504083120494,[(39, 1112366630),(15, 3794718935520)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,417235950086,0,2920651650602,[(39, 724789636921),(23, 1112366630)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,417013476760,0,2919316810646,[(55, 1334839956),(47, 1334839956),(31, 1334839956)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,417013476760,0,3335885340754,[(31, 1334839956)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,416791003434,0,3334328027472,[(95, 1557313282),(63, 1557313282)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,444946652,0,3337099890,[(47, 2500746020604)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,222473326,0,1779786608,[(175, 1557313282),(63, 2917537024038)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 1779786608),(127, 3334328027472)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(20, 78, 13419456640043),(19, 39, 16005423613068),(18, 11, 14610054414979),(17, 39, -132694171722145),(16, 11, -52442109019066),(15, 28, -80312797921077),(14, 6, -14995229369598),(13, 11, -12898151811665),(12, 3, -3981573742227),(11, 11, -52456792258582),(10, 3, -13191361638024),(9, 8, -39277666653488),(8, 2, -3488511911590),(7, 3, -20431210759521),(6, 1, -6811071006485),(5, 3, -15365063128809),(4, 1, -1744923375773),(3, 2, -13622142012970),(2, 1, -6811515953137),(1, 1, -6811515953137),(0, 1, -6811738426463)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[]⟩]
def hB001P00000_1 : List Nat := [89,95]
def batchB001 : List Choice := [⟨2,99,(HAppend.hAppend hB001P00000_1 [])⟩]
def batchB002 : List Choice := [⟨3,56,[]⟩,⟨5,7,[]⟩,⟨7,18,[]⟩]
def batchB005 : List Choice := [⟨9,25,[]⟩,⟨11,13,[]⟩,⟨13,4,[]⟩,⟨15,6,[]⟩,⟨23,5,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 103863650371792421971221351574997726232737403367602967922514897343644438876298727129757159687175925686915897511975518327119555856880560383329236482871591742951095812096709743590012498125690102290926886587500926237177160602209108859107424577178027756322429963133709767916385049590155443482818425713294655532330597711258264222524869360957726863013197343486228201436389135867911756788118946335612962815371258211192451538021625105226617535141153011730968342637375330462951206217041364768857110506349534064369871671602926412442687809886523783946260)] 8 14358282333115170179520514)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 6, 409703626048601521930770398526419742310345158140550256442799316844673793845850497454652148777011493497875226384883609822768504593977486835189402268134579139746990044477734041718661339897817860053856570282004)] 2 194623),(Sparse.frame 127 [(2251799813685248, 16, 103863650371792421971221351574997726232737403367602967922514897343644438876298727129757159687175925686915897511975518327119555856880560383329236482871591742951095812096709743590012498125690102290926886587500926237177160602209108859107424577178027756322429963133709767916385049590155443482818425713294655532330597711258264222524869360957726863013197343486228201436389135867911756788118946335612962815371258211192451538021625105226617535141153011730968342637375330462951206217041364768857110506349534064369871671602926412442687809886523783946260)] 1 95)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R01218

namespace NOTTKernel.R01218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01218
