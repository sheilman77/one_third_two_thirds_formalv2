import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002240520079,[],[[563361583079900000,0,3,4],[87357593053500000,0,5,6],[301499433278600000,0,6,7],[23890695293950000000,25,7,20,173],[2800650100000000,1,0],[2800650100000000,1,1],[2800650100000000,1,2],[2800650100000000,1,3],[2800650100000000,1,4],[2800650100000000,1,5],[2800650100000000,1,6],[2800650100000000,1,7]]⟩
def wire : List Int := (([8,1,-7323773243133,23,0,0,0,480054425959,0,0,1,1,1,479774360949,0,1,0,280065010,2,1,1,479774360949,0,1,0,280065010,3,2,1,479494295939,0,2,2,560130020,1,560130020,5,2,1,479494295939,0,1,1,560130020,7,3,1,479214230929] ++ [0,2,5,840195030,3,840195030,11,3,1,479214230929,0,1,3,840195030,15,4,1,478934165919,0,2,11,1120260040,7,1120260040,21,3,1,479214230929,0,1,5,5634456025829,23,4,1,478934165919,0,2,21,1120260040,7,5634736090839,31,5,1,478654100909,0,2]) ++ ([23,1400325050,15,1400325050,37,3,1,479214230929,0,1,5,840195030,39,4,1,478934165919,0,2,37,1120260040,7,1120260040,47,5,1,478654100909,0,2,39,1400325050,15,1400325050,53,4,1,478934165919,0,2,37,5634736090839,21,1120260040,55,5,1,478654100909,0,3] ++ ([53,1400325050,39,5635016155849,23,1400325050,63,6,1,478374035899,0,3,55,1680390060,47,1680390060,31,1680390060,95,6,1,478374035899,0,1,31,875256320595,127,7,1,478093970889,0,2,95,1960455070,63,1960455070,159,6,1,560130020,0,1,31,5883558158120,191,7,1,280065010] ++ [0,2,159,1960455070,63,6361652129009,223,7,1,280065010,0,2,159,875536385605,95,3346657796223,255,8,1,0,0,3,223,2240520080,191,2240520080,127,3824751767112])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255],23,255,-7323773243133,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,480054425959,0,3832593587392,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255]⟩] [⟨1,479774360949,0,3832313522382,[(0, 280065010)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,479774360949,0,3832313522382,[(0, 280065010)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨3,479494295939,0,3831753392362,[(2, 560130020),(1, 560130020)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,479494295939,0,3831753392362,[(1, 560130020)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,479214230929,0,3830913197332,[(5, 840195030),(3, 840195030)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,479214230929,0,3830913197332,[(3, 840195030)],[11,15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,478934165919,0,3829792937292,[(11, 1120260040),(7, 1120260040)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,479214230929,0,3830913197332,[(5, 5634456025829)],[21,23,31,53,55,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,478934165919,0,3829792937292,[(21, 1120260040),(7, 5634736090839)],[23,31,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,478654100909,0,3828392612242,[(23, 1400325050),(15, 1400325050)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,479214230929,0,3830913197332,[(5, 840195030)],[37,39,47,53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,478934165919,0,3829792937292,[(37, 1120260040),(7, 1120260040)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,478654100909,0,3828392612242,[(39, 1400325050),(15, 1400325050)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,478934165919,0,3829792937292,[(37, 5634736090839),(21, 1120260040)],[53,55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,478654100909,0,3828392612242,[(53, 1400325050),(39, 5635016155849),(23, 1400325050)],[55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,478374035899,0,3826712222182,[(55, 1680390060),(47, 1680390060),(31, 1680390060)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,478374035899,0,3348898316303,[(31, 875256320595)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,478093970889,0,3824751767112,[(95, 1960455070),(63, 1960455070)],[127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,560130020,0,4200975150,[(31, 5883558158120)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,280065010,0,2240520080,[(159, 1960455070),(63, 6361652129009)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,280065010,0,2240520080,[(159, 875536385605),(95, 3346657796223)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 2240520080),(191, 2240520080),(127, 3824751767112)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(22, 92, 54086442530418),(21, 18, 12145703767585),(20, 37, 61723889091653),(19, 9, 9610336334429),(18, 37, -161422194316364),(17, 9, -35464380203296),(16, 28, -126030350950658),(15, 10, -16859564371840),(14, 2, -3374713524468),(13, 9, -65876150411847),(12, 4, -29283890372132),(11, 1, -7322092853073),(10, 9, -43341687088651),(9, 4, -6749427048936),(8, 1, -1688477022274),(7, 5, -36604862965165),(6, 2, -14644185706146),(5, 3, -21966278559219),(4, 1, -7322933048103),(3, 2, -14645866096206),(2, 1, -7323493178123),(1, 1, -7323493178123),(0, 1, -7323773243133)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,122,[]⟩]
def batchB001 : List Choice := [⟨2,100,[]⟩]
def batchB002 : List Choice := [⟨3,55,[]⟩]
def batchB003 : List Choice := [⟨5,43,[]⟩,⟨7,22,[]⟩]
def batchB005 : List Choice := [⟨11,61,[1,23,26,28,42,45,57,60]⟩,⟨15,18,[14,17]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨37,14,[]⟩,⟨39,9,[]⟩,⟨47,6,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨95,1,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB010)))⟩
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 21, 13426786558533062474754404946277314229314817277747778621375030240318568357571861838266291288474358456574140619131784522485828792074262154517272660958425488636180496811972798191835488696663633672456900048837248179886067833803661533457206187996004800341232230608176750875920533111890449396010193641925349461267874556611123222242584884924307292511801404852414176852587356339617939388928991353236901872857144243818414334965422550902083637401548536630680181044800469856212541017073944559058483695286009736232662799924836099856930313172088067396128222315741256606286259418654054236298699515816252314580066230446469927400260869547645426599054501405088557715997743123895164791589865141376531732118070775914006918084706326)] 17 12168627759879712183103099888144966405449705976930244609)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 11, 675949804786375350713675351238144299314819459799151088061636071856163397055224298553878045867268072279200464673302317837795960964648016358855278473312307286056670334823940542439690880244985183726041053889200380256758760287390892620239099234979131671411929639468162906540913132757761500850865457488425322705144360414573459291934680844880162515629665612123758371886077428508377110)] 3 532871231),(Sparse.frame 127 [(2251799813685248, 21, 13426786558533062474754404946277314229314817277747778621375030240318568357571861838266291288474358456574140619131784522485828792074262154517272660958425488636180496811972798191835488696663633672456900048837248179886067833803661533457206187996004800341232230608176750875920533111890449396010193641925349461267874556611123222242584884924307292511801404852414176852587356339617939388928991353236901872857144243818414334965422550902083637401548536630680181044800469856212541017073944559058483695286009736232662799924836099856930313172088067396128222315741256606286259418654054236298699515816252314580066230446469927400260869547645426599054501405088557715997743123895164791589865141376531732118070775914006918084706326)] 12 337747267927782429206093325561726281743)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 122 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1154553454374044121583784148615589867335727889809135329091963659154273204398391281947165064834876117207110069750470627067372122173518296858608345965710772716150797588639641037050076669649513519089226633071575520021871089480207819197548441684819239396794349663303403362789353824121252485028642727018080121641790699632396783214346019427253208829130606580498029965299741450762304093414394619405504626542745151825719141095287239892802417252021326901073429718596425212170275864575923118836685559916387644738071305033686162982401696822759825510908106420629554687699996020491229233174)] 13 691706404716096556894503582570278815799298)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1154553454374044121583784148615589867335727889809135329091963659154273204398391281947165064834876117207110069750470627067372122173518296858608345965710772716150797588639641037050076669649513519089226633071575520021871089480207819197548441684819239396794349663303403362789353824121252485028642727018080121641790699632396783214346019427253208829130606580498029965299741450762304093414394619405504626542745151825719141095287239892802417252021326901073429718596425212170275864575923118836685559916387644738071305033686162982401696822759825510908106420629554687699996020491229233174)] 4 1091320281143)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 100 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB010)))
end NOTTKernel.R06891

namespace NOTTKernel.R06891
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06891
