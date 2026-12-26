import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049247968471,[],[[339554949313600000,4,1,2],[320890101372700000,4,5,6],[3208901013727000000,27,8688],[186648479409000000,21],[61559960590000000,1,0],[61559960590000000,1,1],[61559960590000000,1,2],[61559960590000000,1,3],[61559960590000000,1,4],[61559960590000000,1,5],[61559960590000000,1,6],[61559960590000000,1,7]]⟩
def wire : List Int := (([8,6,-26391377105528,24,0,0,0,3878641944114,-19253406082362,0,1,1,0,3933033471747,-19253406082362,1,0,-54391527633,2,1,1,43091972410,0,1,0,3835549971704,3,2,1,97483500043,0,2,2,-108783055266,1,7671099943408,5,2,1,7075230965724,-19253406082362,1,1,-6284394987954,7,3,1,3239680994020] ++ [0,2,5,11506649915112,3,-9426592481931,9,2,1,3926877475688,-19253406082362,1,1,12311992118,11,3,1,91327503984,0,2,9,11506649915112,3,18467988177,13,3,1,7069074969665,-19253406082362,2,9,-9426592481931,5,18467988177,15,4,1,3467132991761,0,3,13,14407767911616,11,-13503221951108,7,-909807990964,21,3]) ++ ([1,7302682963465,-19253406082362,1,5,-682355993223,23,4,1,3467132991761,0,2,21,15342199886816,7,-909807990964,29,4,1,7296526967406,-19253406082362,2,21,24623984236,13,-909807990964,31,5,1,3694584989502,0,3,29,18009709889520,23,-1137259988705,15,-1137259988705,47,5,1,18467988176,0,1,15,17243325017925,63,6] ++ ([1,245919985917,0,2,47,-1364711986446,31,20691990021510,85,4,1,10271819987334,-19253406082362,1,21,-11876548095476,87,5,1,6436270015630,0,2,85,19177749858520,23,-14845685119345,93,5,1,10265663991275,-19253406082362,2,85,30779980295,29,-14845685119345,95,6,1,6663722013371,0,3,93,21611651867424,87,-1364711986446,31,-17814822143214] ++ [127,7,1,3215057009786,0,2,95,24140655025095,63,-20783959167083,215,6,1,3221213005844,0,1,87,19290342058716,223,7,1,3448665003585,0,2,215,-1592163984187,95,22505399068502,255,8,1,0,0,2,223,27589320028680,127,25720456078288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,215,223,255],24,255,-26391377105528,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3878641944114,-19253406082362,11057122896191,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,215,223,255]⟩] [⟨1,3933033471747,-19253406082362,15001455923161,[(0, -54391527633)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,43091972410,0,7221572924487,[(0, 3835549971704)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] (HAppend.hAppend [⟨3,97483500043,0,7330355979753,[(2, -108783055266),(1, 7671099943408)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7075230965724,-19253406082362,31411951866832,[(1, -6284394987954)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3239680994020,0,19905301951720,[(5, 11506649915112),(3, -9426592481931)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3926877475688,-19253406082362,18818537906688,[(1, 12311992118)],[9,11,13,15,29,31,47,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,91327503984,0,7311887991576,[(9, 11506649915112),(3, 18467988177)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,7069074969665,-19253406082362,35222877854300,[(9, -9426592481931),(5, 18467988177)],[13,15,29,31,47,63,93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3467132991761,0,20815109942684,[(13, 14407767911616),(11, -13503221951108),(7, -909807990964)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,7302682963465,-19253406082362,39833426830826,[(5, -682355993223)],[21,23,29,31,63,85,87,93,95,127,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,3467132991761,0,24491226944010,[(21, 15342199886816),(7, -909807990964)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,7296526967406,-19253406082362,43638196822235,[(21, 24623984236),(13, -909807990964)],[29,31,63,93,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3694584989502,0,25628486932715,[(29, 18009709889520),(23, -1137259988705),(15, -1137259988705)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,18467988176,0,3571784924759,[(15, 17243325017925)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,245919985917,0,4936496911205,[(47, -1364711986446),(31, 20691990021510)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨16,10271819987334,-19253406082362,64465247961729,[(21, -11876548095476)],[85,87,93,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6436270015630,0,45287498103209,[(85, 19177749858520),(23, -14845685119345)],[87,95,127,215,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10265663991275,-19253406082362,71472762970807,[(85, 30779980295),(29, -14845685119345)],[93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,6663722013371,0,49861111103383,[(93, 21611651867424),(87, -1364711986446),(31, -17814822143214)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3215057009786,0,25720456078288,[(95, 24140655025095),(63, -20783959167083)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨21,3221213005844,0,25997156044493,[(87, 19290342058716)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,3448665003585,0,27589320028680,[(215, -1592163984187),(95, 22505399068502)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 27589320028680),(127, 25720456078288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,215,223]⟩
def initial : Sparse.Cells := [(23, 76, 470047884812946),(22, 29, -514726368954127),(21, 5, -91358069284216),(20, 47, -1024177462744183),(19, 24, -955537057393024),(18, 4, -270588223784944),(17, 5, -187809779577796),(16, 1, -64542473792176),(15, 23, -169985065110530),(14, 8, -82893825792624),(13, 15, -386553393748988),(12, 3, -161539474615028),(11, 4, -102315721249122),(10, 1, -52665925696700),(9, 8, -220840425936024),(8, 2, -107078556920636),(7, 3, -56329149628420),(6, 1, -45686862723405),(5, 3, -81515977548708),(4, 1, -51983569703477),(3, 2, -41439278878843),(2, 1, -22555827133824),(1, 1, -45699174715523),(0, 1, -45644783187890)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,124,[]⟩]
def batchB001 : List Choice := [⟨3,58,[]⟩,⟨5,33,[]⟩]
def batchB003 : List Choice := [⟨7,13,[]⟩,⟨9,58,[]⟩,⟨11,18,[]⟩]
def batchB006 : List Choice := [⟨13,15,[]⟩,⟨15,6,[]⟩,⟨21,5,[]⟩,⟨23,0,[]⟩,⟨29,3,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 15, 5449802356722962025658349216803915843040154880421844506172742894438651017671779194825382100984771613531916156139435936127903709283685457993918652262881489698576047611578201701411838991559223627216295242461876181642601798698111489133805828534218232466266922832182497639227636846871545324957374310983656800229274106530959773521756516361391994823155314895099905719152725503619300464927291072927193950734225453017417344128078658039585040688767017916949123547941348524429639491583049086104074325221147750852686212726899952849441273732087831)] 9 19504660346160166724792489986)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 12, 16028671798288881506648111929874809431237026455237324449186037910344337841332407136342779994783027328337311564597545231638607177011831580934769646935561248441382298307340022062137630589396662911261612750069880101327141714679684675702205546062372312466909322802379360428099925742654813556851130811434053182404729973875289262478402548030105589945135951870617585426978210276196538528014189210869998253679719451046787658660668620823)] 5 1108711577794575),(Sparse.frame 127 [(18014398509481984, 15, 5449802356722962025658349216803915843040154880421844506172742894438651017671779194825382100984771613531916156139435936127903709283685457993918652262881489698576047611578201701411838991559223627216295242461876181642601798698111489133805828534218232466266922832182497639227636846871545324957374310983656800229274106530959773521756516361391994823155314895099905719152725503619300464927291072927193950734225453017417344128078658039585040688767017916949123547941348524429639491583049086104074325221147750852686212726899952849441273732087831)] 6 2270641311323289611)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 124 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 28 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R03598

namespace NOTTKernel.R03598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03598
