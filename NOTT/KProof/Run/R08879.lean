import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨5700240000000000,57003645416571584640,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,4,13,29,16,45],[[2238501147812191080000000,0,3,4],[517964840982749160000000,0,6,7],[948883015213772184000000,15],[9714053327088801600000000,1,7],[1556770714480800000000,1,0],[1556770714480800000000,1,1],[1556770714480800000000,1,2],[1556770714480800000000,1,3],[1556770714480800000000,1,4],[1556770714480800000000,1,5],[1556770714480800000000,1,6],[1,33,5,0,28466490456413165520000000000],[1,34,5,1,28466490456413165520000000000],[1,33,7,0,28466490456413165520000000000],[1,34,7,1,9488830152137721840000000000],[1,33,15,0,28466490456413165520000000000],[1,34,15,1,5693298091282633104000000000],[1,33,21,0,28466490456413165520000000000],[1,34,21,1,28466490456413165520000000000],[1,33,23,0,56932980912826331040000000000],[1,34,23,1,14233245228206582760000000000],[1,33,31,0,85399471369239496560000000000],[1,34,31,1,9488830152137721840000000000],[1,33,47,0,28466490456413165520000000000],[1,34,47,1,4066641493773309360000000000],[1,33,63,0,113865961825652662080000000000],[1,34,63,1,7116622614103291380000000000],[1,33,87,0,56932980912826331040000000000],[1,34,87,1,14233245228206582760000000000],[1,33,95,0,142332452282065827600000000000],[1,34,95,1,10948650175543525200000000000],[1,33,127,0,256198414107718489680000000000],[1,34,127,1,8834428072679947920000000000],[1,33,191,0,113865961825652662080000000000],[1,34,191,1,7116622614103291380000000000],[1,33,255,0,370064375933371151760000000000],[1,34,255,1,8223652798519358928000000000]]⟩
def wire : List Int := (([8,7,-1548806235121,19,0,0,0,170605987153,0,0,1,1,0,170578676536,0,1,0,27310617,2,1,0,170578676536,0,1,0,27310617,3,2,1,170551365919,0,2,2,54621234,1,54621234,5,2,1,170551365919,-4993910862773,1,1,54621234,7,3,1,170524055302] ++ [-1664636954258,2,5,81931851,3,81931851,11,3,1,170524055302,0,1,3,81931851,15,4,1,170496744685,-998782172555,2,11,109242468,7,109242468,21,3,1,170524055302,-4993910862773,1,5,3927111579396,23,4,1,170496744685,-2496955431387,2,21,109242468,7,3927138890013,31,5,1,170469434068,-1664636954258,2]) ++ ([23,136553085,15,136553085,43,4,1,170496744685,0,1,11,109242468,47,5,1,170469434068,-713415837539,2,43,136553085,15,136553085,63,6,1,170442123451,-1248477715694,2,47,163863702,31,163863702,87,5,1,170469434068,-2496955431387,1,23,136553085,95,6,1,170442123451,-1920734947221,2,87,163863702] ++ [31,163863702,127,7,1,170414812834,-1549834405689,2,95,191174319,63,191174319,191,7,1,27310617,-1248477715694,1,63,2101575677303,255,8,1,0,-1442685360357,2,191,218484936,127,1363318502672]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,191,255],19,255,-1548806235121,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,170605987153,0,1364083199948,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,191,255]⟩] [⟨1,170578676536,0,1364055889331,[(0, 27310617)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,170578676536,0,1364055889331,[(0, 27310617)],[2,3,7,11,15,23,31,43,47,63,87,95,127,191,255]⟩] [⟨3,170551365919,0,1364001268097,[(2, 54621234),(1, 54621234)],[3,7,11,15,23,31,43,47,63,87,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,170551365919,-4993910862773,1364001268097,[(1, 54621234)],[5,7,15,21,23,31,47,63,87,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,170524055302,-1664636954258,1363919336246,[(5, 81931851),(3, 81931851)],[7,15,23,31,47,63,87,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,170524055302,0,1363919336246,[(3, 81931851)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,170496744685,-998782172555,1363810093778,[(11, 109242468),(7, 109242468)],[15,31,47,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,170524055302,-4993910862773,1363919336246,[(5, 3927111579396)],[21,23,31,63,87,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,170496744685,-2496955431387,1363810093778,[(21, 109242468),(7, 3927138890013)],[23,31,63,87,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,170469434068,-1664636954258,1363673540693,[(23, 136553085),(15, 136553085)],[31,63,95,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,170496744685,0,1363810093778,[(11, 109242468)],[43,47,63,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,170469434068,-713415837539,1363673540693,[(43, 136553085),(15, 136553085)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,170442123451,-1248477715694,1363509676991,[(47, 163863702),(31, 163863702)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,170469434068,-2496955431387,1363673540693,[(23, 136553085)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,170442123451,-1920734947221,1363509676991,[(87, 163863702),(31, 163863702)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,170414812834,-1549834405689,1363318502672,[(95, 191174319),(63, 191174319)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,27310617,-1248477715694,218484936,[(63, 2101575677303)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,-1442685360357,0,[(191, 218484936),(127, 1363318502672)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,87,95,127,191]⟩
def initial : Sparse.Cells := [(18, 45, 1411648325838),(17, 16, 4585962581300),(16, 29, -42714046591946),(15, 13, -13680342391645),(14, 4, -473289438832),(13, 16, -29039248255548),(12, 7, -15832686893835),(11, 2, -3097066257902),(10, 9, -13209183180936),(9, 4, -473835651172),(8, 1, -2615523586647),(7, 5, -12736576507530),(6, 2, -3097284742838),(5, 3, -9639837977031),(4, 1, -6542635166043),(3, 2, -3097448606540),(2, 1, -1548778924504),(1, 1, -1548778924504),(0, 1, -1548806235121)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩]
def batchB001 : List Choice := [⟨5,120,[]⟩]
def batchB002 : List Choice := [⟨7,23,[]⟩,⟨11,22,[]⟩,⟨15,15,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨43,4,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 82100450961888282500303145277692240527047032636667782889696974256768861513108225864963347181237937079646913722241735788648939011308811051243492516655521777081412934536146372565240966511024654241242330199473005541654846422233436035595060851015160481801221837970232041296278839771487619871073951597357515417690011889046385384135805141941510079694843087724384519157486679104909493235719452346989952431256632619955889643919020050)] 11 164915665596711232494083901375920133)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 8, 340142265749508891772842727987569469160951990770657369977523519264605129968153722576072291289149627789432418187810064433923119252061392608194273637162402470329179657900401754883337380118911309098584278129583772615910090004190322706)] 2 260191),(Sparse.frame 126 [(1125899906842624, 8, 5625031552642335185320400061883539609581672578276663985862894917613842159258938166915530810080939467614687980793127068673404378057991785132863671724342794878618040377963011356032651740388483701259839181608569308217519645296933871155655545112361801048018843420770322)] 5 2235023935764511),(Sparse.frame 127 [(562949953421312, 13, 82100450961888282500303145277692240527047032636667782889696974256768861513108225864963347181237937079646913722241735788648939011308811051243492516655521777081412934536146372565240966511024654241242330199473005541654846422233436035595060851015160481801221837970232041296278839771487619871073951597357515417690011889046385384135805141941510079694843087724384519157486679104909493235719452346989952431256632619955889643919020050)] 8 19198710284744300005734421)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 120 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08879

namespace NOTTKernel.R08879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08879
