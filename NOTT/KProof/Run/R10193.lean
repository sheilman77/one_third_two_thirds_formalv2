import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,67],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099999999999,[],[[97309478445700000,0,5,6],[119744126033800000,4,4,5],[39147319776020000,7,5,6],[19698659888010000000,1,7],[1957365988801000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-16646350859433,25,0,0,0,2057365988799,0,0,1,1,0,2044865988799,0,1,0,12500000000,2,1,0,2044865988799,0,1,0,12500000000,3,2,1,4962738610633,0,2,2,-5835745243668,1,-5835745243668,5,2,1,2032365988799,0,1,1,25000000000,7,3,1,5037412334386] ++ ([0,2,5,-9015139036761,3,-224021171259,15,4,1,5112086058139,0,1,7,-298694895012,23,4,1,3740297350296,0,1,7,5188459936360,31,5,1,3814971074049,0,2,23,-373368618765,15,6485574920450,47,5,1,1322114984090,0,1,15,18949855370245,63,6,1,25000000000,0,2,47,7782689904540] ++ [31,22739826444294,67,3,1,4950238610633,0,1,3,1010594784457,71,4,1,5024912334386,0,2,67,-298694895012,7,1023094784457,79,5,1,5099586058139,0,2,71,-373368618765,15,1035594784457,87,5,1,3727797350296,0,2,71,6485574920450,23,1035594784457,95,6,1,3802471074049,0,3,87,-448042342518])) ++ ([79,7782689904540,31,1048094784457,111,6,1,1309614984090,0,2,79,22739826444294,47,75000000000,127,7,1,12500000000,0,3,111,9079804888630,95,26529797518343,63,87500000000,195,4,1,4937738610633,0,1,67,50000000000,199,5,1,5012412334386,0,2,195,-373368618765,71,62500000000,207,6,1,5087086058139] ++ ([0,2,199,-448042342518,79,75000000000,215,6,1,3715297350296,0,2,199,7782689904540,87,75000000000,223,7,1,3789971074049,0,3,215,-522716066271,207,9079804888630,95,87500000000,239,7,1,1297114984090,0,2,207,26529797518343,111,87500000000,255,8,1,0,0,3,239,10376919872720,223,30319768592392] ++ [127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,195,199,207,215,223,239,255],25,255,-16646350859433,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2057365988799,0,17643711343012,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,195,199,207,215,223,239,255]⟩] [⟨1,2044865988799,0,17631211343012,[(0, 12500000000)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,195,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,2044865988799,0,20561583964846,[(0, 12500000000)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,195,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,4962738610633,0,26397329208514,[(2, -5835745243668),(1, -5835745243668)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,195,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2032365988799,0,17606211343012,[(1, 25000000000)],[5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5037412334386,0,26621350379773,[(5, -9015139036761),(3, -224021171259)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5112086058139,0,26920045274785,[(7, -298694895012)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3740297350296,0,22553957825529,[(7, 5188459936360)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3814971074049,0,22927326444294,[(23, -373368618765),(15, 6485574920450)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1322114984090,0,7970189904540,[(15, 18949855370245)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(47, 7782689904540),(31, 22739826444294)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,4950238610633,0,31247567819147,[(3, 1010594784457)],[67,71,79,87,95,111,127,195,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,5024912334386,0,31546262714159,[(67, -298694895012),(7, 1023094784457)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5099586058139,0,31919631332924,[(71, -373368618765),(15, 1035594784457)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3727797350296,0,26181755175825,[(71, 6485574920450),(23, 1035594784457)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3802471074049,0,26629797518343,[(87, -448042342518),(79, 7782689904540),(31, 1048094784457)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1309614984090,0,9179804888630,[(79, 22739826444294),(47, 75000000000)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,12500000000,0,100000000000,[(111, 9079804888630),(95, 26529797518343),(63, 87500000000)],[127,255]⟩] (HAppend.hAppend (List.replicate 67 (default : Site)) [⟨18,4937738610633,0,36085306429780,[(67, 50000000000)],[195,199,207,215,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,5012412334386,0,36458675048545,[(195, -373368618765),(71, 62500000000)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,5087086058139,0,36906717391063,[(199, -448042342518),(79, 75000000000)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3715297350296,0,29797052526121,[(199, 7782689904540),(87, 75000000000)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3789971074049,0,30319768592392,[(215, -522716066271),(207, 9079804888630),(95, 87500000000)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,1297114984090,0,10376919872720,[(207, 26529797518343),(111, 87500000000)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 10376919872720),(223, 30319768592392),(127, 100000000000)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,195,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(24, 120, 1444946256460953),(23, 26, 44500061740465),(22, 52, -797632502352272),(21, 15, -230999261260961),(20, 15, -339370569180558),(19, 7, -154709572393673),(18, 2, -42818002637288),(17, 42, 347450813577656),(16, 11, -15038831854122),(15, 22, -357544004246138),(14, 8, -131368518199068),(13, 8, -182124700389259),(12, 5, -111457332518855),(11, 2, -42918002637288),(10, 9, 35712750499440),(9, 3, -15057743019215),(8, 6, -109016534860729),(7, 3, -55445844635834),(6, 3, -71907309129950),(5, 3, -71011224444914),(4, 1, -16608850859433),(3, 2, -44939192206202),(2, 1, -16633850859433),(1, 1, -16633850859433),(0, 1, -16646350859433)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨195,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10193

namespace NOTTKernel.R10193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10193

namespace NOTTKernel.R10193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10193

namespace NOTTKernel.R10193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10193

namespace NOTTKernel.R10193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10193

namespace NOTTKernel.R10193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10193

namespace NOTTKernel.R10193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,67],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10193
