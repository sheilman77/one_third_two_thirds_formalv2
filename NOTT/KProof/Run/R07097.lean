import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099999999999,[],[[1286322745465000000000,5,1,3],[43297073481500000,7,5,6],[1821787002156000000000,5,6,7],[27131279117000,12,4,6],[126752581255550000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-21034731220791,25,0,0,0,3921374370575,0,0,1,1,1,3908874370575,0,1,0,12500000000,2,1,1,1336228879645,0,1,0,2585145490930,3,2,1,1323728879645,0,2,2,25000000000,1,5170290981860,5,2,1,6794310134114,0,1,1,-5770871527078,7,3,1,4209164643184] ++ ([0,2,5,7755436472790,3,-8656307290617,11,3,1,2597551625110,0,1,3,-3821468236395,15,4,1,5482987388649,0,2,11,-11541743054156,7,-5095290981860,21,3,1,6754678854997,0,1,5,118893837351,23,4,1,4169533364067,0,2,21,10340581963720,7,158525116468,31,5,1,5443356109532,0,2] ++ [23,-6369113727325,15,198156395585,47,5,1,64631279117,0,1,15,27091780547660,63,6,1,25000000000,0,2,47,237787674702,31,32510136657192,69,3,1,7495074757069,0,1,5,-2102293868865,71,4,1,4909929266139,0,2,69,10340581963720,7,-2803058491820,79,5,1,6183752011604,0,2,71,-6369113727325])) ++ ([15,-3503823114775,85,4,1,7455443477952,0,2,69,158525116468,21,-2803058491820,87,5,1,4870297987022,0,3,85,12925727454650,71,198156395585,23,-3503823114775,95,6,1,6144120732487,0,3,87,-7642936472790,79,237787674702,31,-4204587737730,111,6,1,765395902072,0,2,79,32510136657192,47,-4204587737730,127,7] ++ ([1,725764622955,0,3,111,277418953819,95,37928492766724,63,-4905352360685,207,6,1,5457987388649,0,1,79,4354587737730,223,7,1,5418356109532,0,2,207,277418953819,95,5080352360685,239,7,1,39631279117,0,2,207,37928492766724,111,5080352360685,255,8,1,0,0,3,239,317050232936,223,43346848876256] ++ [127,5806116983640])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255],25,255,-21034731220791,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3921374370575,0,15477267045696,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] [⟨1,3908874370575,0,18037412536626,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1336228879645,0,12892121554766,[(0, 2585145490930)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1323728879645,0,12867121554766,[(2, 25000000000),(1, 5170290981860)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6794310134114,0,30890478336247,[(1, -5770871527078)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4209164643184,0,23135041863457,[(5, 7755436472790),(3, -8656307290617)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2597551625110,0,16688589791161,[(3, -3821468236395)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5482987388649,0,28230332845317,[(11, -11541743054156),(7, -5095290981860)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6754678854997,0,37382369516542,[(5, 118893837351)],[21,23,31,63,85,87,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4169533364067,0,27041787552822,[(21, 10340581963720),(7, 158525116468)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5443356109532,0,33410901280147,[(23, -6369113727325),(15, 198156395585)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,64631279117,0,1138552297657,[(15, 27091780547660)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,25000000000,0,900764622955,[(47, 237787674702),(31, 32510136657192)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7495074757069,0,41879007487208,[(5, -2102293868865)],[69,71,79,85,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,4909929266139,0,31538425523488,[(69, 10340581963720),(7, -2803058491820)],[71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6183752011604,0,37907539250813,[(71, -6369113727325),(15, -3503823114775)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,7455443477952,0,49017400732224,[(69, 158525116468),(21, -2803058491820)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,4870297987022,0,36091673277574,[(85, 12925727454650),(71, 198156395585),(23, -3503823114775)],[87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6144120732487,0,43734609750364,[(87, -7642936472790),(79, 237787674702),(31, -4204587737730)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,765395902072,0,5397402593621,[(79, 32510136657192),(47, -4204587737730)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,725764622955,0,5806116983640,[(111, 277418953819),(95, 37928492766724),(63, -4905352360685)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,5457987388649,0,38245542999660,[(79, 4354587737730)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5418356109532,0,43346848876256,[(207, 277418953819),(95, 5080352360685)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,39631279117,0,317050232936,[(207, 37928492766724),(111, 5080352360685)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 317050232936),(223, 43346848876256),(127, 5806116983640)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 116, 1141378405891397),(23, 23, 124780231718809),(22, 37, -1002743796407292),(21, 9, -252310706117763),(20, 56, 83073855717040),(19, 14, -35390430113534),(18, 28, -895179726973080),(17, 10, -229661006246142),(16, 2, -58214138902604),(15, 9, -291501995757333),(14, 4, -97590796953579),(13, 1, -28895396616734),(12, 14, 16437283031506),(11, 5, -15456725582279),(10, 9, -261886159674453),(9, 4, -86484858422499),(8, 1, -26674208910518),(7, 5, -150915628320579),(6, 2, -41919462441582),(5, 3, -70626806825105),(4, 1, -26793102747869),(3, 2, -34276525968792),(2, 1, -18449585729861),(1, 1, -21022231220791),(0, 1, -21034731220791)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07097

namespace NOTTKernel.R07097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07097

namespace NOTTKernel.R07097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07097

namespace NOTTKernel.R07097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07097

namespace NOTTKernel.R07097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07097

namespace NOTTKernel.R07097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07097

namespace NOTTKernel.R07097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07097
