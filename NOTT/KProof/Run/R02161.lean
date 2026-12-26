import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001821526692,[],[[209903769236900000,0,1,2],[344357949013700000,0,2,3],[424379074789600000,0,3,4],[5892046163700000,0,5,6],[1549318260590000000,1,6],[2602180990000000,1,0],[2602180990000000,1,1],[2602180990000000,1,2],[2602180990000000,1,3],[2602180990000000,1,4],[2602180990000000,1,5]]⟩
def wire : List Int := (([7,2,-4588204120046,21,0,0,0,156493134653,0,0,1,1,0,156232916554,0,1,0,260218099,2,1,1,156232916554,0,1,0,260218099,3,2,1,155972698455,0,2,2,520436198,1,520436198,5,2,1,155972698455,0,1,1,2099558128567,7,3,1,155712480356] ++ [0,2,5,780654297,3,780654297,9,2,1,155972698455,0,1,1,3444099926335,11,3,1,155712480356,0,2,9,780654297,3,3444360144434,13,3,1,155712480356,0,2,9,2099818346666,5,780654297,15,4,1,155452262257,0,3,13,1040872396,11,1040872396,7,1040872396,18,2]) ++ ([1,155972698455,0,1,2,4244311184094,19,3,1,155712480356,0,2,18,780654297,3,4244571402193,23,4,1,155452262257,0,2,19,1040872396,7,4244831620292,27,4,1,155452262257,0,2,19,3444620362533,11,1040872396,31,5,1,155192044158,0,3,27,1301090495,23,1301090495,15,1301090495] ++ ([45,4,1,155452262257,0,1,13,1040872396,47,5,1,155192044158,0,2,45,1301090495,15,1301090495,63,6,1,154931826059,0,2,47,1561308594,31,1561308594,87,5,1,520436198,0,1,23,833579591932,95,6,1,260218099,0,2,87,1561308594,31,988511417991,127,7] ++ [1,0,0,2,95,1821526693,63,1084522782413])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,87,95,127],21,127,-4588204120046,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,156493134653,0,994236216169,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,87,95,127]⟩] [⟨1,156232916554,0,993975998070,[(0, 260218099)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,156232916554,0,993975998070,[(0, 260218099)],[2,3,7,11,15,18,19,23,27,31,47,63,87,95,127]⟩] [⟨3,155972698455,0,993455561872,[(2, 520436198),(1, 520436198)],[3,7,11,15,19,23,27,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,155972698455,0,993455561872,[(1, 2099558128567)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,155712480356,0,992674907575,[(5, 780654297),(3, 780654297)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,155972698455,0,993455561872,[(1, 3444099926335)],[9,11,13,15,27,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,155712480356,0,992674907575,[(9, 780654297),(3, 3444360144434)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,155712480356,0,992674907575,[(9, 2099818346666),(5, 780654297)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,155452262257,0,991634035179,[(13, 1040872396),(11, 1040872396),(7, 1040872396)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,155972698455,0,838783953912,[(2, 4244311184094)],[18,19,23,27,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,155712480356,0,838003299615,[(18, 780654297),(3, 4244571402193)],[19,23,27,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,155452262257,0,836962427219,[(19, 1040872396),(7, 4244831620292)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,155452262257,0,991634035179,[(19, 3444620362533),(11, 1040872396)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,155192044158,0,990332944684,[(27, 1301090495),(23, 1301090495),(15, 1301090495)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨15,155452262257,0,1087385181502,[(13, 1040872396)],[45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,155192044158,0,1086084091007,[(45, 1301090495),(15, 1301090495)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,154931826059,0,1084522782413,[(47, 1561308594),(31, 1561308594)],[63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,520436198,0,3382835287,[(23, 833579591932)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,260218099,0,1821526693,[(87, 1561308594),(31, 988511417991)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 1821526693),(63, 1084522782413)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,87,95]⟩
def initial : Sparse.Cells := [(20, 56, 18009295020913),(19, 26, 14169289739075),(18, 6, 5049648097001),(17, 30, -28743037884570),(16, 10, -18129922573080),(15, 2, -1529549003237),(14, 20, -10659954569310),(13, 6, 5879237550174),(12, 6, 48170545409),(11, 3, -1028556190668),(10, 1, -343632717853),(9, 8, -16613384474793),(8, 2, -1531630748029),(7, 3, -3429189963945),(6, 1, -1143843975612),(5, 3, -11660890741987),(4, 1, -2488385773380),(3, 2, -9174846931498),(2, 1, -4587943901947),(1, 1, -4587943901947),(0, 1, -4588204120046)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [73,74,84,85,92,93]
def hB000P00000_2 : List Nat := [106,107]
def batchB000 : List Choice := [⟨2,115,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,68,[26,27,37,38,45,46,59,60]⟩]
def batchB002 : List Choice := [⟨5,78,[1,13,24,32,42,43,48,49,55,63,64,65]⟩]
def batchB003 : List Choice := [⟨7,62,[1,11,12,13,14,25,31,32,37,38,39,40,48,53,59]⟩,⟨9,6,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[1]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩]
def batchB010 : List Choice := [⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB010)))⟩
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 15, 24053293400712179795882333785550904051023841319531612149781006280849560603628084920739887709962309618596701548115561834790717829947415825122654366002672081957740949556799345319297773495227842647318023439894415064035514188286518216794982210216617605624932990094736625625480660465169631113031302622057118458344275377336377426648779464665015727780304070152258448222023803979170250542670670789451410825727367307183147133670900401688828908336880459473862108090724845088011661395803326980692410388)] 6 1693617437200619522)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(2251799813685248, 6, 64736603506209526997235191276579743974298110158876122366033236811807221764811009574755996078107135609412119658347439162051462080387711934189094978969058926164005977557500519984720338292648685080520998932)] 1 47),(Sparse.frame 125 [(2251799813685248, 6, 69238626113872480663904803203899967562276291688496755108919512177776559785175720441463653362595392087449848489734394743970399085647608652441465146452502471357776734983307074187867667760997026912544874516)] 1 47),(Sparse.frame 126 [(1125899906842624, 9, 224134880345091253893048469658348377854108353490164367990457940453307217604661199292188965537366631157856132352314711272179538003876325856930985451012658386960684083574907797740202301072216128979814143485243165847037801385721479090684027677434939813069866653580485100956402921498130585852017788108820)] 1 47),(Sparse.frame 127 [(562949953421312, 15, 24053293400712179795882333785550904051023841319531612149781006280849560603628084920739887709962309618596701548115561834790717829947415825122654366002672081957740949556799345319297773495227842647318023439894415064035514188286518216794982210216617605624932990094736625625480660465169631113031302622057118458344275377336377426648779464665015727780304070152258448222023803979170250542670670789451410825727367307183147133670900401688828908336880459473862108090724845088011661395803326980692410388)] 3 197163019)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 115 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB010)))
end NOTTKernel.R02161

namespace NOTTKernel.R02161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02161
