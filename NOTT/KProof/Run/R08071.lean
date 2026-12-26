import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007140088727,[],[[236563911982300000,0,3,4],[191494475396600000,4,3,4],[28328933388270000,7,4,5],[545219596470000000,1,6],[18622078165010000000,1,7],[971578033417000000000,5,5,7],[8925110910000000,1,0],[8925110910000000,1,1],[8925110910000000,1,2],[8925110910000000,1,3],[8925110910000000,1,4],[8925110910000000,1,5]]⟩
def wire : List Int := (([8,7,-17013007722157,27,0,0,0,1922084842692,0,0,1,1,0,1921192331601,0,1,0,892511091,2,1,0,1921192331601,0,1,0,892511091,3,2,1,2059707798599,0,2,2,-277030933996,1,-277030933996,5,2,1,3735401471382,0,1,1,-3628418279562,7,3,1,3873916938380] ++ ([0,2,5,-415546400994,3,-5442627419343,11,3,1,4462555454,0,1,3,6165735729435,15,4,1,1818671695235,0,2,11,-7256836559124,7,8220980972580,21,3,1,1973036757976,0,1,5,7652733260041,23,4,1,2111552224974,0,2,21,-554061867992,7,9415097973447,31,5,1,56306981829,0,2] ++ [23,10276226215725,15,8811823567030,37,3,1,4624246232284,0,1,5,-2666534282706,39,4,1,4762761699282,0,2,37,-554061867992,7,-3555379043608,47,5,1,2707516456137,0,2,39,10276226215725,15,-4444223804510,53,4,1,2861881518878,0,2,37,9415097973447,21,-3555379043608,55,5,1,3000396985876,0,3])) ++ ([53,-692577334990,39,11177462686853,23,-4444223804510,63,6,1,945151742731,0,3,55,12331471458870,47,10574188280436,31,-5333068565412,71,4,1,3819394978733,0,1,7,218087838588,79,5,1,1764149735588,0,2,71,10276226215725,15,272609798235,87,5,1,2057030265327,0,2,71,11177462686853,23,272609798235,95,6] ++ ([1,1785022182,0,3,87,12331471458870,79,10574188280436,31,327131757882,103,5,1,4708239739635,0,2,71,-4444223804510,39,272609798235,111,6,1,2652994496490,0,3,103,12331471458870,79,-5333068565412,47,327131757882,119,6,1,2945875026229,0,3,103,12939827400259,87,-5333068565412,55,327131757882,127,7,1,890629783084] ++ [0,4,119,14386716702015,111,12336552993842,95,-6221913326314,63,381653717529,191,7,1,54521959647,0,1,63,6234408481588,255,8,1,0,0,2,191,436175677176,127,7125038264672])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,191,255],27,255,-17013007722157,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1922084842692,0,8674841010676,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend [⟨1,1921192331601,0,8673948499585,[(0, 892511091)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,191,255]⟩] [⟨2,1921192331601,0,8673948499585,[(0, 892511091)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩])) (HAppend.hAppend [⟨3,2059707798599,0,8950979433581,[(2, -277030933996),(1, -277030933996)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3735401471382,0,17847514834856,[(1, -3628418279562)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3873916938380,0,18263061235850,[(5, -415546400994),(3, -5442627419343)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4462555454,0,2785243704146,[(3, 6165735729435)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1818671695235,0,10042080263270,[(11, -7256836559124),(7, 8220980972580)],[15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1973036757976,0,10952421043973,[(5, 7652733260041)],[21,23,31,53,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2111552224974,0,11506482911965,[(21, -554061867992),(7, 9415097973447)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,56306981829,0,1230256696240,[(23, 10276226215725),(15, 8811823567030)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,4624246232284,0,26966936786933,[(5, -2666534282706)],[37,39,47,53,55,63,103,111,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4762761699282,0,27520998654925,[(37, -554061867992),(7, -3555379043608)],[39,47,55,63,103,111,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2707516456137,0,17244772439200,[(39, 10276226215725),(15, -4444223804510)],[47,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2861881518878,0,18309478282644,[(37, 9415097973447),(21, -3555379043608)],[53,55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3000396985876,0,19002055617634,[(53, -692577334990),(39, 11177462686853),(23, -4444223804510)],[55,63,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,945151742731,0,6670584158764,[(55, 12331471458870),(47, 10574188280436),(31, -5333068565412)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3819394978733,0,21753539434519,[(7, 218087838588)],[71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1764149735588,0,11477313218794,[(71, 10276226215725),(15, 272609798235)],[79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2057030265327,0,13234596397228,[(71, 11177462686853),(23, 272609798235)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1785022182,0,903124938358,[(87, 12331471458870),(79, 10574188280436),(31, 327131757882)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4708239739635,0,31793062717384,[(71, -4444223804510),(39, 272609798235)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2652994496490,0,19461591258514,[(103, 12331471458870),(79, -5333068565412),(47, 327131757882)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2945875026229,0,21511754966687,[(103, 12939827400259),(87, -5333068565412),(55, 327131757882)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,890629783084,0,7125038264672,[(119, 14386716702015),(111, 12336552993842),(95, -6221913326314),(63, 381653717529)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,54521959647,0,436175677176,[(63, 6234408481588)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 436175677176),(127, 7125038264672)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,191]⟩
def initial : Sparse.Cells := [(26, 128, 179536892067337),(25, 28, -18751844254802),(24, 100, -526428009105989),(23, 24, -363445028750872),(22, 24, -405625651931046),(21, 7, -179154489517840),(20, 24, -66760903644649),(19, 7, -83058731449839),(18, 8, -112290813918512),(17, 3, -65865363504668),(16, 28, -193315281739266),(15, 10, -157750437205942),(14, 2, -30435149074082),(13, 9, -160780286004426),(12, 4, -101046893792582),(11, 1, -23307067773334),(10, 9, -45269350552814),(9, 4, -51816195198670),(8, 1, -12987800230587),(7, 5, -78617178052194),(6, 2, -22246820831254),(5, 3, -66519627020432),(4, 1, -20640533490628),(3, 2, -34578292290124),(2, 1, -17012115211066),(1, 1, -17012115211066),(0, 1, -17013007722157)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,10,[]⟩,⟨7,10,[]⟩]
def hB003P00000_1 : List Nat := [1,20,21,27,28,29,30,31,32,33,37,38,39,40,41,42,43,44,45,51,52,53,54,55,56,57,58,59,60,62,70,76,77,78,79,80,86,87,88,89,90,91,92,94,95,96]
def hB003P00000_2 : List Nat := [102,103,104,105,106,107,108,109,113,114,115,116,117,118,119,120,121,122,126,127,128,129,130,131,132,133,134,135,136,144,145,146,147,148,149,150,151,152,153]
def batchB003 : List Choice := [⟨11,154,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨15,28,[8,14,15,16,17,23,24,25,26,27]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,19,[1,7,8,9,10,14,15,16,17,18]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[1,2,3]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 11, 6273478666060064276327451361032058109832701243377810190139350633416126324775521905736409789577979398612672839986939774749662545584842916149163432764387765850321106312544466922211502054879707006089365095399842880247563024537356575451533521335290705487905674578911713645851816175159503286246539366486429966348550304899226936060025684985663342388309644642197739051766325306197958682)] 8 28870116553430957251655691)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 6, 829102282558435806763507363321632834340350192451518185644865051805871431068182704502948539245279966043629447959218673159940064035647932041036270091213870785858647744053831324197074127477187447914751869802264993818)] 4 1641076095007),(Sparse.frame 125 [(9007199254740992, 6, 409044103628929445786665173604378787271228903255624666565008088524485648148493590382139805533965278021896855485124538027023195803500027135988403580665047499789879280317482206048315658175313894285641808499699738)] 3 801306687),(Sparse.frame 126 [(9007199254740992, 6, 413253108352372657802086517457716377162746286806795207923609994129946640630253319554825577116975286989208381816186140043202132490136268483082379543556868205570143191606685386719927767199852205000353437316198426)] 3 801306687),(Sparse.frame 127 [(4503599627370496, 11, 6273478666060064276327451361032058109832701243377810190139350633416126324775521905736409789577979398612672839986939774749662545584842916149163432764387765850321106312544466922211502054879707006089365095399842880247563024537356575451533521335290705487905674578911713645851816175159503286246539366486429966348550304899226936060025684985663342388309644642197739051766325306197958682)] 5 3360923909748783)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 154 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 58 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R08071

namespace NOTTKernel.R08071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08071
