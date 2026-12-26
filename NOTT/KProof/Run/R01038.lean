import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042224999000,[],[[5000000000000000,12,4,6],[250000000000000000000,25,7,20,173],[52781248750000000,1,0],[52781248750000000,1,1],[52781248750000000,1,2],[52781248750000000,1,3],[52781248750000000,1,4],[52781248750000000,1,5],[52781248750000000,1,6],[52781248750000000,1,7]]⟩
def wire : List Int := (([8,4,-36674438504183,24,0,0,0,5042224999000,0,0,1,1,1,5036946874125,0,1,0,5278124875,2,1,1,5036946874125,0,1,0,5278124875,3,2,1,5031668749250,0,2,2,10556249750,1,10556249750,5,2,1,5031668749250,0,1,1,10556249750,7,3,1,5026390624375] ++ [0,2,5,15834374625,3,15834374625,9,2,1,5031668749250,0,1,1,10556249750,11,3,1,5026390624375,0,2,9,15834374625,3,15834374625,13,3,1,5026390624375,0,2,9,15834374625,5,15834374625,15,4,1,5021112499500,0,3,13,21112499500,11,21112499500,7,21112499500,23,4]) ++ ([1,21112499500,0,1,7,20021112499500,31,5,1,15834374625,0,2,23,26390624375,15,25026390624375,39,4,1,5021112499500,0,1,7,21112499500,47,5,1,5015834374625,0,2,39,26390624375,15,26390624375,55,5,1,15834374625,0,2,39,25026390624375,23,26390624375,63,6,1,10556249750] ++ ([0,3,55,31668749250,47,30031668749250,31,31668749250,73,3,1,10026390624375,0,1,9,-14984165625375,75,4,1,10021112499500,0,2,73,21112499500,11,-19978887500500,77,4,1,10021112499500,0,2,73,21112499500,13,-19978887500500,79,5,1,10015834374625,0,3,77,26390624375,75,26390624375,15,-24973609375625] ++ [95,6,1,5010556249750,0,2,79,30031668749250,31,-29968331250750,111,6,1,10010556249750,0,2,79,31668749250,47,-29968331250750,127,7,1,5005278124875,0,3,111,35036946874125,95,36946874125,63,-34963053125875,255,8,1,0,0,1,127,40042224999000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,255],24,255,-36674438504183,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5042224999000,0,25190012495500,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,255]⟩] [⟨1,5036946874125,0,25184734370625,[(0, 5278124875)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,5036946874125,0,25184734370625,[(0, 5278124875)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,5031668749250,0,25174178120875,[(2, 10556249750),(1, 10556249750)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5031668749250,0,25174178120875,[(1, 10556249750)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5026390624375,0,25158343746250,[(5, 15834374625),(3, 15834374625)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5031668749250,0,30174178120875,[(1, 10556249750)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5026390624375,0,30158343746250,[(9, 15834374625),(3, 15834374625)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,5026390624375,0,30158343746250,[(9, 15834374625),(5, 15834374625)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5021112499500,0,30137231246750,[(13, 21112499500),(11, 21112499500),(7, 21112499500)],[15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,21112499500,0,5137231246750,[(7, 20021112499500)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,15834374625,0,5110840622375,[(23, 26390624375),(15, 25026390624375)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5021112499500,0,30137231246750,[(7, 21112499500)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5015834374625,0,35110840622375,[(39, 26390624375),(15, 26390624375)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,15834374625,0,5110840622375,[(39, 25026390624375),(23, 26390624375)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,10556249750,0,5079171873125,[(55, 31668749250),(47, 30031668749250),(31, 31668749250)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨16,10026390624375,0,70158343746250,[(9, -14984165625375)],[73,75,77,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,10021112499500,0,70137231246750,[(73, 21112499500),(11, -19978887500500)],[75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10021112499500,0,70137231246750,[(73, 21112499500),(13, -19978887500500)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,10015834374625,0,70110840622375,[(77, 26390624375),(75, 26390624375),(15, -24973609375625)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5010556249750,0,40079171873125,[(79, 30031668749250),(31, -29968331250750)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,10010556249750,0,75079171873125,[(79, 31668749250),(47, -29968331250750)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,5005278124875,0,40042224999000,[(111, 35036946874125),(95, 36946874125),(63, -34963053125875)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 40042224999000)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(23, 80, 326245919305360),(22, 80, -2877132080614640),(21, 26, -1610653544927008),(20, 26, -900653544927008),(19, 15, -878928999465870),(18, 3, -164864971766299),(17, 4, -221486629021732),(16, 1, -51642769754933),(15, 28, -298780740690624),(14, 6, -84571599786348),(13, 11, -402547932941638),(12, 3, -109864971766299),(11, 11, -142547932941638),(10, 3, -49864971766299),(9, 8, -292973258043464),(8, 2, -73285539509866),(7, 3, -109928309264799),(6, 1, -36658604129558),(5, 3, -109928309264799),(4, 1, -36658604129558),(3, 2, -73317208259116),(2, 1, -36669160379308),(1, 1, -36669160379308),(0, 1, -36674438504183)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,104,[]⟩]
def batchB001 : List Choice := [⟨2,82,[]⟩]
def batchB002 : List Choice := [⟨3,63,[]⟩]
def batchB003 : List Choice := [⟨5,63,[]⟩]
def batchB004 : List Choice := [⟨7,46,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 22, 3857964925528302427744102793919527879050229908781657746083246535235113419231290176948165485261510782304893959583053630248671510688144510710501612321254145512787026421543334467442926301435224667164711851249302461201697706504730667694135919986875611316652930562333954897313452516952470807004678381337272826753153727710514990918776231547073155335689070434252451147600422517711948409291214179751388641251760481979462274923436930826643244829900573897511751682840612828911868680864361785176393522017357491875126323153904063592664773424193129757198805840510965149830345708803376410654577565784093819041934189472858525805552150093250566071904492100650443219668142370951581074740809701696809088369691574310145112487519862708924552805350208393137493317790795640024476122951152278417113621499287534351822536727)] 14 702773047234681208663755976564603548229179393)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 5, 6069205883741171086228001277037980287013764451975472533115902393978509277149076374466144307733619304398485241065773821816513177751746727454455444105250740822473748309449083953175)] 2 129055),(Sparse.frame 127 [(36028797018963968, 22, 3857964925528302427744102793919527879050229908781657746083246535235113419231290176948165485261510782304893959583053630248671510688144510710501612321254145512787026421543334467442926301435224667164711851249302461201697706504730667694135919986875611316652930562333954897313452516952470807004678381337272826753153727710514990918776231547073155335689070434252451147600422517711948409291214179751388641251760481979462274923436930826643244829900573897511751682840612828911868680864361785176393522017357491875126323153904063592664773424193129757198805840510965149830345708803376410654577565784093819041934189472858525805552150093250566071904492100650443219668142370951581074740809701696809088369691574310145112487519862708924552805350208393137493317790795640024476122951152278417113621499287534351822536727)] 4 541396662311)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB009)))
end NOTTKernel.R01038

namespace NOTTKernel.R01038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01038
