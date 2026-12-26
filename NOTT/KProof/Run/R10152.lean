import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004168134398,[],[[149745608745900000,0,3,4],[364569611375000000,0,4,5],[430558902878400000,0,5,6],[13781469250200000,2,1,2],[2762248327750000000,1,6],[5954477710000000,1,0],[5954477710000000,1,1],[5954477710000000,1,2],[5954477710000000,1,3],[5954477710000000,1,4],[5954477710000000,1,5]]⟩
def wire : List Int := (([7,7,-5296450746712,22,0,0,0,279797519401,0,0,1,1,0,279202071630,0,1,0,595447771,2,1,0,3572686626,0,1,0,276224832775,3,2,1,2977238855,0,2,2,1190895542,1,552449665550,5,2,1,554236008863,0,1,1,-550067874466,7,3,1,278011176088] ++ [0,2,5,828674498325,3,-825101811699,15,4,1,277415728317,0,1,7,2381791084,23,4,1,277415728317,0,1,7,1499837878543,31,5,1,276820280546,0,2,23,2977238855,15,2977238855,39,4,1,277415728317,0,1,7,3648077904834,47,5,1,276820280546,0,2,39,2977238855]) ++ ([15,3648673352605,55,5,1,276820280546,0,2,39,1500433326314,23,2977238855,63,6,1,276224832775,0,3,55,3572686626,47,3572686626,31,3572686626,69,3,1,278011176088,0,1,5,5134263527109,71,4,1,1786343313,0,2,69,1104899331100,7,5410488359884,79,5,1,1190895542,0,2] ++ ([71,2977238855,15,5686713192659,87,5,1,1190895542,0,2,71,1500433326314,23,5686713192659,95,6,1,595447771,0,3,87,3572686626,79,3572686626,31,5962938025434,103,5,1,1190895542,0,2,71,3648673352605,39,1381124163875,111,6,1,595447771,0,3,103,3572686626,79,3649268800376,47,1657348996650] ++ [119,6,1,595447771,0,3,103,1501028774085,87,3572686626,55,1657348996650,127,7,1,0,0,4,119,4168134397,111,4168134397,95,4168134397,63,1933573829425])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127],22,127,-5296450746712,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,279797519401,0,1394819462608,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩] [⟨1,279202071630,0,1669853399841,[(0, 595447771)],[1,3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,3572686626,0,1118594629833,[(0, 276224832775)],[2,3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,2977238855,0,1117403734291,[(2, 1190895542),(1, 552449665550)],[3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,554236008863,0,2771180044315,[(1, -550067874466)],[5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,278011176088,0,1942505545990,[(5, 828674498325),(3, -825101811699)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,277415728317,0,1940123754906,[(7, 2381791084)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,277415728317,0,1664494369902,[(7, 1499837878543)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,276820280546,0,1937146516051,[(23, 2977238855),(15, 2977238855)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,277415728317,0,1388864984898,[(7, 3648077904834)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,276820280546,0,1661517131047,[(39, 2977238855),(15, 3648673352605)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,276820280546,0,1661517131047,[(39, 1500433326314),(23, 2977238855)],[55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,276224832775,0,1933573829425,[(55, 3572686626),(47, 3572686626),(31, 3572686626)],[63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,278011176088,0,1115617390978,[(5, 5134263527109)],[69,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1786343313,0,10718059878,[(69, 1104899331100),(7, 5410488359884)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1190895542,0,7740821023,[(71, 2977238855),(15, 5686713192659)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1190895542,0,7740821023,[(71, 1500433326314),(23, 5686713192659)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,595447771,0,4168134397,[(87, 3572686626),(79, 3572686626),(31, 5962938025434)],[95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1190895542,0,7740821023,[(71, 3648673352605),(39, 1381124163875)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,595447771,0,4168134397,[(103, 3572686626),(79, 3649268800376),(47, 1657348996650)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,595447771,0,4168134397,[(103, 1501028774085),(87, 3572686626),(55, 1657348996650)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 4168134397),(111, 4168134397),(95, 4168134397),(63, 1933573829425)],[127]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(21, 78, 73782882275919),(20, 20, 32344021213236),(19, 20, 38851860601556),(18, 7, 13447218480469),(17, 20, 19662800460202),(16, 7, 11326305382784),(15, 7, 844112770571),(14, 4, 194811814188),(13, 1, -711659646298),(12, 18, -52130216992545),(11, 6, -12905806854894),(10, 6, -10953455038398),(9, 3, -5485659235764),(8, 6, -28335263458521),(7, 3, -11930379314637),(6, 3, -16422747577014),(5, 3, -16429892950266),(4, 1, -5845923173407),(3, 2, -9762440651786),(2, 1, -5020225913937),(1, 1, -5295855298941),(0, 1, -5296450746712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,38,42,44,47,49,59,61,62,64,65,67,68,73,75,90]
def hB000P00000_2 : List Nat := [100,102,106,107,112,114,120,121,123,124,126,127,130,131,133,134,141,143,145,146,148,150,151,153,155,157,158,160,161,165,166,167,169,170,171,173,179,181,183,184]
def batchB000 : List Choice := [⟨3,185,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,87,[37,43,47,48,51,53,54,57,60,62,64,65,67,70,71,73,74,76,77,79,80,85,86]⟩]
def batchB002 : List Choice := [⟨7,73,[18,24,28,29,32,33,35,36,39,42,43,45,47,48,50,52,54,55,57,58,62,63,65,66,71,72]⟩]
def batchB003 : List Choice := [⟨15,37,[1,7,8,10,11,13,14,17,18,20,21,25,26,27,29,30,31,34,35,36]⟩,⟨23,56,[1,2,9,10,13,15,16,21,22,23,25,27,28,30,31,32,34,35,37,38,39,41,42,43,45,46,48,50,51,53,54,55]⟩]
def batchB005 : List Choice := [⟨31,19,[1,2,6,7,8,10,11,12,13,15,16,17,18]⟩,⟨39,4,[]⟩,⟨47,3,[2]⟩,⟨55,3,[2]⟩,⟨63,3,[1,2]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 191613217672002175724645725820399156261420524464916200264889501323440177693660540373814370288634075939593319264735437870474661902307446833935193279077741677370737304986639261710982085592134389284720285543343031431258897501060403279118453074324053455180858081224059894394623369799566137281953908549704839537810105992413369998222516757586291639468781860665339424066454919823050251599523595099933717547721301465708011961342753800776933895744032930653991211021421235624070276174634576410174724230864608880552585253729605187972280494964556495420913706501164507176917205013)] 9 19505870453148144401771411459)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 4, 1362623977412669760845716658344075032544347085095145995915429049217240768669408942099664144733727293965382302516652209882482886332437)] 2 129055),(Sparse.frame 125 [(9007199254740992, 8, 5531752638252812999321649104022853088240713494793470370261701339010658152144464847546078300697416140678149182798791456948822809704138058265604789523621430234123062538710200942320167939759936058656809061999615914649596969135141931147269628599219472111432664793502878368453099110421)] 2 129079),(Sparse.frame 126 [(4503599627370496, 16, 893540210940717289260433467861502790945657892539013022051153281405893130250382301301084231180631887340919435068866550691788866287931340207346998018833494234790224178604073892724717001923195399435198188017817680194792968286457056695713219866349225131412205913972220895383156025771291680793160279655622507079832279977053506841041993058989149330286267639456590658701232791115279107291449920178132016141755160685168530805856893282318029555671838832292377296395373084465545470048003671035536466605290179796668763123998842516393069859294160373660572913647637)] 5 1108780364412959),(Sparse.frame 127 [(1125899906842624, 17, 191613217672002175724645725820399156261420524464916200264889501323440177693660540373814370288634075939593319264735437870474661902307446833935193279077741677370737304986639261710982085592134389284720285543343031431258897501060403279118453074324053455180858081224059894394623369799566137281953908549704839537810105992413369998222516757586291639468781860665339424066454919823050251599523595099933717547721301465708011961342753800776933895744032930653991211021421235624070276174634576410174724230864608880552585253729605187972280494964556495420913706501164507176917205013)] 7 4650561917578731632655)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 185 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 89 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R10152

namespace NOTTKernel.R10152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10152
