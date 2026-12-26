import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,75],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040874122600,[],[[32635022591230000,7,4,5],[318089194139800000,4,5,6],[304254707887000000000,5,3,6],[374713858081000000000,5,6,7],[2876637233511000000,27,8688],[51092653250000000,1,0],[51092653250000000,1,1],[51092653250000000,1,2],[51092653250000000,1,3],[51092653250000000,1,4],[51092653250000000,1,5],[51092653250000000,1,6],[51092653250000000,1,7]]⟩
def wire : List Int := (([8,6,-22907461999584,26,0,0,0,2917511356109,-17259823401066,0,1,1,0,3216656798671,-17259823401066,1,0,-299145442562,2,1,1,2912402090784,0,1,0,5109265325,3,2,1,3211547533346,0,2,2,-598290885124,1,10218530650,5,2,1,3211547533346,-17259823401066,1,1,10218530650,7,3,1,4249150687860] ++ ([0,2,5,-3112809463542,3,-3112809463542,9,2,1,2603038117572,-17259823401066,1,1,1227237362198,11,3,1,3204211643662,0,2,9,-1803520578270,3,22007669052,13,3,1,2597928852247,-17259823401066,2,9,15327795975,5,1840856043297,15,4,1,4241814798176,0,3,13,-6575543783716,11,-4150412618056,7,29343558736,23,4] ++ [1,169395676907,0,1,7,16319020043812,31,5,1,162059787223,0,2,23,36679448420,15,20398775054765,39,4,1,4095082806927,0,1,7,616271523732,47,5,1,4087746917243,0,2,39,36679448420,15,770339404665,55,5,1,15327795974,0,2,39,20398775054765,23,770339404665,63,6,1,7991906290])) ++ ([0,3,55,44015338104,47,24478530065718,31,924407285598,75,4,1,5703252378127,0,1,11,-9996162937860,79,5,1,6740855532641,0,2,75,-5188015772570,15,-12495203672325,95,6,1,2661100521688,0,2,79,24478530065718,31,-14994244406790,111,6,1,6586787651708,0,2,79,924407285598,47,-14994244406790,127,7] ++ ([1,2507032640755,0,3,111,28558285076671,95,1078475166531,63,-17493285141255,203,5,1,3196219737372,0,1,75,12535163203775,207,6,1,4233822891886,0,2,203,-6225618927084,79,15042195844530,223,7,1,154067880933,0,2,207,28558285076671,95,17549228485285,239,7,1,4079755010953,0,2,207,1078475166531,111,17549228485285] ++ [255,8,1,0,0,3,239,32638040087624,223,1232543047464,127,20056261126040])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255],26,255,-22907461999584,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2917511356109,-17259823401066,15990359688025,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3216656798671,-17259823401066,16593759838474,[(0, -299145442562)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨2,2912402090784,0,15985250422700,[(0, 5109265325)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,3211547533346,0,16583541307824,[(2, -598290885124),(1, 10218530650)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3211547533346,-17259823401066,16583541307824,[(1, 10218530650)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4249150687860,0,19696350771366,[(5, -3112809463542),(3, -3112809463542)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2603038117572,-17259823401066,17325942337407,[(1, 1227237362198)],[9,11,13,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3204211643662,0,19735745707092,[(9, -1803520578270),(3, 22007669052)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2597928852247,-17259823401066,17310614541432,[(9, 15327795975),(5, 1840856043297)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4241814798176,0,23886158325148,[(13, -6575543783716),(11, -4150412618056),(7, 29343558736)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,169395676907,0,3377330727554,[(7, 16319020043812)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,162059787223,0,3487383270383,[(23, 36679448420),(15, 20398775054765)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,4095082806927,0,23005766377654,[(7, 616271523732)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4087746917243,0,27041506050503,[(39, 36679448420),(15, 770339404665)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,15327795974,0,2606991322889,[(39, 20398775054765),(23, 770339404665)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,7991906290,0,2562975984785,[(55, 44015338104),(47, 24478530065718),(31, 924407285598)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,5703252378127,0,36100372400826,[(11, -9996162937860)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,6740855532641,0,43260301598467,[(75, -5188015772570),(15, -12495203672325)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,2661100521688,0,18781771532749,[(79, 24478530065718),(31, -14994244406790)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6586787651708,0,48614546202711,[(79, 924407285598),(47, -14994244406790)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2507032640755,0,20056261126040,[(111, 28558285076671),(95, 1078475166531),(63, -17493285141255)],[127,255]⟩] (List.replicate 75 (default : Site)))) (HAppend.hAppend [⟨21,3196219737372,0,23565209197051,[(75, 12535163203775)],[203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,4233822891886,0,29790828124135,[(203, -6225618927084),(79, 15042195844530)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,154067880933,0,1232543047464,[(207, 28558285076671),(95, 17549228485285)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,4079755010953,0,32638040087624,[(207, 1078475166531),(111, 17549228485285)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 32638040087624),(223, 1232543047464),(127, 20056261126040)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(25, 144, 583295333203368),(24, 36, -828133450015743),(23, 36, 19814970068577),(22, 14, -350483310487111),(21, 3, -62818907053248),(20, 72, -1271777980787514),(19, 22, -878831818536336),(18, 22, -415600737193976),(17, 11, -434451700942441),(16, 3, -100424396664573),(15, 28, -139542166452506),(14, 6, -44150481585080),(13, 11, -289611909260783),(12, 3, -77383035261805),(11, 11, -85476178499743),(10, 3, -30274789701565),(9, 8, -218501627581558),(8, 2, -77839221954304),(7, 3, -70435907850993),(6, 1, -39239193481014),(5, 3, -79231849833001),(4, 1, -40456212312562),(3, 2, -46697032530879),(2, 1, -22902352734259),(1, 1, -40466430843212),(0, 1, -40167285400650)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,27,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,79,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,34,[]⟩,⟨11,7,[]⟩,⟨13,12,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,21,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB008))
end NOTTKernel.R05727

namespace NOTTKernel.R05727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,75],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05727
