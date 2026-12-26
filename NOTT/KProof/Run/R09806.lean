import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,7,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000828147333,[],[[320534454145500000,0,1,2],[285941552347900000,0,3,4],[236254137833400000,0,4,5],[135706927566000000,0,5,6],[863974950210000000,1,5],[1294683995740000000,1,6],[1183067620000000,1,0],[1183067620000000,1,1],[1183067620000000,1,2],[1183067620000000,1,3],[1183067620000000,1,4]]⟩
def wire : List Int := (([7,7,-4985864990112,19,0,0,0,216457428405,0,0,1,1,0,216339121643,0,1,0,118306762,2,1,0,216339121643,0,1,0,118306762,3,2,1,216220814881,0,2,2,236613524,1,236613524,5,2,1,216220814881,0,1,1,3205581154979,7,3,1,216102508119] ++ [0,2,5,354920286,3,354920286,13,3,1,216102508119,0,1,5,354920286,15,4,1,215984201357,0,2,13,473227048,7,473227048,19,3,1,216102508119,0,1,3,2859770443765,23,4,1,215984201357,0,2,19,473227048,7,2859888750527,31,5,1,215865894595,0,2]) ++ ([23,591533810,15,591533810,39,4,1,129705013098,0,1,7,2708131358418,47,5,1,129586706336,0,2,39,591533810,15,2794528853439,55,5,1,129586706336,0,2,39,2860007057289,23,431987475105,63,6,1,129468399574,0,3,55,709840572,47,709840572,31,518384970126,79,5,1,86515801783] ++ [0,1,15,2004411273530,95,6,1,86397495021,0,2,79,709840572,31,2133879673104,111,6,1,118306762,0,2,79,2880926348460,47,776810397444,127,7,1,0,0,3,111,828147334,95,604782465147,63,906278797018]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,79,95,111,127],19,127,-4985864990112,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,216457428405,0,1426438368574,[],[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,79,95,111,127]⟩] [⟨1,216339121643,0,1426320061812,[(0, 118306762)],[1,3,5,7,13,15,19,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,216339121643,0,1426320061812,[(0, 118306762)],[2,3,7,15,19,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,216220814881,0,1426083448288,[(2, 236613524),(1, 236613524)],[3,7,15,19,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,216220814881,0,1426083448288,[(1, 3205581154979)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,216102508119,0,1425728528002,[(5, 354920286),(3, 354920286)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,216102508119,0,1425728528002,[(5, 354920286)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,215984201357,0,1425255300954,[(13, 473227048),(7, 473227048)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,216102508119,0,1339449339743,[(3, 2859770443765)],[19,23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,215984201357,0,1338976112695,[(19, 473227048),(7, 2859888750527)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,215865894595,0,1424663767144,[(23, 591533810),(15, 591533810)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,129705013098,0,778230078588,[(7, 2708131358418)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,129586706336,0,777638544778,[(39, 591533810),(15, 2794528853439)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,129586706336,0,906988637590,[(39, 2860007057289),(23, 431987475105)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,129468399574,0,906278797018,[(55, 709840572),(47, 709840572),(31, 518384970126)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,86515801783,0,605492305719,[(15, 2004411273530)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,86397495021,0,604782465147,[(79, 709840572),(31, 2133879673104)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,118306762,0,828147334,[(79, 2880926348460),(47, 776810397444)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 828147334),(95, 604782465147),(63, 906278797018)],[127]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,39,47,55,63,79,95,111]⟩
def initial : Sparse.Cells := [(18, 48, 5304521607576),(17, 11, 5477109239227),(16, 13, -7246339349092),(15, 4, -5510393512938),(14, 24, -22548221078576),(13, 8, -306755738129),(12, 7, -5973875423783),(11, 3, -3625726831911),(10, 9, -20943702256378),(9, 5, -7420987453610),(8, 2, -4251479252122),(7, 4, -13528038607058),(6, 1, -1779810608085),(5, 3, -11750120907165),(4, 1, -1780165528371),(3, 2, -9971020139652),(2, 1, -4985746683350),(1, 1, -4985746683350),(0, 1, -4985864990112)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,36,39,41,42,44,57,60,62,63,65,75,76,81,82,85,87,89,90,91,94]
def hB000P00000_2 : List Nat := [109,112,114,115,119,126,131,132,138,141,142,145,147,151,152,153]
def batchB000 : List Choice := [⟨3,157,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,19,[]⟩,⟨7,20,[18,19]⟩,⟨13,16,[8,10]⟩,⟨15,16,[7,9,12,14]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨79,7,[1,5]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 594302239861515635168531558052459242155125365402926631932038004448054839206308273073546356973381710152075982165830540783899220438350233354248524489070577206344654773296152652782227219227617065847041429340245919118655769865670394821677797068737989436658865528699647389771815906057969355193756136304525497202545534612451831805555478957257680925055911361441076072287472539153245440119682111473903276134496542475662955534773376260176585579668860585410578)] 11 102587810978750893063212164746065923)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 12, 179934420127957183286560431519799421064726800518139803401560900054124102519275165104256575195585185100329178717881161246120408814839003384451241410266392245862153366925545242781734071240393855311436833237858929016413796905963426694457465826909640356377437005719039105958440469433693323682674052196249707342207034278078336361548257392734326968719924062923281901978831646076006144914530564306530467858)] 4 678734903311),(Sparse.frame 126 [(562949953421312, 12, 388279934043801573619075804896837260461793650417664613444115065111455454274563017926016131015225196126806185990606405210248747889710272757185708035025100933519868040806111437010683559802117255786610160114737337114275864140400335481876904902641855143277392733942766905891230311638256418237021079201524420241095106325360611761367039915033900525486163753891932974343304045642399329702877806706706)] 6 2847102132379760655),(Sparse.frame 127 [(281474976710656, 14, 594302239861515635168531558052459242155125365402926631932038004448054839206308273073546356973381710152075982165830540783899220438350233354248524489070577206344654773296152652782227219227617065847041429340245919118655769865670394821677797068737989436658865528699647389771815906057969355193756136304525497202545534612451831805555478957257680925055911361441076072287472539153245440119682111473903276134496542475662955534773376260176585579668860585410578)] 9 24458840126693461671641389071)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 157 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 61 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R09806

namespace NOTTKernel.R09806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,7,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09806
