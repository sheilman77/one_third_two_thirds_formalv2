import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001893414446,[],[[592483689437000000,0,0,1],[301002465717400000,0,3,4],[36057215959400000,0,5,6],[3522831444310000,7,0,1],[17614157221550000000,25,6,20,157],[2704877780000000,1,0],[2704877780000000,1,1],[2704877780000000,1,2],[2704877780000000,1,3],[2704877780000000,1,4],[2704877780000000,1,5],[2704877780000000,1,6]]⟩
def wire : List Int := (([7,1,-5760094495056,18,0,0,0,441736534425,0,0,1,1,1,1622926668,0,1,0,440113607757,2,1,1,793749191078,0,1,0,5572824237717,3,2,1,353635583321,0,2,2,880227215514,1,-704025313306,5,2,1,1352438890,0,1,1,540975556,7,3,1,353365095543] ++ [0,2,5,-1056037969959,3,811463334,11,3,1,353365095543,0,1,3,811463334,15,4,1,353094607765,0,2,11,1081951112,7,1081951112,23,4,1,353094607765,0,1,7,3011106608286,31,5,1,352824119987,0,2,23,1352438890,15,1352438890,39,4,1,353094607765,0,1]) ++ ([7,1081951112,47,5,1,352824119987,0,2,39,1352438890,15,1352438890,55,5,1,352824119987,0,2,39,3011377096064,23,1352438890,63,6,1,352553632209,0,3,55,1622926668,47,1622926668,31,1622926668,87,5,1,540975556,0,1,23,2123340320639,95,6,1,270487778,0,2] ++ [87,1622926668,31,2475893952848,119,6,1,270487778,0,2,87,1622926668,55,2115321793254,127,7,1,0,0,3,119,1893414446,95,1893414446,63,2467875425463]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,39,47,55,63,87,95,119,127],18,127,-5760094495056,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,441736534425,0,1856549355487,[],[0,1,2,3,5,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨1,1622926668,0,1416435747730,[(0, 440113607757)],[1,3,5,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,793749191078,0,3352971420981,[(0, 5572824237717)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,353635583321,0,2472744205467,[(2, 880227215514),(1, -704025313306)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1352438890,0,1415894772174,[(1, 540975556)],[5,7,15,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,353365095543,0,2471932742133,[(5, -1056037969959),(3, 811463334)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,353365095543,0,2471932742133,[(3, 811463334)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,353094607765,0,2470850791021,[(11, 1081951112),(7, 1081951112)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,353094607765,0,2118567646590,[(7, 3011106608286)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,352824119987,0,2469498352131,[(23, 1352438890),(15, 1352438890)],[31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,353094607765,0,2470850791021,[(7, 1081951112)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,352824119987,0,2469498352131,[(39, 1352438890),(15, 1352438890)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,352824119987,0,2117215207700,[(39, 3011377096064),(23, 1352438890)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,352553632209,0,2467875425463,[(55, 1622926668),(47, 1622926668),(31, 1622926668)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,540975556,0,3516341114,[(23, 2123340320639)],[87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,270487778,0,1893414446,[(87, 1622926668),(31, 2475893952848)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,270487778,0,1893414446,[(87, 1622926668),(55, 2115321793254)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(119, 1893414446),(95, 1893414446),(63, 2467875425463)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,23,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(17, 42, 15503286104018),(16, 9, 11060182016967),(15, 11, 3820771372947),(14, 3, 3698436589311),(13, 22, -53708794935002),(12, 6, -5335054111872),(11, 8, -28719759590674),(10, 3, -11701658344128),(9, 8, -19689685619152),(8, 3, -2671584372606),(7, 5, -17028920757666),(6, 2, -5329426315762),(5, 3, -11704904197464),(4, 1, -5319439911743),(3, 2, -5331049242430),(2, 1, -187270257339),(1, 1, -5319980887299),(0, 1, -5760094495056)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [85,90]
def batchB000 : List Choice := [⟨1,99,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,23,[]⟩,⟨7,8,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 40232783161298435579978110655972972680055824221869392562791367714023955609596506972211346095289720861444559167818016569303297952892016325873627683641914669431879817789949483467662284934395547562976653108617236329757897043323138672682233339057863719843809902941881832741792790507707198915719834232492005300661512466542311991368487379116306635495718914697809450637932210443309102714805163086870310183102115950716212704058751171958310370034619117279795612987706344942909367157715966519924723493612662736915090391052007377587857886638097)] 10 29801863707031615479851603990529)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 6, 1031480786834991714249364563052238483657584182655744491849362262528332901095309185391806863120194338045964724161994057011084177060040252112864811946351134387930439028775778102961752225173405356049)] 2 96295),(Sparse.frame 127 [(1125899906842624, 16, 40232783161298435579978110655972972680055824221869392562791367714023955609596506972211346095289720861444559167818016569303297952892016325873627683641914669431879817789949483467662284934395547562976653108617236329757897043323138672682233339057863719843809902941881832741792790507707198915719834232492005300661512466542311991368487379116306635495718914697809450637932210443309102714805163086870310183102115950716212704058751171958310370034619117279795612987706344942909367157715966519924723493612662736915090391052007377587857886638097)] 1 47)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07346

namespace NOTTKernel.R07346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07346
