import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,111],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064430187680,[],[[5000000000000000,12,4,6],[250000000000000000000,25,7,20,173],[80537734600000000,1,0],[80537734600000000,1,1],[80537734600000000,1,2],[80537734600000000,1,3],[80537734600000000,1,4],[80537734600000000,1,5],[80537734600000000,1,6],[80537734600000000,1,7]]⟩
def wire : List Int := (([8,4,-36804560909870,25,0,0,0,5064430187680,0,0,1,1,1,5056376414220,0,1,0,8053773460,2,1,1,5056376414220,0,1,0,8053773460,3,2,1,5048322640760,0,2,2,16107546920,1,16107546920,5,2,1,5048322640760,0,1,1,16107546920,7,3,1,5040268867300] ++ ([0,2,5,24161320380,3,24161320380,9,2,1,5048322640760,0,1,1,16107546920,11,3,1,5040268867300,0,2,9,24161320380,3,24161320380,13,3,1,5040268867300,0,2,9,24161320380,5,24161320380,15,4,1,5032215093840,0,3,13,32215093840,11,32215093840,7,32215093840,23,4] ++ [1,32215093840,0,1,7,20032215093840,31,5,1,24161320380,0,2,23,40268867300,15,25040268867300,39,4,1,5032215093840,0,1,7,32215093840,47,5,1,5024161320380,0,2,39,40268867300,15,40268867300,55,5,1,24161320380,0,2,39,25040268867300,23,40268867300,63,6,1,16107546920])) ++ ([0,3,55,48322640760,47,30048322640760,31,48322640760,73,3,1,10040268867300,0,1,9,-14975838679620,75,4,1,10032215093840,0,2,73,32215093840,11,-19967784906160,77,4,1,10032215093840,0,2,73,32215093840,13,-19967784906160,79,5,1,10024161320380,0,3,77,40268867300,75,40268867300,15,-24959731132700] ++ ([95,6,1,5016107546920,0,2,79,30048322640760,31,-29951677359240,111,6,1,10016107546920,0,2,79,48322640760,47,-29951677359240,127,7,1,5008053773460,0,3,111,35056376414220,95,56376414220,63,-34943623585780,239,7,1,5008053773460,0,1,111,35056376414220,255,8,1,0,0,2,239,40064430187680] ++ [127,40064430187680])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239,255],25,255,-36804560909870,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5064430187680,0,25289935844560,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239,255]⟩] [⟨1,5056376414220,0,25281882071100,[(0, 8053773460)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5056376414220,0,25281882071100,[(0, 8053773460)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5048322640760,0,25265774524180,[(2, 16107546920),(1, 16107546920)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5048322640760,0,25265774524180,[(1, 16107546920)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5040268867300,0,25241613203800,[(5, 24161320380),(3, 24161320380)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5048322640760,0,30265774524180,[(1, 16107546920)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5040268867300,0,30241613203800,[(9, 24161320380),(3, 24161320380)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5040268867300,0,30241613203800,[(9, 24161320380),(5, 24161320380)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5032215093840,0,30209398109960,[(13, 32215093840),(11, 32215093840),(7, 32215093840)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,32215093840,0,5209398109960,[(7, 20032215093840)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,24161320380,0,5169129242660,[(23, 40268867300),(15, 25040268867300)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5032215093840,0,30209398109960,[(7, 32215093840)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5024161320380,0,35169129242660,[(39, 40268867300),(15, 40268867300)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,24161320380,0,5169129242660,[(39, 25040268867300),(23, 40268867300)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,16107546920,0,5120806601900,[(55, 48322640760),(47, 30048322640760),(31, 48322640760)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,10040268867300,0,70241613203800,[(9, -14975838679620)],[73,75,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,10032215093840,0,70209398109960,[(73, 32215093840),(11, -19967784906160)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,10032215093840,0,70209398109960,[(73, 32215093840),(13, -19967784906160)],[77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,10024161320380,0,70169129242660,[(77, 40268867300),(75, 40268867300),(15, -24959731132700)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5016107546920,0,40120806601900,[(79, 30048322640760),(31, -29951677359240)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,10016107546920,0,75120806601900,[(79, 48322640760),(47, -29951677359240)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5008053773460,0,40064430187680,[(111, 35056376414220),(95, 56376414220),(63, -34943623585780)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,5008053773460,0,40064430187680,[(111, 35056376414220)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 40064430187680),(127, 40064430187680)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(24, 106, 664449743077140),(23, 26, -701055436577740),(22, 80, -2881324420239200),(21, 26, -1612521223347460),(20, 26, -902521223347460),(19, 15, -880256314619550),(18, 3, -165172069525810),(17, 4, -221896092701080),(16, 1, -51756238269110),(15, 28, -300792086681880),(14, 6, -85102525847820),(13, 11, -403521297387670),(12, 3, -110172069525810),(11, 11, -143521297387670),(10, 3, -50172069525810),(9, 8, -293792185402160),(8, 2, -73512476538220),(7, 3, -110268714807330),(6, 1, -36780399589490),(5, 3, -110268714807330),(4, 1, -36780399589490),(3, 2, -73560799178980),(2, 1, -36796507136410),(1, 1, -36796507136410),(0, 1, -36804560909870)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,104,[]⟩]
def batchB001 : List Choice := [⟨2,82,[]⟩]
def batchB002 : List Choice := [⟨3,62,[]⟩]
def batchB003 : List Choice := [⟨5,63,[]⟩]
def batchB004 : List Choice := [⟨7,46,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 23, 10291220371286607617618577500325357391206497554117117033984484347226417981050337165160561098081339047969143965862024014748086684429781411931559800467022835691603176542080851097852897850156970224418197379679616773443021692458921511180754405134526094745450216130984826444815139551038909185563854955597512876227140597535170868342617168027065072910297728349928961919516781277107665233992761920340208295649494701324612228873620925538913051922616101076825048755272944594411480424871253090448641002615889097743685534435577084933995262497256513117937187922056221099350131877435007120861639970420229096095320430270020496300522340976851880564383749845418159377650590875362337108415484672321704734868479760283762981201337593354739719150824558849873448308757296994532836075777141914356565819301674281422182904806666678346917952378835583319827243032)] 14 702773047234681208663755976564603548229179393)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 5, 9260866392394797063906610999584026397207703306044428971140864237006871307647109920359886994792067179846914706194965658024497423889400423621126050373063544853280780484599464304664)] 2 129055),(Sparse.frame 127 [(36028797018963968, 23, 10291220371286607617618577500325357391206497554117117033984484347226417981050337165160561098081339047969143965862024014748086684429781411931559800467022835691603176542080851097852897850156970224418197379679616773443021692458921511180754405134526094745450216130984826444815139551038909185563854955597512876227140597535170868342617168027065072910297728349928961919516781277107665233992761920340208295649494701324612228873620925538913051922616101076825048755272944594411480424871253090448641002615889097743685534435577084933995262497256513117937187922056221099350131877435007120861639970420229096095320430270020496300522340976851880564383749845418159377650590875362337108415484672321704734868479760283762981201337593354739719150824558849873448308757296994532836075777141914356565819301674281422182904806666678346917952378835583319827243032)] 4 541396662311)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB009)))
end NOTTKernel.R01037

namespace NOTTKernel.R01037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,111],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01037
