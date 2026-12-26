import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001251299398,[],[[624023242845400000,0,0,1],[311883649269400000,0,3,4],[40881286050300000,0,5,6],[11605910917400000000,25,6,20,157],[1787570570000000,1,0],[1787570570000000,1,1],[1787570570000000,1,2],[1787570570000000,1,3],[1787570570000000,1,4],[1787570570000000,1,5],[1787570570000000,1,6]]⟩
def wire : List Int := (([7,1,-5088377139349,19,0,0,0,233369517747,0,0,1,1,1,233190760690,0,1,0,178757057,2,1,1,233190760690,0,1,0,6240411185511,3,2,1,233012003633,0,2,2,357514114,1,357514114,5,2,1,233012003633,0,1,1,357514114,7,3,1,232833246576] ++ [0,2,5,536271171,3,536271171,11,3,1,232833246576,0,1,3,536271171,15,4,1,232654489519,0,2,11,715028228,7,715028228,21,3,1,232833246576,0,1,5,3119372763865,23,4,1,232654489519,0,2,21,715028228,7,3119551520922,31,5,1,232475732462,0,2]) ++ ([23,893785285,15,893785285,39,4,1,232654489519,0,1,7,715028228,47,5,1,232475732462,0,2,39,893785285,15,893785285,55,5,1,232475732462,0,2,39,3119730277979,23,893785285,63,6,1,232296975405,0,3,55,1072542342,47,1072542342,31,1072542342,87,5,1,357514114] ++ [0,1,23,1570297737528,95,6,1,178757057,0,2,87,1072542342,31,1802594712933,119,6,1,178757057,0,2,87,1072542342,55,1393781852430,127,7,1,0,0,3,119,1251299399,95,1251299399,63,1626078827835]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119,127],19,127,-5088377139349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,233369517747,0,1629832726032,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119,127]⟩] [⟨1,233190760690,0,1629653968975,[(0, 178757057)],[1,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,233190760690,0,1629653968975,[(0, 6240411185511)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,233012003633,0,1629296454861,[(2, 357514114),(1, 357514114)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,233012003633,0,1629296454861,[(1, 357514114)],[5,7,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,232833246576,0,1628760183690,[(5, 536271171),(3, 536271171)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,232833246576,0,1628760183690,[(3, 536271171)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,232654489519,0,1628045155462,[(11, 715028228),(7, 715028228)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,232833246576,0,1396641965342,[(5, 3119372763865)],[21,23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,232654489519,0,1395926937114,[(21, 715028228),(7, 3119551520922)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,232475732462,0,1627151370177,[(23, 893785285),(15, 893785285)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,232654489519,0,1628045155462,[(7, 715028228)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,232475732462,0,1627151370177,[(39, 893785285),(15, 893785285)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,232475732462,0,1395033151829,[(39, 3119730277979),(23, 893785285)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,232296975405,0,1626078827835,[(55, 1072542342),(47, 1072542342),(31, 1072542342)],[63,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,357514114,0,2323841741,[(23, 1570297737528)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,178757057,0,1251299399,[(87, 1072542342),(31, 1802594712933)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨17,178757057,0,1251299399,[(87, 1072542342),(55, 1393781852430)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(119, 1251299399),(95, 1251299399),(63, 1626078827835)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(18, 48, 20680485009829),(17, 11, 13123624031912),(16, 13, 6302834864683),(15, 4, 4650411074226),(14, 24, -37801896940382),(13, 7, -1287550178692),(12, 8, -21964868982590),(11, 3, -9019536277883),(10, 9, -14575218795308),(9, 4, -1630779875886),(8, 1, -1968468104313),(7, 5, -12952482986987),(6, 2, -3934376765560),(5, 3, -9021681362567),(4, 1, -5087840868178),(3, 2, -3935449307902),(2, 1, 1152034046162),(1, 1, -5088198382292),(0, 1, -5088377139349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [125,138,142,145]
def batchB000 : List Choice := [⟨1,157,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,7,[]⟩,⟨3,16,[]⟩,⟨5,30,[]⟩,⟨7,12,[]⟩,⟨11,7,[4]⟩,⟨15,6,[3]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩]
def batchB012 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11100232860507707088626424961384499814051220931857378464019739371690035173023423737521647777641057714453496925362163218783737621973621429623722862910662072847058976825378326091094056148680306142661667152085349937855782151988380694449822818209449977623225532757828729820511311596069553512083053434477693358131552804630752963484254186123118922372434332124961127190193836057677762454577961802625501225419341714975908157360274093513733254460175616138765839632127827959490965733564218023610354903935028516381717172275071066271682228326596164138211547574273576978)] 11 61034216872001191368779428010137601)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 12, 975754551542109791737489362550923644484660550815335360580758175471742578853966570650618348056165033690678871112359272178008177809499316955918011261091244501347853159620163173514586766499111977736747707805098636768498917836405830111305254634724079910318232066006131990174215431969098178274761009743265229778356480391014882596275577590486798310602271254479932555341970226870120993744921874020380559464968210)] 2 96295),(Sparse.frame 126 [(1125899906842624, 14, 784590460329859553651429980410203701499323585163216532922240792275355917164774449492031425871669255225416416936439311103532556122874337617529916054031626998310277343065861886917952797578298967070702160402396440528975638225993860530957028166529583565264510896692207874257405172170693534387624199245696244533543969505668782923589342720999579162092090360822653854355744865426921733250380116259002754879628499172567158480285194562865961555494782209796704191003181182994)] 4 403890534411),(Sparse.frame 127 [(562949953421312, 17, 11100232860507707088626424961384499814051220931857378464019739371690035173023423737521647777641057714453496925362163218783737621973621429623722862910662072847058976825378326091094056148680306142661667152085349937855782151988380694449822818209449977623225532757828729820511311596069553512083053434477693358131552804630752963484254186123118922372434332124961127190193836057677762454577961802625501225419341714975908157360274093513733254460175616138765839632127827959490965733564218023610354903935028516381717172275071066271682228326596164138211547574273576978)] 9 14551691263199136583514077189)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 157 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 61 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R06949

namespace NOTTKernel.R06949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06949
