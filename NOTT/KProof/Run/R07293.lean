import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000806102200,[],[[824033998581800000,0,0,1],[43416627871400000,0,4,5],[106426013570500000,0,6,7],[13061679988150000000,25,7,20,173],[1007627750000000,1,0],[1007627750000000,1,1],[1007627750000000,1,2],[1007627750000000,1,3],[1007627750000000,1,4],[1007627750000000,1,5],[1007627750000000,1,6],[1007627750000000,1,7]]⟩
def wire : List Int := (([8,1,-5514220754602,17,0,0,0,262039701963,0,0,1,1,1,261938939188,0,1,0,100762775,2,1,1,261938939188,0,1,0,8240440748593,3,2,1,261838176413,0,2,2,201525550,1,201525550,5,2,1,261838176413,0,1,1,201525550,7,3,1,261737413638] ++ [0,2,5,302288325,3,302288325,11,3,1,261737413638,0,1,3,302288325,15,4,1,261636650863,0,2,11,403051100,7,403051100,21,3,1,261737413638,0,1,5,302288325,23,4,1,261636650863,0,2,21,403051100,7,403051100,31,5,1,261535888088,0,2]) ++ ([23,503813875,15,503813875,47,5,1,261535888088,0,1,15,434670092589,63,6,1,261435125313,0,2,47,604576650,31,604576650,111,6,1,261435125313,0,1,47,604576650,127,7,1,261334362538,0,2,111,705339425,63,705339425,191,7,1,100762775,0,1,63,2893600673471] ++ [255,8,1,0,0,2,191,806102200,127,2090674900304]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255],17,255,-5514220754602,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,262039701963,0,2093496258004,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255]⟩] (HAppend.hAppend [⟨1,261938939188,0,2093395495229,[(0, 100762775)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255]⟩] [⟨2,261938939188,0,2093395495229,[(0, 8240440748593)],[2,3,7,11,15,23,31,47,63,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,261838176413,0,2093193969679,[(2, 201525550),(1, 201525550)],[3,7,11,15,23,31,47,63,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,261838176413,0,2093193969679,[(1, 201525550)],[5,7,15,21,23,31,47,63,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,261737413638,0,2092891681354,[(5, 302288325),(3, 302288325)],[7,15,23,31,47,63,111,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,261737413638,0,2092891681354,[(3, 302288325)],[11,15,31,47,63,111,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,261636650863,0,2092488630254,[(11, 403051100),(7, 403051100)],[15,31,47,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,261737413638,0,2092891681354,[(5, 302288325)],[21,23,31,63,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,261636650863,0,2092488630254,[(21, 403051100),(7, 403051100)],[23,31,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,261535888088,0,2091984816379,[(23, 503813875),(15, 503813875)],[31,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,261535888088,0,2091984816379,[(15, 434670092589)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,261435125313,0,2091380239729,[(47, 604576650),(31, 604576650)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,261435125313,0,2091380239729,[(47, 604576650)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,261334362538,0,2090674900304,[(111, 705339425),(63, 705339425)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,100762775,0,806102200,[(63, 2893600673471)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(191, 806102200),(127, 2090674900304)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,191]⟩
def initial : Sparse.Cells := [(16, 33, 3755037125980),(15, 14, 6713474442676),(14, 19, -42692545853272),(13, 5, -8909012316429),(12, 14, -33796934985918),(11, 5, -8912035199679),(10, 9, -24893363859339),(9, 4, -13812512521590),(8, 1, -5513616177952),(7, 5, -11085385662624),(6, 2, -2786892370086),(5, 3, -8300508548038),(4, 1, -5513918466277),(3, 2, -2787496946736),(2, 1, 2726219993991),(1, 1, -5514119991827),(0, 1, -5514220754602)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,132,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,6,[]⟩,⟨5,61,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩]
def batchB007 : List Choice := [⟨21,20,[]⟩,⟨23,7,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 15304272207905763235982173686051533749458566914999076018442419066272145675946053523964594056607636916680781285681611019509792345786885908894922479686829627893158937554828244139611221222408172337125461855954857126520650664880115397248100318346015510938432260743124968937319921117048273651420681455928484176595458560329241949151766984919181065827408653268680236923871489743672736978539847252822698562267212758938587570786006503738421388032145498967919179272999921865321030769749220605928494274813345808)] 13 691748940006886117622776647976135382013953)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 12, 731538690342132143767742565085983559015470070842076427651563009014538991271410835942706799664011422652751535560861889668230831356273405809821061863840029217459180307989628468088782988364906693065245881031605787535856897738916615743597276303511895081693860449404281004232860615900911223880750331502819215818239874411581671454649228489325046112812991423336684633108415385777234676890370347517374653109592080)] 5 2235161374717983),(Sparse.frame 127 [(1125899906842624, 15, 15304272207905763235982173686051533749458566914999076018442419066272145675946053523964594056607636916680781285681611019509792345786885908894922479686829627893158937554828244139611221222408172337125461855954857126520650664880115397248100318346015510938432260743124968937319921117048273651420681455928484176595458560329241949151766984919181065827408653268680236923871489743672736978539847252822698562267212758938587570786006503738421388032145498967919179272999921865321030769749220605928494274813345808)] 10 80530175474342670946239569221639)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 132 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 36 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R07293

namespace NOTTKernel.R07293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07293
