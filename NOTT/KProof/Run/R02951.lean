import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004550080976,[],[[493991612621100000,0,2,3],[477879090727200000,0,3,4],[2818617266390000000,1,7],[5687601220000000,1,0],[5687601220000000,1,1],[5687601220000000,1,2],[5687601220000000,1,3],[5687601220000000,1,4],[5687601220000000,1,5],[5687601220000000,1,6]]⟩
def wire : List Int := (([8,2,-5902698188197,24,0,0,0,285843047493,0,0,1,1,0,285274287371,0,1,0,568760122,2,1,1,285274287371,0,1,0,568760122,3,2,1,284705527249,0,2,2,1137520244,1,1137520244,5,2,1,284705527249,0,1,1,1137520244,7,3,1,284136767127] ++ [0,2,5,1706280366,3,1706280366,9,2,1,284705527249,0,1,1,4941053646455,11,3,1,284136767127,0,2,9,1706280366,3,4941622406577,13,3,1,284136767127,0,2,9,1706280366,5,1706280366,15,4,1,283568007005,0,3,13,2275040488,11,2275040488,7,2275040488,19,3]) ++ ([1,284136767127,0,1,3,4780497187638,23,4,1,283568007005,0,2,19,2275040488,7,4781065947760,27,4,1,283568007005,0,2,19,4942191166699,11,2275040488,31,5,1,282999246883,0,3,27,2843800610,23,2843800610,15,2843800610,39,4,1,283568007005,0,1,7,2275040488,47,5] ++ ([1,282999246883,0,2,39,2843800610,15,2843800610,55,5,1,282999246883,0,2,39,4781634707882,23,2843800610,63,6,1,282430486761,0,3,55,3412560732,47,3412560732,31,3412560732,87,5,1,282999246883,0,1,23,2843800610,95,6,1,282430486761,0,2,87,3412560732,31,3412560732] ++ [119,6,1,282430486761,0,2,87,3412560732,55,3412560732,127,7,1,281861726639,0,3,119,3981320854,95,3981320854,63,3981320854,247,7,1,568760122,0,1,119,1973032086473,255,8,1,0,0,2,247,4550080976,127,2254893813112])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,247,255],24,255,-5902698188197,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,285843047493,0,2270819096528,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,247,255]⟩] [⟨1,285274287371,0,2270250336406,[(0, 568760122)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,285274287371,0,2270250336406,[(0, 568760122)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,284705527249,0,2269112816162,[(2, 1137520244),(1, 1137520244)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,284705527249,0,2269112816162,[(1, 1137520244)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,284136767127,0,2267406535796,[(5, 1706280366),(3, 1706280366)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,284705527249,0,2269112816162,[(1, 4941053646455)],[9,11,13,15,27,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,284136767127,0,2267406535796,[(9, 1706280366),(3, 4941622406577)],[11,15,27,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,284136767127,0,2267406535796,[(9, 1706280366),(5, 1706280366)],[13,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,283568007005,0,2265131495308,[(13, 2275040488),(11, 2275040488),(7, 2275040488)],[15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,284136767127,0,1986113569279,[(3, 4780497187638)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,283568007005,0,1983838528791,[(19, 2275040488),(7, 4781065947760)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,283568007005,0,2265131495308,[(19, 4942191166699),(11, 2275040488)],[27,31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,282999246883,0,2262287694698,[(27, 2843800610),(23, 2843800610),(15, 2843800610)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,283568007005,0,2265131495308,[(7, 2275040488)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,282999246883,0,2262287694698,[(39, 2843800610),(15, 2843800610)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,282999246883,0,1980994728181,[(39, 4781634707882),(23, 2843800610)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,282430486761,0,2258875133966,[(55, 3412560732),(47, 3412560732),(31, 3412560732)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,282999246883,0,1980994728181,[(23, 2843800610)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,282430486761,0,2258875133966,[(87, 3412560732),(31, 3412560732)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,282430486761,0,1977582167449,[(87, 3412560732),(55, 3412560732)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,281861726639,0,2254893813112,[(119, 3981320854),(95, 3981320854),(63, 3981320854)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨22,568760122,0,4550080976,[(119, 1973032086473)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(247, 4550080976),(127, 2254893813112)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(23, 86, 45955662413803),(22, 13, 11193893985430),(21, 73, -129904630981491),(20, 13, -14455523138719),(19, 23, -33682611166442),(18, 5, -5576879395475),(17, 37, -82057133098672),(16, 8, -8923007032760),(15, 11, -45076170145193),(14, 3, -17691031760931),(13, 18, -28184220667803),(12, 5, 4772109510714),(11, 5, -5591098398525),(10, 2, -2240989440386),(9, 8, -27416420190972),(8, 2, -6858655128719),(7, 3, -2878108503762),(6, 1, -961075781620),(5, 3, -17697856882395),(4, 1, -5900991907831),(3, 2, -11801983815662),(2, 1, -5902129428075),(1, 1, -5902129428075),(0, 1, -5902698188197)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩]
def batchB001 : List Choice := [⟨3,40,[]⟩]
def batchB002 : List Choice := [⟨5,70,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,10,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R02951

namespace NOTTKernel.R02951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02951
