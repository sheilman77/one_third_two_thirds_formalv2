import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035858770175,[],[[151068415010500000,4,4,5],[31220996057740000,7,5,6],[26112850205810000,7,6,7],[137796561176950000000,25,7,20,173],[44823462720000000,1,0],[44823462720000000,1,1],[44823462720000000,1,2],[44823462720000000,1,3],[44823462720000000,1,4],[44823462720000000,1,5],[44823462720000000,1,6],[44823462720000000,1,7]]⟩
def wire : List Int := (([8,1,-20901021984751,30,0,0,0,2791789993711,0,0,1,1,1,2787307647439,0,1,0,4482346272,2,1,1,2787307647439,0,1,0,4482346272,3,2,1,3431860193033,0,2,2,-1289105091188,1,-1289105091188,5,2,1,2782825301167,0,1,1,8964692544,7,3,1,4313353509905] ++ ([0,2,5,-4591584626214,3,-2644479950616,15,4,1,4418848969761,0,1,7,-421981839424,23,4,1,2688209207401,0,1,7,6500577210016,31,5,1,2793704667257,0,2,23,-527477299280,15,8125721512520,47,5,1,1916975504678,0,1,15,12509367325415,63,6,1,291831202174,0,2,47,9750865815024] ++ [31,15011240790498,71,4,1,4170650856961,0,1,7,570810611776,79,5,1,4276146316817,0,2,71,-527477299280,15,713513264720,87,5,1,2545506554457,0,2,71,8125721512520,23,713513264720,95,6,1,2651002014313,0,3,87,-632972759136,79,9750865815024,31,856215917664,111,6,1,1774272851734,0,2])) ++ (([79,15011240790498,47,856215917664,127,7,1,149128549230,0,3,111,11376010117528,95,17513114255581,63,998918570608,131,3,1,3282731643803,0,1,3,447385647690,135,4,1,4164224960675,0,2,131,-3525973267488,7,596514196920,143,5,1,4269720420531,0,2,135,-527477299280,15,745642746150,151,5,1,2539080658171] ++ [0,2,135,8125721512520,23,745642746150,159,6,1,2644576118027,0,3,151,-632972759136,143,9750865815024,31,894771295380,175,6,1,1767846955448,0,2,143,15011240790498,47,894771295380,191,7,1,142702652944,0,3,175,11376010117528,159,17513114255581,63,1043899844610,199,5,1,4021522307731,0,2,135,713513264720]) ++ ([71,745642746150,207,6,1,4127017767587,0,3,199,-632972759136,143,856215917664,79,894771295380,215,6,1,2396378005227,0,3,199,9750865815024,151,856215917664,87,894771295380,223,7,1,2501873465083,0,4,215,-738468218992,207,11376010117528,159,998918570608,95,1043899844610,239,7,1,1625144302504,0,3,207,17513114255581] ++ [175,998918570608,111,1043899844610,255,8,1,0,0,4,239,13001154420032,223,20014987720664,191,1141621223552,127,1193028393840])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255],30,255,-20901021984751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2791789993711,0,18591724181998,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2787307647439,0,18587241835726,[(0, 4482346272)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] [⟨2,2787307647439,0,19236276727592,[(0, 4482346272)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3431860193033,0,20525381818780,[(2, -1289105091188),(1, -1289105091188)],[3,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2782825301167,0,18578277143182,[(1, 8964692544)],[5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4313353509905,0,23169861769396,[(5, -4591584626214),(3, -2644479950616)],[7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4418848969761,0,24445754208601,[(7, -421981839424)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2688209207401,0,16669284559380,[(7, 6500577210016)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2793704667257,0,17196761858660,[(23, -527477299280),(15, 8125721512520)],[31,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1916975504678,0,11936386883186,[(15, 12509367325415)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,291831202174,0,2185521068162,[(47, 9750865815024),(31, 15011240790498)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4170650856961,0,26198891402805,[(7, 570810611776)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4276146316817,0,27580279301866,[(71, -527477299280),(15, 713513264720)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2545506554457,0,18073169890285,[(71, 8125721512520),(23, 713513264720)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2651002014313,0,18706142649421,[(87, -632972759136),(79, 9750865815024),(31, 856215917664)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1774272851734,0,12569038511368,[(79, 15011240790498),(47, 856215917664)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,149128549230,0,1193028393840,[(111, 11376010117528),(95, 17513114255581),(63, 998918570608)],[127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3282731643803,0,22621510965029,[(3, 447385647690)],[131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,4164224960675,0,26147484232517,[(131, -3525973267488),(7, 596514196920)],[135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4269720420531,0,27528872131578,[(135, -527477299280),(15, 745642746150)],[143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2539080658171,0,18021762719997,[(135, 8125721512520),(23, 745642746150)],[151,159,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2644576118027,0,18654735479133,[(151, -632972759136),(143, 9750865815024),(31, 894771295380)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1767846955448,0,12517631341080,[(143, 15011240790498),(47, 894771295380)],[175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,142702652944,0,1141621223552,[(175, 11376010117528),(159, 17513114255581),(63, 1043899844610)],[191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4021522307731,0,29027385316696,[(135, 713513264720),(71, 745642746150)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,4127017767587,0,30514268675613,[(199, -632972759136),(143, 856215917664),(79, 894771295380)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2396378005227,0,19276519501672,[(199, 9750865815024),(151, 856215917664),(87, 894771295380)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2501873465083,0,20014987720664,[(215, -738468218992),(207, 11376010117528),(159, 998918570608),(95, 1043899844610)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1625144302504,0,13001154420032,[(207, 17513114255581),(175, 998918570608),(111, 1043899844610)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 13001154420032),(223, 20014987720664),(191, 1141621223552),(127, 1193028393840)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(29, 204, 714808557200440),(28, 42, -340935431081890),(27, 84, -1269481197146604),(26, 22, -340472954553274),(25, 22, -534304607937594),(24, 8, -191500813576222),(23, 42, 5955914915150),(22, 11, -116787156014440),(21, 22, -368271143186874),(20, 8, -136650472542502),(19, 8, -200684143749822),(18, 5, -123878331040885),(17, 2, -43476518163954),(16, 36, 1064702769240),(15, 9, -95515383630816),(14, 18, -301224818993010),(13, 6, -102546950068334),(12, 6, -149274223652054),(11, 3, -73426977097387),(10, 9, -28805509400616),(9, 3, -38877252474742),(8, 6, -109248299113934),(7, 3, -55637677302667),(6, 3, -76405354450987),(5, 3, -75139408932715),(4, 1, -20887574945935),(3, 2, -44371289459334),(2, 1, -20896539638479),(1, 1, -20896539638479),(0, 1, -20901021984751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07683

namespace NOTTKernel.R07683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07683

namespace NOTTKernel.R07683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07683

namespace NOTTKernel.R07683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07683

namespace NOTTKernel.R07683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07683

namespace NOTTKernel.R07683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07683

namespace NOTTKernel.R07683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07683
