import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006996585144,[],[[730149964451900000,0,4,5],[87407996889800000,4,5,6],[8458562334560000,7,6,7],[48928207656350000000,25,7,20,173],[8745731430000000,1,0],[8745731430000000,1,1],[8745731430000000,1,2],[8745731430000000,1,3],[8745731430000000,1,4],[8745731430000000,1,5],[8745731430000000,1,6],[8745731430000000,1,7]]⟩
def wire : List Int := ((([8,4,-10320363650796,37,0,0,0,985560738269,0,0,1,1,1,984686165126,0,1,0,874573143,2,1,1,1194923731952,0,1,0,-209362993683,3,2,1,1194049158809,0,2,2,1749146286,1,-418725987366,5,2,1,983811591983,0,1,1,1749146286,7,3,1,1256807607402] ++ [0,2,5,-818988046257,3,-188275345779,9,2,1,983811591983,0,1,1,1749146286,11,3,1,1256807607402,0,2,9,-818988046257,3,-188275345779,13,3,1,982937018840,0,2,9,2623719429,5,2623719429,15,4,1,1319566055995,0,3,13,-1346516148620,11,-251033794372,7,-251033794372,23,4]) ++ ([1,1255933034259,0,1,7,3498292572,31,5,1,1318691482852,0,2,23,-313792242965,15,4372865715,39,4,1,318220043626,0,1,7,11055849899623,47,5,1,380978492219,0,2,39,-313792242965,15,11994437463399,55,5,1,317345470483,0,2,39,4372865715,23,4692937818880,63,6,1,380103919076] ++ [0,3,55,-376550691558,47,5247438858,31,5631525382656,75,4,1,1010286181140,0,1,11,986085705048,79,5,1,1073044629733,0,2,75,-313792242965,15,1232607131310,95,6,1,1072170056590,0,2,79,5247438858,31,1479128557572,111,6,1,134457065957,0,2,79,12933025027175,47,1479128557572,127,7])) ++ (([1,133582492814,0,3,111,6122012001,95,6570112946432,63,1725649983834,130,2,1,1061341239138,0,1,2,267164985628,131,3,1,1060466665995,0,2,130,2623719429,3,400747478442,135,4,1,1123225114588,0,2,131,-251033794372,7,534329971256,139,4,1,1123225114588,0,2,131,-251033794372,11,534329971256] ++ [143,5,1,1185983563181,0,3,139,-313792242965,135,-313792242965,15,667912464070,151,5,1,1122350541445,0,2,135,4372865715,23,667912464070,159,6,1,1185108990038,0,3,151,-376550691558,143,5247438858,31,801494956884,167,5,1,184637550812,0,2,135,11994437463399,39,667912464070,175,6,1,247395999405]) ++ ([0,3,167,-376550691558,143,12933025027175,47,801494956884,183,6,1,183762977669,0,3,167,5247438858,151,5631525382656,55,801494956884,191,7,1,246521426262,0,4,183,-439309140151,175,6122012001,159,6570112946432,63,935077449698,203,5,1,876703688326,0,2,139,1232607131310,75,667912464070,207,6,1,939462136919] ++ [0,3,203,-376550691558,143,1479128557572,79,801494956884,223,7,1,938587563776,0,3,207,6122012001,159,1725649983834,95,935077449698,239,7,1,874573143,0,3,207,13871612590951,175,1725649983834,111,935077449698,255,8,1,0,0,4,239,6996585144,223,7508700510208,191,1972171410096,127,1068659942512])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255],37,255,-10320363650796,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,985560738269,0,6214429011453,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] [⟨1,984686165126,0,6213554438310,[(0, 874573143)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1194923731952,0,6844267138788,[(0, -209362993683)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] [⟨3,1194049158809,0,6842517992502,[(2, 1749146286),(1, -418725987366)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,983811591983,0,6211805292024,[(1, 1749146286)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1256807607402,0,7030793338281,[(5, -818988046257),(3, -188275345779)],[7,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,983811591983,0,7086315745526,[(1, 1749146286)],[9,11,13,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1256807607402,0,8179174380345,[(9, -818988046257),(3, -188275345779)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,982937018840,0,7083692026097,[(9, 2623719429),(5, 2623719429)],[13,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1319566055995,0,8430208174717,[(13, -1346516148620),(11, -251033794372),(7, -251033794372)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1255933034259,0,7027295045709,[(7, 3498292572)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1318691482852,0,8425835309002,[(23, -313792242965),(15, 4372865715)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,318220043626,0,2024008341490,[(7, 11055849899623)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,380978492219,0,2421202592414,[(39, -313792242965),(15, 11994437463399)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,317345470483,0,2334357226829,[(39, 4372865715),(23, 4692937818880)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,380103919076,0,2794309926346,[(55, -376550691558),(47, 5247438858),(31, 5631525382656)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1010286181140,0,7330228084837,[(11, 986085705048)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,1073044629733,0,7644020327802,[(75, -313792242965),(15, 1232607131310)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1072170056590,0,7638772888944,[(79, 5247438858),(31, 1479128557572)],[95,127,223,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,134457065957,0,942074034842,[(79, 12933025027175),(47, 1479128557572)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,133582492814,0,1068659942512,[(111, 6122012001),(95, 6570112946432),(63, 1725649983834)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨21,1061341239138,0,6920350443373,[(2, 267164985628)],[130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨22,1060466665995,0,6917726723944,[(130, 2623719429),(3, 400747478442)],[131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1123225114588,0,7168760518316,[(131, -251033794372),(7, 534329971256)],[135,143,151,159,167,175,183,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,1123225114588,0,8233739552421,[(131, -251033794372),(11, 534329971256)],[139,143,159,175,191,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,1185983563181,0,8547531795386,[(139, -313792242965),(135, -313792242965),(15, 667912464070)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,1122350541445,0,7164387652601,[(135, 4372865715),(23, 667912464070)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1185108990038,0,8542284356528,[(151, -376550691558),(143, 5247438858),(31, 801494956884)],[159,191,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,184637550812,0,1356095877420,[(135, 11994437463399),(39, 667912464070)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,247395999405,0,1732646568978,[(167, -376550691558),(143, 12933025027175),(47, 801494956884)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,183762977669,0,1532862269945,[(167, 5247438858),(151, 5631525382656),(55, 801494956884)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨31,246521426262,0,1972171410096,[(183, -439309140151),(175, 6122012001),(159, 6570112946432),(63, 935077449698)],[191,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,876703688326,0,7138271830651,[(139, 1232607131310),(75, 667912464070)],[203,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨33,939462136919,0,7514822522209,[(203, -376550691558),(143, 1479128557572),(79, 801494956884)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,938587563776,0,7508700510208,[(207, 6122012001),(159, 1725649983834),(95, 935077449698)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨35,874573143,0,6996585144,[(207, 13871612590951),(175, 1725649983834),(111, 935077449698)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨36,0,0,0,[(239, 6996585144),(223, 7508700510208),(191, 1972171410096),(127, 1068659942512)],[255]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239]⟩
def initial : Sparse.Cells := [(36, 408, 311033382142307),(35, 102, 389931303011622),(34, 102, -928702010996712),(33, 40, -373475190129471),(32, 9, -83076052184672),(31, 132, -202700315940448),(30, 24, -44438038323571),(29, 40, 66686949079285),(28, 9, 11704222391587),(27, 40, -426043616696937),(26, 9, -93393220015670),(25, 20, -214119053650140),(24, 6, -62654218247492),(23, 6, -62654218247492),(22, 3, -30724635545750),(21, 1, -10262561658851),(20, 72, -51366839651595),(19, 22, 52257337177052),(18, 22, -219025787897060),(17, 11, -111290143747801),(16, 3, -29821214117250),(15, 28, -77593757564465),(14, 6, -18288965834418),(13, 11, 5013791492636),(12, 3, 388078466475),(11, 11, -124063780109989),(10, 3, -32768976354678),(9, 8, -90388409952136),(8, 2, -20630232423876),(7, 3, -32779471232394),(6, 1, -10317739931367),(5, 3, -32779471232394),(4, 1, -10317739931367),(3, 2, -21266192563212),(2, 1, -10529726644479),(1, 1, -10319489077653),(0, 1, -10320363650796)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩,⟨2,40,[]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,20,[]⟩,⟨7,18,[]⟩,⟨9,14,[]⟩,⟨11,12,[]⟩]
def batchB007 : List Choice := [⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,18,[10]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨75,6,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,12,[]⟩,⟨131,11,[]⟩]
def batchB022 : List Choice := [⟨135,8,[]⟩,⟨139,6,[]⟩,⟨143,4,[]⟩,⟨151,6,[]⟩,⟨159,2,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨203,3,[]⟩,⟨207,2,[]⟩,⟨223,1,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB007 batchB022))⟩
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB007 passB022))
end NOTTKernel.R01040

namespace NOTTKernel.R01040
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01040
