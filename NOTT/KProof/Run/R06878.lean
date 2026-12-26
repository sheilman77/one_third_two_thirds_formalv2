import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026914453569,[],[[10052629345400000,4,1,2],[117286221910700000,4,3,4],[43633057437200000,7,4,5],[218165287186000000000,25,7,20,173],[33643066960000000,1,0],[33643066960000000,1,1],[33643066960000000,1,2],[33643066960000000,1,3],[33643066960000000,1,4],[33643066960000000,1,5],[33643066960000000,1,6],[33643066960000000,1,7]]⟩
def wire : List Int := (([8,1,-35951457290059,23,0,0,0,4397538511448,0,0,1,1,1,4401492518916,0,1,0,-3954007468,2,1,1,4286329597135,0,1,0,111208914313,3,2,1,4375667974154,0,2,2,-178676754038,1,51649089524,5,2,1,5661220203664,0,1,1,-2519455369496,7,3,1,5635395658902] ++ [0,2,5,77473634286,3,-3779183054244,11,3,1,3114057078801,0,1,3,3784832686059,15,4,1,4373784763549,0,2,11,-5038910738992,7,5046443581412,21,3,1,1297528360203,0,1,5,13091075530383,23,4,1,1271703815441,0,2,21,103298179048,7,17454767373844,31,5,1,10092920088,0,2]) ++ ([23,6308054476765,15,21818459217305,37,3,1,10021161640688,0,1,5,-13079824311072,39,4,1,9995337095926,0,2,37,103298179048,7,-17439765748096,47,5,1,8733726200573,0,2,39,6308054476765,15,-21799707185120,53,4,1,5657469797227,0,2,37,17454767373844,21,-17439765748096,55,5,1,5631645252465,0,3] ++ ([53,129122723810,39,21818459217305,23,-21799707185120,63,6,1,4370034357112,0,3,55,7569665372118,47,26182151060766,31,-26159648622144,79,5,1,4370420456853,0,1,15,16821533480,95,6,1,6728613392,0,2,79,26182151060766,31,20185840176,111,6,1,8730361893877,0,2,79,-26159648622144,47,20185840176,127,7] ++ [1,4366670050416,0,3,111,30545842904227,95,-30519590059168,63,23550146872,239,7,1,4363691843461,0,1,111,30566690352912,255,8,1,0,0,2,239,34909534747688,127,34933360403328])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255],23,255,-35951457290059,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4397538511448,0,21412974993568,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩] [⟨1,4401492518916,0,21416929001036,[(0, -3954007468)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,4286329597135,0,24238918226663,[(0, 111208914313)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,4375667974154,0,24417594980701,[(2, -178676754038),(1, 51649089524)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5661220203664,0,23936384370532,[(1, -2519455369496)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5635395658902,0,28196778034945,[(5, 77473634286),(3, -3779183054244)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3114057078801,0,21213504662649,[(3, 3784832686059)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4373784763549,0,26252415401641,[(11, -5038910738992),(7, 5046443581412)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1297528360203,0,10845308840149,[(5, 13091075530383)],[21,23,31,53,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1271703815441,0,10742010661101,[(21, 103298179048),(7, 17454767373844)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,10092920088,0,4433956184336,[(23, 6308054476765),(15, 21818459217305)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,10021161640688,0,60110466019972,[(5, -13079824311072)],[37,39,47,53,55,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,9995337095926,0,64345035139623,[(37, 103298179048),(7, -17439765748096)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,8733726200573,0,61139061610966,[(39, 6308054476765),(15, -21799707185120)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5657469797227,0,42655698646128,[(37, 17454767373844),(21, -17439765748096)],[53,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5631645252465,0,42526575922318,[(53, 129122723810),(39, 21818459217305),(23, -21799707185120)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4370034357112,0,34956910550200,[(55, 7569665372118),(47, 26182151060766),(31, -26159648622144)],[63,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4370420456853,0,30595921404926,[(15, 16821533480)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6728613392,0,4413770344160,[(79, 26182151060766),(31, 20185840176)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,8730361893877,0,65476225100600,[(79, -26159648622144),(47, 20185840176)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4366670050416,0,34933360403328,[(111, 30545842904227),(95, -30519590059168),(63, 23550146872)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,4363691843461,0,34909534747688,[(111, 30566690352912)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 34909534747688),(127, 34933360403328)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 70, 184392778933017),(21, 14, -362354170838713),(20, 56, -1898254719282270),(19, 14, -790287835779481),(18, 14, -179633506145531),(17, 5, -177085851511029),(16, 28, -929360321300500),(15, 10, -389034000750046),(14, 2, -76923480488987),(13, 9, -482585413719316),(12, 4, -221649136522347),(11, 1, -51554690978095),(10, 9, -133640082499916),(9, 4, -90794637315072),(8, 1, -25383791136640),(7, 5, -177169959178429),(6, 2, -64353021965669),(5, 3, -117878446479012),(4, 1, -38474866667023),(3, 2, -71922687337787),(2, 1, -35840248375746),(1, 1, -35955411297527),(0, 1, -35951457290059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,119,[]⟩]
def batchB001 : List Choice := [⟨2,70,[]⟩]
def batchB002 : List Choice := [⟨3,55,[]⟩]
def batchB003 : List Choice := [⟨5,70,[]⟩]
def batchB004 : List Choice := [⟨7,31,[]⟩,⟨11,20,[]⟩,⟨15,12,[]⟩]
def batchB007 : List Choice := [⟨21,41,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 21, 1447613150246401262631910196905690507741675583036271693115085776258191674022161992802687617731412930862662122914479297382680206226531487686491723738872554245856347482906019508174081367288742180738348541373306853478227011461569729741097459993021488468615637869028149878410540095262341509818528165234540558408986666818588462200455359520547835769226115734826901081499012855535548416292399424971153640229784951557845352717384001971147009825662450152860450586618459691553817988625432594305946286895510659799848634172586070159595082894668311953007239975775453833152715025471099176214897838761590758384290692417940542769588072800886150750948909604807197470779442277766072157321727415002822791460082536710754692945900152775307815871738763569992576702362306918334282698774)] 11 123367132186423687499175318024886273)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 7, 775675392697752147955079715295903487050102506485461771118790586741027075261768636516825291083075881418931805902439590191297793709752159532515006301875023379372425900908337448392830289534795788838319641377053194199062)] 1 95),(Sparse.frame 125 [(18014398509481984, 7, 24260729014517688222574478736203072403297607392910487474108419165442172506899269904592036606341789358471246728694076975337141715269390006207582025154692861667382867171113280611457918445088856004043002144089419551574374251457604570110265222211842070)] 2 194591),(Sparse.frame 126 [(36028797018963968, 9, 1433123527941790489764843612618579035798487562115737888198670408465020217878880438340824743557787917008496271991545500106293686567626439506470685113367915713068627191660427953873828582315583372453521186944764532560965880948892954872839779474396247329738618336248515095604323437335206907226471450331557942726913192615004512278)] 2 194591),(Sparse.frame 127 [(36028797018963968, 21, 1447613150246401262631910196905690507741675583036271693115085776258191674022161992802687617731412930862662122914479297382680206226531487686491723738872554245856347482906019508174081367288742180738348541373306853478227011461569729741097459993021488468615637869028149878410540095262341509818528165234540558408986666818588462200455359520547835769226115734826901081499012855535548416292399424971153640229784951557845352717384001971147009825662450152860450586618459691553817988625432594305946286895510659799848634172586070159595082894668311953007239975775453833152715025471099176214897838761590758384290692417940542769588072800886150750948909604807197470779442277766072157321727415002822791460082536710754692945900152775307815871738763569992576702362306918334282698774)] 4 816375199767)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 119 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 23 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB007)))
end NOTTKernel.R06878

namespace NOTTKernel.R06878
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06878
