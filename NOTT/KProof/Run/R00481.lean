import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,18],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003977546139,[],[[218494430187700000,0,1,2],[273218721847200000,0,2,3],[452631656114000000,0,3,4],[25476109136400000,0,4,5],[850590060700000,4,3,4],[14664246327000000000,25,6,20,157],[5682208770000000,1,0],[5682208770000000,1,1],[5682208770000000,1,2],[5682208770000000,1,3],[5682208770000000,1,4],[5682208770000000,1,5],[5682208770000000,1,6]]⟩
def wire : List Int := (([7,4,-5556590786884,28,0,0,0,297262472677,0,0,1,1,1,297313481365,0,1,0,-51008688,2,1,1,297313481365,0,1,0,-51008688,3,2,1,297364490053,0,2,2,-102017376,1,-102017376,5,2,1,296745260488,0,1,1,2186080743631,7,3,1,296796269176] ++ ([0,2,5,-153026064,3,1704662631,9,2,1,287620130317,0,1,1,2751573920568,11,3,1,287671139005,0,2,9,-153026064,3,2761267271616,13,3,1,287051909440,0,2,9,2186648964508,5,29080053144,15,4,1,287102918128,0,3,13,-204034752,11,2272883508,7,38773404192,18,2] ++ [1,304631931531,0,1,2,4511679660808,19,3,1,304682940219,0,2,18,-153026064,3,4504361210642,23,4,1,304114719342,0,2,19,2272883508,7,4497042760476,27,4,1,294989589171,0,2,19,2770960622664,11,-29273800664,31,5,1,294421368294,0,3,27,2841104385,23,48466755240,15,-36592250830])) ++ ([37,3,1,296177039611,0,1,5,256465753995,39,4,1,296228048299,0,2,37,-204034752,7,257033974872,45,4,1,286483688563,0,2,37,38773404192,13,257033974872,47,5,1,286534697251,0,3,45,-255043440,39,48466755240,15,257602195749,55,5,1,303546498465,0,2,39,4489724310310] ++ ([23,2841104385,63,6,1,293853147417,0,3,55,58160106288,47,-43910700996,31,3409325262,82,3,1,10778784114,0,1,18,881559442251,83,4,1,10829792802,0,2,82,-204034752,19,1175412589668,87,5,1,10261571925,0,2,83,2841104385,23,1469265737085,91,5,1,1136441754,0,2] ++ [83,2780653973712,27,1469265737085,95,6,1,568220877,0,3,91,3409325262,87,58160106288,31,1763118884502,119,6,1,9693351048,0,2,87,3409325262,55,1763118884502,127,7,1,0,0,3,119,67853457336,95,3977546139,63,2056972031919])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,82,83,87,91,95,119,127],28,127,-5556590786884,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,297262472677,0,1770829220570,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,82,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨1,297313481365,0,1770880229258,[(0, -51008688)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127]⟩] [⟨2,297313481365,0,1770880229258,[(0, -51008688)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119,127]⟩])) (HAppend.hAppend [⟨3,297364490053,0,1770982246634,[(2, -102017376),(1, -102017376)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,296745260488,0,1759380198203,[(1, 2186080743631)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,296796269176,0,1769277584003,[(5, -153026064),(3, 1704662631)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,287620130317,0,1447225781758,[(1, 2751573920568)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,287671139005,0,1447378807822,[(9, -153026064),(3, 2761267271616)],[11,15,27,31,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,287051909440,0,1730300145059,[(9, 2186648964508),(5, 29080053144)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,287102918128,0,1730504179811,[(13, -204034752),(11, 2272883508),(7, 38773404192)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,304631931531,0,946334164311,[(2, 4511679660808)],[18,19,23,27,31,55,63,82,83,87,91,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,304682940219,0,1240391346480,[(18, -153026064),(3, 4504361210642)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,304114719342,0,1531403389512,[(19, 2272883508),(7, 4497042760476)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,294989589171,0,1476652608486,[(19, 2770960622664),(11, -29273800664)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,294421368294,0,1767096430641,[(27, 2841104385),(23, 48466755240),(15, -36592250830)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨15,296177039611,0,2051579691675,[(5, 256465753995)],[37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,296228048299,0,2061528086163,[(37, -204034752),(7, 257033974872)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,286483688563,0,2012806287483,[(37, 38773404192),(13, 257033974872)],[45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,286534697251,0,2013061330923,[(45, -255043440),(39, 48466755240),(15, 257602195749)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨19,303546498465,0,1830972341838,[(39, 4489724310310),(23, 2841104385)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,293853147417,0,2056972031919,[(55, 58160106288),(47, -43910700996),(31, 3409325262)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 18 (default : Site)) (HAppend.hAppend [⟨21,10778784114,0,64774722060,[(18, 881559442251)],[82,83,87,91,95,119,127]⟩] [⟨22,10829792802,0,64978756812,[(82, -204034752),(19, 1175412589668)],[83,87,91,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,10261571925,0,62137652427,[(83, 2841104385),(23, 1469265737085)],[87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1136441754,0,7386871401,[(83, 2780653973712),(27, 1469265737085)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,568220877,0,3977546139,[(91, 3409325262),(87, 58160106288),(31, 1763118884502)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,9693351048,0,67853457336,[(87, 3409325262),(55, 1763118884502)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 67853457336),(95, 3977546139),(63, 2056972031919)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,82,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(27, 105, 52185932935354),(26, 20, 19591494070564),(25, 40, 23462276797990),(24, 10, 16829967110485),(23, 10, 4906983704222),(22, 4, 212750676299),(21, 1, -163402692513),(20, 45, -84947750361835),(19, 10, -2980771731298),(18, 15, -47805359661460),(17, 3, -6521153853303),(16, 4, -16823989786721),(15, 1, -3114095297946),(14, 20, -34152746022257),(13, 6, -3320993883172),(12, 6, -4132725812127),(11, 3, -3149880365440),(10, 1, -1044962134764),(9, 8, -26714135478068),(8, 2, -3959899909293),(7, 3, -8396173983732),(6, 1, -2805067875004),(5, 3, -14480792378639),(4, 1, -3370561051941),(3, 2, -11113487625896),(2, 1, -5556641795572),(1, 1, -5556641795572),(0, 1, -5556590786884)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,79,[]⟩]
def batchB001 : List Choice := [⟨2,61,[]⟩]
def batchB002 : List Choice := [⟨3,34,[]⟩,⟨5,28,[15,21]⟩,⟨7,13,[6]⟩,⟨9,11,[]⟩,⟨11,3,[]⟩]
def batchB007 : List Choice := [⟨13,13,[1,7]⟩,⟨15,6,[1]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩,⟨39,4,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨82,3,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB007))
end NOTTKernel.R00481

namespace NOTTKernel.R00481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,18],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00481
