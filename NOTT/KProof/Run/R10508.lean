import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨27720000000000,277238805236288280,[1,1,1,2,1,3,3,3,2,5,8,11,3,14],[[8869187404785708000000,0,4,5],[6426563498774496000000,0,5,6],[3927764512319340000000,15],[2758082607403200000000,1,5],[61448345444455200000000,1,6],[55436051840400000000,1,0],[55436051840400000000,1,1],[55436051840400000000,1,2],[55436051840400000000,1,3],[55436051840400000000,1,4],[1,33,5,0,117832935369580200000000000],[1,34,5,1,117832935369580200000000000],[1,33,7,0,117832935369580200000000000],[1,34,7,1,39277645123193400000000000],[1,33,15,0,117832935369580200000000000],[1,34,15,1,39277645123193400000000000],[1,33,31,0,117832935369580200000000000],[1,34,31,1,39277645123193400000000000],[1,33,39,0,117832935369580200000000000],[1,34,39,1,23566587073916040000000000],[1,33,47,0,235665870739160400000000000],[1,34,47,1,29458233842395050000000000],[1,33,63,0,353498806108740600000000000],[1,34,63,1,32136255100794600000000000],[1,33,95,0,117832935369580200000000000],[1,34,95,1,39277645123193400000000000],[1,33,127,0,471331741478320800000000000],[1,34,127,1,33666552962737200000000000]]⟩
def wire : List Int := ([7,7,-2358308186224,14,0,0,0,232624849607,0,0,1,1,0,232424863850,0,1,0,199985757,2,1,0,232424863850,0,1,0,199985757,3,2,1,232224878093,0,2,2,399971514,1,399971514,5,2,1,232224878093,-4250827394285,1,1,399971514,7,3,1,232024892336] ++ ([-1416942464762,2,5,599957271,3,599957271,15,4,1,231824906579,-1416942464762,1,7,799943028,31,5,1,231624920822,-1416942464762,1,15,999928785,35,3,1,222275085137,0,1,3,3229411934707,39,4,1,222075099380,-850165478857,2,35,799943028,7,3239361727663,47,5,1,221875113623,-1062706848572,2,39,999928785] ++ [15,3249311520619,63,6,1,221675127866,-1159316562078,2,47,1199914542,31,59698757736,95,6,1,9949792956,-1416942464762,1,31,3648435867764,127,7,1,0,-1214522112653,2,95,69648550692,63,1551725895062]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,35,39,47,63,95,127],14,127,-2358308186224,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,232624849607,0,1614424439153,[],[0,1,2,3,5,7,15,31,35,39,47,63,95,127]⟩] (HAppend.hAppend [⟨1,232424863850,0,1614224453396,[(0, 199985757)],[1,3,5,7,15,31,35,39,47,63,95,127]⟩] [⟨2,232424863850,0,1614224453396,[(0, 199985757)],[2,3,7,15,31,35,39,47,63,95,127]⟩])) (HAppend.hAppend [⟨3,232224878093,0,1613824481882,[(2, 399971514),(1, 399971514)],[3,7,15,31,35,39,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,232224878093,-4250827394285,1613824481882,[(1, 399971514)],[5,7,15,31,39,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,232024892336,-1416942464762,1613224524611,[(5, 599957271),(3, 599957271)],[7,15,31,39,47,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,231824906579,-1416942464762,1612424581583,[(7, 799943028)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,231624920822,-1416942464762,1611424652798,[(15, 999928785)],[31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,222275085137,0,1554725681417,[(3, 3229411934707)],[35,39,47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,222075099380,-850165478857,1553925738389,[(35, 799943028),(7, 3239361727663)],[39,47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,221875113623,-1062706848572,1552925809604,[(39, 999928785),(15, 3249311520619)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,221675127866,-1159316562078,1551725895062,[(47, 1199914542),(31, 59698757736)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,9949792956,-1416942464762,69648550692,[(31, 3648435867764)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,-1214522112653,0,[(95, 69648550692),(63, 1551725895062)],[127]⟩])))))).toArray,[3,5,7,15,31,35,39,47,63,95]⟩
def initial : Sparse.Cells := [(13, 14, 4352550599565),(12, 3, -371444990601),(11, 11, -12553934907594),(10, 8, -1425877903249),(9, 5, 140940271222),(8, 2, 1743407411508),(7, 3, -11316752593893),(6, 3, -11319752380248),(5, 3, -11322152209332),(4, 1, -6608535623238),(3, 2, -4715416457906),(2, 1, -2358108200467),(1, 1, -2358108200467),(0, 1, -2358308186224)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[13]⟩]
def hB001P00000_1 : List Nat := [1,2,29,33,34,35,36,37,38,39,56,57,60,61,62,63,64,65,66,67,68,70,83,87,88,95,96]
def hB001P00000_2 : List Nat := [101,102,103,104,105,106,107,108,109]
def batchB001 : List Choice := [⟨5,110,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,16,[13]⟩,⟨15,7,[4]⟩,⟨31,5,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[1,2,3,4]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 9, 26948560763851343382308798866477859850786066056555531962331466113194515997431278406314611617090817947179389329197666501677625695998347336796506330107126709625493110579062883936092592668125085030333615465189737345824367117022228808613701284739577674214536494365090512043124326576455693)] 5 1671524025120773)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 4, 165514264491736577559878842489703079371891931593764402570101071537379222604949721275660157179979542543424366709034994057245327373)] 2 129055),(Sparse.frame 127 [(140737488355328, 9, 26948560763851343382308798866477859850786066056555531962331466113194515997431278406314611617090817947179389329197666501677625695998347336796506330107126709625493110579062883936092592668125085030333615465189737345824367117022228808613701284739577674214536494365090512043124326576455693)] 1 95)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 110 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10508

namespace NOTTKernel.R10508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10508
