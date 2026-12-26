import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,5],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022383420129,[],[[416641863788000000,4,1,2],[22003613764890000000,1,5],[16671627242410000,7,6,7],[183855975656200000,6,7],[130295432345000000,21],[27979275160000000,1,0],[27979275160000000,1,1],[27979275160000000,1,2],[27979275160000000,1,3],[27979275160000000,1,4],[27979275160000000,1,6],[27979275160000000,1,7]]⟩
def wire : List Int := ((([8,6,-32570903570891,36,0,0,0,4622412767188,0,0,1,1,0,4792634684165,0,1,0,-170221916977,2,1,1,19585492610,0,1,0,4602827274578,3,2,1,189807409587,0,2,2,-340443833954,1,9205654549156,5,2,1,9238299470163,0,1,1,-8891329571996,7,3,1,4635472195585] ++ [0,2,5,13808481823734,3,-13336994357994,9,2,1,4789836756649,0,1,1,5595855032,11,3,1,187009482071,0,2,9,13808481823734,3,8393782548,13,3,1,9235501542647,0,2,9,-13336994357994,5,8393782548,15,4,1,4632674268069,0,3,13,18411309098312,11,-17782659143992,7,11191710064,21,3]) ++ ([1,9235501542647,0,1,5,8393782548,23,4,1,4632674268069,0,2,21,18411309098312,7,11191710064,29,4,1,9232703615131,0,2,21,11191710064,13,11191710064,31,5,1,4629876340553,0,3,29,23014136372890,23,13989637580,15,13989637580,47,5,1,2432312891580,0,1,15,11001806882445,63,6] ++ [1,2429514964064,0,2,47,16787565096,31,13202168258934,85,4,1,7151167595780,0,1,21,8337335787468,87,5,1,2548340321202,0,2,85,23014136372890,23,10421669734335,93,5,1,7148369668264,0,2,85,13989637580,29,10421669734335,95,6,1,2545542393686,0,3,93,27616963647468,87,16787565096,31,12506003681202])) ++ (([127,7,1,345181017197,0,2,95,15402529635423,63,14590337628069,133,3,1,8893118452966,0,1,5,1035543051591,135,4,1,4290291178388,0,2,133,18411309098312,7,1380724068788,141,4,1,8890320525450,0,2,133,11191710064,13,1380724068788,143,5,1,4287493250872,0,3,141,23014136372890,135,13989637580] ++ [15,1725905085985,149,4,1,8890320525450,0,2,133,11191710064,21,1380724068788,151,5,1,4287493250872,0,3,149,23014136372890,135,13989637580,23,1725905085985,157,5,1,8887522597934,0,3,149,13989637580,141,13989637580,29,1725905085985,159,6,1,4284695323356,0,4,157,27616963647468,151,16787565096,143,16787565096]) ++ ([31,2071086103182,175,6,1,2087131874383,0,2,143,13202168258934,47,2071086103182,191,7,1,2084333946867,0,3,175,19585492612,159,15402529635423,63,2416267120379,213,5,1,6805986578583,0,2,149,10421669734335,85,1725905085985,215,6,1,2203159304005,0,3,213,27616963647468,151,12506003681202,87,2071086103182,221,6] ++ [1,6803188651067,0,3,213,16787565096,157,12506003681202,93,2071086103182,223,7,1,2200361376489,0,4,221,32219790922046,215,19585492612,159,14590337628069,95,2416267120379,255,8,1,0,0,3,223,17602891011912,191,16674671574936,127,2761448137576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,133,135,141,143,149,151,157,159,175,191,213,215,221,223,255],36,255,-32570903570891,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4622412767188,0,14858498292366,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,133,135,141,143,149,151,157,159,175,191,213,215,221,223,255]⟩] [⟨1,4792634684165,0,19801769400898,[(0, -170221916977)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,133,135,141,143,149,151,157,159,175,191,213,215,221,223,255]⟩]) (HAppend.hAppend [⟨2,19585492610,0,10255671017788,[(0, 4602827274578)],[2,3,7,11,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] [⟨3,189807409587,0,10596114851742,[(2, -340443833954),(1, 9205654549156)],[3,7,11,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,9238299470163,0,42190053746984,[(1, -8891329571996)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,133,135,141,143,149,151,157,159,175,191,213,215,221,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4635472195585,0,28381571923250,[(5, 13808481823734),(3, -13336994357994)],[7,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4789836756649,0,24396202892928,[(1, 5595855032)],[9,11,13,15,29,31,47,63,93,95,127,141,143,157,159,175,191,221,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,187009482071,0,10587721069194,[(9, 13808481823734),(3, 8393782548)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,9235501542647,0,46781689311498,[(9, -13336994357994),(5, 8393782548)],[13,15,29,31,47,63,93,95,127,141,143,157,159,175,191,221,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4632674268069,0,28370380213186,[(13, 18411309098312),(11, -17782659143992),(7, 11191710064)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,9235501542647,0,47013744170742,[(5, 8393782548)],[21,23,29,31,63,85,87,93,95,127,149,151,157,159,191,213,215,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,4632674268069,0,28602435072430,[(21, 18411309098312),(7, 11191710064)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9232703615131,0,53568090397469,[(21, 11191710064),(13, 11191710064)],[29,31,63,93,95,127,157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,4629876340553,0,30553954024579,[(29, 23014136372890),(23, 13989637580),(15, 13989637580)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2432312891580,0,17368573330741,[(15, 11001806882445)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2429514964064,0,17351785765645,[(47, 16787565096),(31, 13202168258934)],[63,127,191,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,7151167595780,0,41194901710985,[(21, 8337335787468)],[85,87,93,95,127,213,215,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,2548340321202,0,18180765338095,[(85, 23014136372890),(23, 10421669734335)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,7148369668264,0,45780941420467,[(85, 13989637580),(29, 10421669734335)],[93,95,127,221,223,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2545542393686,0,18163977772999,[(93, 27616963647468),(87, 16787565096),(31, 12506003681202)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,345181017197,0,2761448137576,[(95, 15402529635423),(63, 14590337628069)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,8893118452966,0,48321724062374,[(5, 1035543051591)],[133,135,141,143,149,151,157,159,175,191,213,215,221,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,4290291178388,0,29910414964062,[(133, 18411309098312),(7, 1380724068788)],[135,143,151,159,175,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨23,8890320525450,0,52910561699372,[(133, 11191710064),(13, 1380724068788)],[141,143,157,159,175,191,221,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,4287493250872,0,29896425326482,[(141, 23014136372890),(135, 13989637580),(15, 1725905085985)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨25,8890320525450,0,53142616558616,[(133, 11191710064),(21, 1380724068788)],[149,151,157,159,191,213,215,221,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨26,4287493250872,0,30128480185726,[(149, 23014136372890),(135, 13989637580),(23, 1725905085985)],[151,159,191,215,223,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,8887522597934,0,59694164857827,[(149, 13989637580),(141, 13989637580),(29, 1725905085985)],[157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨28,4284695323356,0,32077201210359,[(157, 27616963647468),(151, 16787565096),(143, 16787565096),(31, 2071086103182)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,2087131874383,0,16694257067548,[(143, 13202168258934),(47, 2071086103182)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,2084333946867,0,16674671574936,[(175, 19585492612),(159, 15402529635423),(63, 2416267120379)],[191,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,6805986578583,0,45239440151992,[(149, 10421669734335),(85, 1725905085985)],[213,215,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨32,2203159304005,0,17622476504524,[(213, 27616963647468),(151, 12506003681202),(87, 2071086103182)],[215,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,6803188651067,0,49822681933958,[(213, 16787565096),(157, 12506003681202),(93, 2071086103182)],[221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨34,2200361376489,0,17602891011912,[(221, 32219790922046),(215, 19585492612),(159, 14590337628069),(95, 2416267120379)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,0,0,0,[(223, 17602891011912),(191, 16674671574936),(127, 2761448137576)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,133,135,141,143,149,151,157,159,175,191,213,215,221,223]⟩
def initial : Sparse.Cells := [(35, 246, 869111669595454),(34, 105, -1137032373943971),(33, 15, -444847922853762),(32, 18, -253134940082423),(31, 3, -91546538441930),(30, 94, -1376476914147528),(29, 23, -426954112442353),(28, 48, -1278883049638285),(27, 8, -330389322904931),(26, 10, -281747719661300),(25, 2, -80829057506737),(24, 15, -448285206503991),(23, 3, -125520857428779),(22, 4, -124385383724694),(21, 1, -40596912008273),(20, 47, -162889789073863),(19, 24, -402142481103615),(18, 4, -131294798064533),(17, 5, -98107040249527),(16, 1, -33286725489848),(15, 23, -465985784665987),(14, 8, -193270118647828),(13, 15, -470882490422937),(12, 3, -129287071415270),(11, 4, -129521130069909),(10, 1, -41624061277316),(9, 8, -281284573707388),(8, 2, -87696585268146),(7, 3, -70754251312985),(6, 1, -32735529632836),(5, 3, -106341953021097),(4, 1, -41632455059864),(3, 2, -51843991068979),(2, 1, -27968076296313),(1, 1, -32741125487868),(0, 1, -32570903570891)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[1,32,57,60,61,67,68,69]⟩]
def batchB001 : List Choice := [⟨3,23,[19]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨9,5,[]⟩,⟨11,7,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,6,[3,4]⟩,⟨63,3,[2]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,2,[1]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨157,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨221,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R03585

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03585

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03585

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03585

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03585

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03585

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R03585

namespace NOTTKernel.R03585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,5],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03585
