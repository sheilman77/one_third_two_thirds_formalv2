import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1738800000000000,17395291847836929600,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,9,25,7,23,48,48],[[529596192535101720000000,15],[30118001564931840000000,2,6,7],[8977541926483116000000000,32,8,100,997,9970,5],[8102053152144000000000,1,0],[8102053152144000000000,1,1],[8102053152144000000000,1,2],[8102053152144000000000,1,3],[8102053152144000000000,1,4],[8102053152144000000000,1,5],[8102053152144000000000,1,6],[8102053152144000000000,1,7],[8102053152144000000000,1,8],[1,33,5,0,15887885776053051600000000000],[1,34,5,1,15887885776053051600000000000],[1,33,7,0,15887885776053051600000000000],[1,34,7,1,5295961925351017200000000000],[1,33,15,0,15887885776053051600000000000],[1,34,15,1,3177577155210610320000000000],[1,33,21,0,15887885776053051600000000000],[1,34,21,1,15887885776053051600000000000],[1,33,23,0,31775771552106103200000000000],[1,34,23,1,7943942888026525800000000000],[1,33,31,0,47663657328159154800000000000],[1,34,31,1,5295961925351017200000000000],[1,33,47,0,15887885776053051600000000000],[1,34,47,1,2269697968007578800000000000],[1,33,63,0,63551543104212206400000000000],[1,34,63,1,3971971444013262900000000000],[1,33,95,0,47663657328159154800000000000],[1,34,95,1,5295961925351017200000000000],[1,33,127,0,111215200432371361200000000000],[1,34,127,1,4448608017294854448000000000],[1,33,175,0,15887885776053051600000000000],[1,34,175,1,2269697968007578800000000000],[1,33,191,0,79439428880265258000000000000],[1,34,191,1,3453888212185446000000000000],[1,33,255,0,190654629312636619200000000000],[1,34,255,1,3971971444013262900000000000],[1,33,511,0,190654629312636619200000000000],[1,34,511,1,3971971444013262900000000000]]⟩
def wire : List Int := (([9,7,-1904943677493,20,0,0,0,520500368349,0,0,1,1,0,520034411761,0,1,0,465956588,2,1,0,520034411761,0,1,0,465956588,3,2,1,519568455173,0,2,2,931913176,1,931913176,5,2,1,519568455173,-9137270402607,1,1,931913176,7,3,1,519102498585] ++ [-3045756800869,2,5,1397869764,3,1397869764,11,3,1,519102498585,0,1,3,1397869764,15,4,1,518636541997,-1827454080522,2,11,1863826352,7,1863826352,21,3,1,519102498585,-9137270402607,1,5,1397869764,23,4,1,518636541997,-4568635201304,2,21,1863826352,7,1863826352,31,5,1,518170585409,-3045756800869,2]) ++ ([23,2329782940,15,2329782940,43,4,1,518636541997,0,1,11,1863826352,47,5,1,518170585409,-1305324343230,2,43,2329782940,15,2329782940,63,6,1,517704628821,-2284317600652,2,47,2795739528,31,2795739528,95,6,1,171281790485,-3045756800869,1,31,2081332769544,127,7,1,170815833897,-2558435712730,2,95,3261696116] ++ [63,2428221564468,175,6,1,864127467157,-1305324343230,1,47,-2075741290488,191,7,1,863661510569,-1986363131002,2,175,3261696116,63,-2421698172236,255,8,1,516772715645,-2284317600652,2,191,2775110359392,127,-2767655053984,511,9,1,0,-2284317600652,1,255,4650954440805]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255,511],20,511,-1904943677493,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,520500368349,0,3974883201301,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255,511]⟩] [⟨1,520034411761,0,3974417244713,[(0, 465956588)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255,511]⟩]) (HAppend.hAppend [⟨2,520034411761,0,3974417244713,[(0, 465956588)],[2,3,7,11,15,23,31,43,47,63,95,127,175,191,255,511]⟩] [⟨3,519568455173,0,3973485331537,[(2, 931913176),(1, 931913176)],[3,7,11,15,23,31,43,47,63,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,519568455173,-9137270402607,3973485331537,[(1, 931913176)],[5,7,15,21,23,31,47,63,95,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,519102498585,-3045756800869,3972087461773,[(5, 1397869764),(3, 1397869764)],[7,15,23,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,519102498585,0,3972087461773,[(3, 1397869764)],[11,15,31,43,47,63,95,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,518636541997,-1827454080522,3970223635421,[(11, 1863826352),(7, 1863826352)],[15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,519102498585,-9137270402607,3972087461773,[(5, 1397869764)],[21,23,31,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,518636541997,-4568635201304,3970223635421,[(21, 1863826352),(7, 1863826352)],[23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,518170585409,-3045756800869,3967893852481,[(23, 2329782940),(15, 2329782940)],[31,63,95,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,518636541997,0,4316646473757,[(11, 1863826352)],[43,47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,518170585409,-1305324343230,4314316690817,[(43, 2329782940),(15, 2329782940)],[47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,517704628821,-2284317600652,4311520951289,[(47, 2795739528),(31, 2795739528)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,171281790485,-3045756800869,1886561082937,[(31, 2081332769544)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,170815833897,-2558435712730,1883299386821,[(95, 3261696116),(63, 2428221564468)],[127,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨16,864127467157,-1305324343230,7429326496313,[(47, -2075741290488)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,863661510569,-1986363131002,7426064800197,[(175, 3261696116),(63, -2421698172236)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,516772715645,-2284317600652,4650954440805,[(191, 2775110359392),(127, -2767655053984)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,-2284317600652,0,[(255, 4650954440805)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(19, 48, 21580753438400),(18, 48, -201665059720240),(17, 23, -142549097656457),(16, 7, -36953139736737),(15, 25, -53752123980199),(14, 9, -25761405239982),(13, 16, -66871619036752),(12, 7, -22422950703321),(11, 2, -3800568223226),(10, 9, -44493400165878),(9, 4, -25875677251668),(8, 1, -11039418340572),(7, 5, -18638690960675),(6, 2, -3804295875930),(5, 3, -14843714216502),(4, 1, -11040816210336),(3, 2, -3807091615458),(2, 1, -1904477720905),(1, 1, -1904477720905),(0, 1, -1904943677493)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩]
def batchB001 : List Choice := [⟨5,146,[]⟩]
def batchB002 : List Choice := [⟨7,5,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨21,42,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 14, 212730856014207287698695615886077589920851600778923988073321870853416507930517225949761780068074855444190127213151437763596166225290544770409386087591787352650528884734952870948322818716823506992357970211407229943179973902014206326994347811295851772890286371063770714805129784827876401611422778364828415865235284526721841463700881059022733856836530333650549490084897535180774993677450185280928554175170556598918159976361351955998180481720809380463812672200546014291392002283223138323)] 10 80525223714185529425139972716549)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 14, 212730856014207287698695615886077589920851600778923988073321870853416507930517225949761780068074855444190127213151437763596166225290544770409386087591787352650528884734952870948322818716823506992357970211407229943179973902014206326994347811295851772890286371063770714805129784827876401611422778364828415865235284526721841463700881059022733856836530333650549490084897535180774993677450185280928554175170556598918159976361351955998180481720809380463812672200546014291392002283223138323)] 8 19198709419771559101376527)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 146 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08939

namespace NOTTKernel.R08939
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08939
