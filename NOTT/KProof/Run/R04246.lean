import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029919719576,[],[[128354210140900000,4,3,4],[41774308059640000,7,4,5],[3653362516100000000,1,6],[30881579157700000000,1,7],[1093012855141000000000,5,5,7],[37399649470000000,1,0],[37399649470000000,1,1],[37399649470000000,1,2],[37399649470000000,1,3],[37399649470000000,1,4],[37399649470000000,1,5]]⟩
def wire : List Int := (([8,2,-30177545946707,30,0,0,0,3475933957059,0,0,1,1,0,3565635857095,0,1,0,-89701900036,2,1,1,3472193992112,0,1,0,3739964947,3,2,1,5693209174112,0,2,2,-4442030364000,1,-4255146634034,5,2,1,3561895892148,0,1,1,7479929894,7,3,1,5782911074148] ++ ([0,2,5,-6663045546000,3,-269105700108,9,2,1,2184911925757,0,1,1,2761447862676,11,3,1,4312485242774,0,2,9,-6382719951051,3,4142171794014,13,3,1,2181171960810,0,2,9,11219894841,5,4142171794014,15,4,1,4402187142810,0,3,13,-8884060728000,11,-358807600144,7,5522895725352,23,4] ++ [1,1753540112842,0,1,7,16117483845224,31,5,1,372816181504,0,2,23,6903619656690,15,20146854806530,35,3,1,7680874304847,0,1,3,-5962995392205,39,4,1,7770576204883,0,2,35,-358807600144,7,-7950660522940,43,4,1,6300150373509,0,2,35,5522895725352,11,-7950660522940,47,5,1,6389852273545])) ++ (([0,3,43,-448509500180,39,6903619656690,15,-9938325653675,55,5,1,3741205243577,0,2,39,20146854806530,23,-9938325653675,63,6,1,2360481312239,0,3,55,8284343588028,47,24176225767836,31,-11925990784410,71,4,1,5417574822538,0,1,7,1461345006440,79,5,1,4036850891200,0,2,71,6903619656690,15,1826681258050] ++ [87,5,1,1388203861232,0,2,71,20146854806530,23,1826681258050,95,6,1,7479929894,0,3,87,8284343588028,79,24176225767836,31,2192017509660,103,5,1,7405239953273,0,2,71,-9938325653675,39,1826681258050,111,6,1,6024516021935,0,3,103,8284343588028,79,-11925990784410,47,2192017509660,119,6,1,3375868991967]) ++ ([0,3,103,24176225767836,87,-11925990784410,55,2192017509660,127,7,1,1995145060629,0,4,119,9665067519366,111,28205596729142,95,-13913655915145,63,2557353761270,175,6,1,4394707212916,0,1,47,11970870363774,191,7,1,365336251610,0,2,175,28205596729142,63,13966015424403,239,7,1,4029370961306,0,2,175,2557353761270] ++ [111,13966015424403,255,8,1,0,0,3,239,32234967690448,191,2922690012880,127,15961160485032])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255],30,255,-30177545946707,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3475933957059,0,18185282015558,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3565635857095,0,18274983915594,[(0, -89701900036)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,3472193992112,0,22549489517353,[(0, 3739964947)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5693209174112,0,26991519881353,[(2, -4442030364000),(1, -4255146634034)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3561895892148,0,19644487952091,[(1, 7479929894)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5782911074148,0,27260625581461,[(5, -6663045546000),(3, -269105700108)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2184911925757,0,15513536052918,[(1, 2761447862676)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4312485242774,0,24027569285933,[(9, -6382719951051),(3, 4142171794014)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2181171960810,0,15502316158077,[(9, 11219894841),(5, 4142171794014)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4402187142810,0,24386376886077,[(13, -8884060728000),(11, -358807600144),(7, 5522895725352)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1753540112842,0,11143141736237,[(7, 16117483845224)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,372816181504,0,4239522079547,[(23, 6903619656690),(15, 20146854806530)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7680874304847,0,44961096231697,[(3, -5962995392205)],[35,39,43,47,55,63,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7770576204883,0,45319903831841,[(35, -358807600144),(7, -7950660522940)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6300150373509,0,40616421704939,[(35, 5522895725352),(11, -7950660522940)],[43,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6389852273545,0,41064931205119,[(43, -448509500180),(39, 6903619656690),(15, -9938325653675)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3741205243577,0,25173049025311,[(39, 20146854806530),(23, -9938325653675)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2360481312239,0,16888705437283,[(55, 8284343588028),(47, 24176225767836),(31, -11925990784410)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5417574822538,0,30478702964445,[(7, 1461345006440)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4036850891200,0,26223730337723,[(71, 6903619656690),(15, 1826681258050)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1388203861232,0,10331848157915,[(71, 20146854806530),(23, 1826681258050)],[87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,7479929894,0,2047504569887,[(87, 8284343588028),(79, 24176225767836),(31, 2192017509660)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,7405239953273,0,49802453772234,[(71, -9938325653675),(39, 1826681258050)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6024516021935,0,44166757214174,[(103, 8284343588028),(79, -11925990784410),(47, 2192017509660)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3375868991967,0,25626228004398,[(103, 24176225767836),(87, -11925990784410),(55, 2192017509660)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1995145060629,0,15961160485032,[(119, 9665067519366),(111, 28205596729142),(95, -13913655915145),(63, 2557353761270)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4394707212916,0,31128286742022,[(47, 11970870363774)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,365336251610,0,2922690012880,[(175, 28205596729142),(63, 13966015424403)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,4029370961306,0,32234967690448,[(175, 2557353761270),(111, 13966015424403)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 32234967690448),(191, 2922690012880),(127, 15961160485032)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(29, 234, 662933576055748),(28, 55, -1317067990148621),(27, 55, -133584778916813),(26, 18, -489830977026931),(25, 124, -1799268728705826),(24, 22, -489841861679640),(23, 37, -1390011951527461),(22, 8, -335129865410714),(21, 28, -212496089728612),(20, 6, -94541416630472),(19, 11, -324120607791478),(18, 3, -102215220670282),(17, 37, -668197113717349),(16, 8, -199560581151962),(15, 18, -705306643574863),(14, 5, -188612818902690),(13, 5, -212233074069657),(12, 2, -81064221610947),(11, 11, -133590802887286),(10, 3, -58246804153930),(9, 8, -257229696155666),(8, 2, -53612176212061),(7, 3, -94742407173627),(6, 1, -27505799984067),(5, 3, -106599255689602),(4, 1, -30259767916849),(3, 2, -69138230826537),(2, 1, -30173805981760),(1, 1, -30267247846743),(0, 1, -30177545946707)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,16,[]⟩,⟨5,20,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,29,[]⟩,⟨11,7,[]⟩,⟨13,18,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,5,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨71,6,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB016))⟩
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB016))
end NOTTKernel.R04246

namespace NOTTKernel.R04246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04246
