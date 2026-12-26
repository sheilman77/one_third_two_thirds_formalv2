import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010897515927,[],[[37094525529990000,7,4,5],[25810948940020000,7,7,8],[3709452552999000000,27,9418],[12108351030000000,1,0],[12108351030000000,1,1],[12108351030000000,1,2],[12108351030000000,1,3],[12108351030000000,1,4],[12108351030000000,1,5],[12108351030000000,1,6],[12108351030000000,1,7],[12108351030000000,1,8]]⟩
def wire : List Int := (([9,6,-32909236473483,23,0,0,0,3720350068924,-22256715317994,0,1,1,0,3719139233821,-22256715317994,1,0,1210835103,2,1,1,3719139233821,0,1,0,1210835103,3,2,1,3717928398718,0,2,2,2421670206,1,2421670206,5,2,1,3717928398718,-22256715317994,1,1,2421670206,7,3,1,4638701995663] ++ [0,2,5,-2762320790835,3,-2762320790835,9,2,1,3717928398718,-22256715317994,1,1,2421670206,11,3,1,3716717563615,0,2,9,3632505309,3,3632505309,13,3,1,3716717563615,-22256715317994,2,9,3632505309,5,3632505309,15,4,1,4637491160560,0,3,13,-3683094387780,11,-3683094387780,7,4843340412,23,4]) ++ ([1,6054175514,0,1,7,18530591280596,31,5,1,4843340411,0,2,23,6054175515,15,23163239100745,39,4,1,8346943713559,0,1,7,-14832966871584,47,5,1,8987264014361,0,2,39,-3201601504010,15,-21748864269005,55,5,1,3714295893410,0,2,39,23163239100745,23,-18541208589480,63,6,1,4354616194212] ++ ([0,3,55,-3841921804812,47,27795886920894,31,-26098637122806,95,6,1,3632505308,0,1,31,7265010618,127,7,1,4353405359109,0,2,95,-30448409976607,63,8475845721,255,8,1,1129568494100,0,1,127,25790694920072,303,6,1,7857695520261,0,1,47,6777410964600,319,7,1,3225047700112,0,2] ++ [303,32428534741043,63,7906979458700,383,8,1,3223836865009,0,2,319,9686680824,127,9036547952800,511,9,1,0,0,2,383,29014531785081,255,10166116446900])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,303,319,383,511],23,511,-32909236473483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3720350068924,-22256715317994,21293623571568,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,303,319,383,511]⟩] [⟨1,3719139233821,-22256715317994,21292412736465,[(0, 1210835103)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,3719139233821,0,21292412736465,[(0, 1210835103)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,303,319,383,511]⟩] (HAppend.hAppend [⟨3,3717928398718,0,21289991066259,[(2, 2421670206),(1, 2421670206)],[3,7,11,15,23,31,39,47,55,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3717928398718,-22256715317994,21289991066259,[(1, 2421670206)],[5,7,13,15,23,31,39,47,55,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4638701995663,0,24052311857094,[(5, -2762320790835),(3, -2762320790835)],[7,15,23,31,39,47,55,63,95,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3717928398718,-22256715317994,24999443619257,[(1, 2421670206)],[9,11,13,15,31,47,63,95,127,255,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3716717563615,0,24995811113948,[(9, 3632505309),(3, 3632505309)],[11,15,31,47,63,95,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3716717563615,-22256715317994,24995811113948,[(9, 3632505309),(5, 3632505309)],[13,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4637491160560,0,28678905501728,[(13, -3683094387780),(11, -3683094387780),(7, 4843340412)],[15,31,47,63,95,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6054175514,0,5521720576498,[(7, 18530591280596)],[23,31,55,63,95,127,255,319,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4843340411,0,5515666400983,[(23, 6054175515),(15, 23163239100745)],[31,63,95,127,255,319,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8346943713559,0,55286604508626,[(7, -14832966871584)],[39,47,55,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,8987264014361,0,63761174133587,[(39, -3201601504010),(15, -21748864269005)],[47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3714295893410,0,32123365407881,[(39, 23163239100745),(23, -18541208589480)],[55,63,127,255,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4354616194212,0,35965287212693,[(55, -3841921804812),(47, 27795886920894),(31, -26098637122806)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,3632505308,0,5508401390365,[(31, 7265010618)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4353405359109,0,35956811366972,[(95, -30448409976607),(63, 8475845721)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,1129568494100,0,10166116446900,[(127, 25790694920072)],[255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨19,7857695520261,0,61452753206948,[(47, 6777410964600)],[303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3225047700112,0,29024218465905,[(303, 32428534741043),(63, 7906979458700)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,3223836865009,0,29014531785081,[(319, 9686680824),(127, 9036547952800)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 29014531785081),(255, 10166116446900)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,303,319,383]⟩
def initial : Sparse.Cells := [(22, 117, 141327097126262),(21, 78, -2059058423344781),(20, 39, -946797971978934),(19, 11, -550461446454265),(18, 39, -459226500194375),(17, 39, -1465063602077183),(16, 11, -155922583494952),(15, 28, -974445832519742),(14, 6, -189048583793223),(13, 11, -625012967064865),(12, 3, -151502674891779),(11, 11, -156002498611750),(10, 3, -51412000435239),(9, 8, -289914573509016),(8, 2, -110317373561718),(7, 3, -98705914388595),(6, 1, -55162319286168),(5, 3, -107003774277027),(4, 1, -55162319286168),(3, 2, -65811207936348),(2, 1, -32908025638380),(1, 1, -55164740956374),(0, 1, -55165951791477)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,75,[]⟩]
def batchB001 : List Choice := [⟨3,56,[]⟩]
def batchB002 : List Choice := [⟨5,133,[]⟩]
def batchB003 : List Choice := [⟨7,33,[]⟩]
def batchB004 : List Choice := [⟨9,75,[]⟩,⟨11,13,[]⟩]
def batchB006 : List Choice := [⟨13,24,[]⟩,⟨15,8,[]⟩,⟨23,17,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 17, 47251907422054334527750289927624589970110916511954453836201549259569643859875510380512992319645571525896069665082812274024632336444096650605119339270897578728824031645657392215374087597122046103278155424747942262797816962088519176493418315205970319374929382083285205882594540841508604711218087944836751115771927261235539410931226592046827446712179533019635602709874463528675307144742680058173431029479522657916319251631240696212913062040872395298871305684664956354619853582203087458019360756525658955732526196081898761555548071660762327043215780756992820774052918474815582548673248458483601295053997717542053086466070)] 7 7010880045466400077829)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 15, 1294639051287906575017724096668350535437978574900999249549647099901096872046600621290187250154537407847192247819130556351766500443343570940887793744314388120399893037086484668655141288034597833469928052788880939081766772265222388153673228342989101429034003552223787795309423184826814541025318004586612372709512485185255314021422483908463631172607330892916065573077790968207472050838053601712733152413974383322787454841635536329017365985223442606530746537347415957596124972741987727294276679899068906776818047938376864461126360666243947945200053621760022)] 2 194591),(Sparse.frame 127 [(36028797018963968, 17, 47251907422054334527750289927624589970110916511954453836201549259569643859875510380512992319645571525896069665082812274024632336444096650605119339270897578728824031645657392215374087597122046103278155424747942262797816962088519176493418315205970319374929382083285205882594540841508604711218087944836751115771927261235539410931226592046827446712179533019635602709874463528675307144742680058173431029479522657916319251631240696212913062040872395298871305684664956354619853582203087458019360756525658955732526196081898761555548071660762327043215780756992820774052918474815582548673248458483601295053997717542053086466070)] 5 1671524058691597)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 133 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 37 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R06275

namespace NOTTKernel.R06275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06275
