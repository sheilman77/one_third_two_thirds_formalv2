import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002835205196,[],[[632016944570500000,0,1,2],[41835977762000000,0,3,4],[131259041060200000,0,4,5],[171166888943400000,0,5,6],[196914479470000,7,4,5],[2021706392930000000,1,6],[157544187110000,7,5,6],[4050293140000000,1,0],[4050293140000000,1,1],[4050293140000000,1,2],[4050293140000000,1,3],[4050293140000000,1,4],[4050293140000000,1,5]]⟩
def wire : List Int := (([7,5,-4947990949058,26,0,0,0,204600815175,0,0,1,1,0,204195785861,0,1,0,405029314,2,1,0,204195785861,0,1,0,405029314,3,2,0,203790756547,0,2,2,810058628,1,810058628,5,2,1,207706517318,0,1,1,6313147982791,7,3,1,212195797392] ++ ([0,2,5,-13467840222,3,-25215122535,9,2,1,203790756547,0,1,1,810058628,11,3,1,203385727233,0,2,9,1215087942,3,1215087942,13,3,1,207301488004,0,2,9,6309637251334,5,1215087942,15,4,1,211790768078,0,3,13,-17957120296,11,-33620163380,7,1620117256,23,4] ++ [1,187205010744,0,1,7,518322924212,31,5,1,186799981430,0,2,23,2025146570,15,124953933240,39,4,1,211812036544,0,1,7,1314125453994,47,5,1,211407007230,0,2,39,2025146570,15,1314509214842,55,5,1,186821249896,0,2,39,543313710860,23,1918804240,63,6,1,186416220582])) ++ ([0,3,55,2430175884,47,149944719888,31,2302565088,69,3,1,21290296736,0,1,5,2270917551180,71,4,1,25779576810,0,2,69,-17957120296,7,2457333771762,77,4,1,20885267422,0,2,69,1620117256,13,2457333771762,79,5,1,25374547496,0,3,77,-22446400370,71,2025146570,15,2643749992344] ++ ([87,5,1,788790162,0,2,71,543313710860,23,2643749992344,95,6,1,383760848,0,3,87,2430175884,79,149944719888,31,2830166212926,103,5,1,25395815962,0,2,71,1314509214842,39,932081102910,111,6,1,24990786648,0,3,103,2430175884,79,1314892975690,47,1118497323492,119,6,1,405029314] ++ [0,3,103,568304497508,87,2302565088,55,1118497323492,127,7,1,0,0,4,119,2835205198,111,174935506536,95,2686325936,63,1304913544074])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127],26,127,-4947990949058,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,204600815175,0,1400980054906,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,204195785861,0,1400575025592,[(0, 405029314)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] [⟨2,204195785861,0,1400575025592,[(0, 405029314)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,203790756547,0,1399764966964,[(2, 810058628),(1, 810058628)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,207706517318,0,1415428010048,[(1, 6313147982791)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,212195797392,0,1433790159658,[(5, -13467840222),(3, -25215122535)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,203790756547,0,1399764966964,[(1, 810058628)],[9,11,13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,203385727233,0,1398549879022,[(9, 1215087942),(3, 1215087942)],[11,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,207301488004,0,1414212922106,[(9, 6309637251334),(5, 1215087942)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,211790768078,0,1432170042402,[(13, -17957120296),(11, -33620163380),(7, 1620117256)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,187205010744,0,1123251332930,[(7, 518322924212)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,186799981430,0,1307216109162,[(23, 2025146570),(15, 124953933240)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,211812036544,0,1109446785330,[(7, 1314125453994)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,211407007230,0,1293432830028,[(39, 2025146570),(15, 1314509214842)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,186821249896,0,1121332528690,[(39, 543313710860),(23, 1918804240)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,186416220582,0,1304913544074,[(55, 2430175884),(47, 149944719888),(31, 2302565088)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,21290296736,0,131804762710,[(5, 2270917551180)],[69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,25779576810,0,154656192394,[(69, -17957120296),(7, 2457333771762)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,20885267422,0,130184645454,[(69, 1620117256),(13, 2457333771762)],[77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,25374547496,0,152631045824,[(77, -22446400370),(71, 2025146570),(15, 2643749992344)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,788790162,0,5116501820,[(71, 543313710860),(23, 2643749992344)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,383760848,0,2686325936,[(87, 2430175884),(79, 149944719888),(31, 2830166212926)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,25395815962,0,177365682420,[(71, 1314509214842),(39, 932081102910)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,24990786648,0,174935506536,[(103, 2430175884),(79, 1314892975690),(47, 1118497323492)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,405029314,0,2835205198,[(103, 568304497508),(87, 2302565088),(55, 1118497323492)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 2835205198),(111, 174935506536),(95, 2686325936),(63, 1304913544074)],[127]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(25, 114, 66971395503468),(24, 20, 11924127333802),(23, 33, 36830030452608),(22, 7, 5803404850343),(21, 33, 25943131620218),(20, 7, 5466221913371),(19, 15, 13940957303120),(18, 3, 11282405816214),(17, 4, 2398636064740),(16, 1, 3636479614227),(15, 28, -50181697712768),(14, 6, -10050732809036),(13, 11, -14958208125805),(12, 3, -4649511382495),(11, 11, -26862057967967),(10, 3, -7036918971841),(9, 8, -20830845901756),(8, 2, 2729638541207),(7, 3, -14836682319522),(6, 1, -4946775861116),(5, 3, -8591887744477),(4, 1, 1365562063047),(3, 2, -9893551722232),(2, 1, -4947585919744),(1, 1, -4947585919744),(0, 1, -4947990949058)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,6,[]⟩,⟨7,26,[9,12,15,22,25]⟩,⟨9,38,[9,10,37]⟩]
def hB003P00000_1 : List Nat := [1,2,3,4,5,13,15,18,20,21,22,29,31,34,36,37,38,40,44,46,49,51,52,54,55,57,59,60,63,64,66,68,74,76,79,80,82,83,85,87,88,91,92,94]
def hB003P00000_2 : List Nat := [100,102,103,106,107,109,113,114,117,118,120,126,128,129,132,133,135,139,140,143,144]
def batchB003 : List Choice := [⟨11,145,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨13,5,[]⟩,⟨15,9,[8]⟩,⟨23,25,[1,4,5,8,10,11,16,17,18,21,23,24]⟩,⟨31,6,[4,5]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,5,[1,4]⟩,⟨63,2,[1]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 9, 1032963058048158230280881946382177323710070998613422293295445896611176546186997398568008911841230139022650785143995677887870156034014174890982295842000365589435579353106387169456316471796536802350140497496683189616337485652941866242450881367703789056974095333889534794543674025767959277864337433)] 5 1108711577778187)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 8, 10869296180388093822788030340662819995732662047522218437148257235293013301382461056386534136855469424238598359167602084567174743570256165627085636183790240073538426055178959961399858661414313170127326942679921036734665518645497666562874868925891390959695174925049881)] 3 264337439),(Sparse.frame 125 [(1125899906842624, 8, 153546185230827277678798235119468034193349479796647599488897081324153500756073300597223389520218678685993265987802862115813307314479681827770196057080429738444773962498296404089429024953178578170691330447078024926020462017246561492066193017625434342082101543579041817)] 3 264337439),(Sparse.frame 126 [(1125899906842624, 9, 129585724049988586383360512709847473800086317697739197244009835774946694447125197611253043590515932861147763346477293240345540395645065584186616330171574287578741365040952795540330311504081107969060871645178495566889812239790373936183480264470914420486475558062981371018004750182859145252191545221145)] 3 264337439),(Sparse.frame 127 [(562949953421312, 9, 1032963058048158230280881946382177323710070998613422293295445896611176546186997398568008911841230139022650785143995677887870156034014174890982295842000365589435579353106387169456316471796536802350140497496683189616337485652941866242450881367703789056974095333889534794543674025767959277864337433)] 4 541363075087)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 145 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R01359

namespace NOTTKernel.R01359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01359
