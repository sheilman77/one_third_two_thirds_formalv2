import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033932816520,[],[[131543165799800000,4,3,4],[42844483460470000,7,4,5],[1199132519730000000,1,6],[22323192676460000000,1,7],[2056370680466000000000,5,5,7],[42416020650000000,1,0],[42416020650000000,1,1],[42416020650000000,1,2],[42416020650000000,1,3],[42416020650000000,1,4],[42416020650000000,1,5]]⟩
def wire : List Int := (([8,2,-20081732919630,30,0,0,0,2377682132007,0,0,1,1,0,2469203954645,0,1,0,-91521822638,2,1,1,2373440529942,0,1,0,4241602065,3,2,1,5586232669456,0,2,2,-6425584279028,1,-6234057429622,5,2,1,2464962352580,0,1,1,8483204130,7,3,1,5677754492094] ++ ([0,2,5,-9638376418542,3,-274565467914,9,2,1,1053767269880,0,1,1,2830873369530,11,3,1,4170795984691,0,2,9,-9351086144433,3,4246310054295,13,3,1,1049525667815,0,2,9,12724806195,5,4246310054295,15,4,1,4262317807329,0,3,13,-12851168558056,11,-366087290552,7,5661746739060,23,4] ++ [1,1543833140868,0,1,7,16535685404904,31,5,1,128396456103,0,2,23,7077183423825,15,20669606756130,35,3,1,5753698052506,0,1,3,-502396149150,39,4,1,5845219875144,0,2,35,-366087290552,7,-669861532200,43,4,1,4338261367741,0,2,35,5661746739060,11,-669861532200,47,5,1,4429783190379])) ++ (([0,3,43,-457609113190,39,7077183423825,15,-837326915250,55,5,1,1711298523918,0,2,39,20669606756130,23,-837326915250,63,6,1,295861839153,0,3,55,8492620108590,47,24803528107356,31,-1004792298300,71,4,1,5557841240121,0,1,7,479653007892,79,5,1,4142404555356,0,2,71,7077183423825,15,599566259865] ++ [87,5,1,1423919888895,0,2,71,20669606756130,23,599566259865,95,6,1,8483204130,0,3,87,8492620108590,79,24803528107356,31,719479511838,103,5,1,5725306623171,0,2,71,-837326915250,39,599566259865,111,6,1,4309869938406,0,3,103,8492620108590,79,-1004792298300,47,719479511838,119,6,1,1591385271945]) ++ ([0,3,103,24803528107356,87,-1004792298300,55,719479511838,127,7,1,175948587180,0,4,119,9908056793355,111,28937449458582,95,-1172257681350,63,839392763811,183,6,1,1535349936738,0,1,55,1055691523080,191,7,1,119913251973,0,2,183,9908056793355,63,1231640110260,247,7,1,1415436684765,0,2,183,839392763811] ++ [119,1231640110260,255,8,1,0,0,3,247,11323493478120,191,959306015784,127,1407588697440])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255],30,255,-20081732919630,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2377682132007,0,11525325079089,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2469203954645,0,11616846901727,[(0, -91521822638)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,2373440529942,0,17867529609715,[(0, 4241602065)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5586232669456,0,24293113888743,[(2, -6425584279028),(1, -6234057429622)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2464962352580,0,13019558780297,[(1, 8483204130)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5677754492094,0,24567679356657,[(5, -9638376418542),(3, -274565467914)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1053767269880,0,8785973532197,[(1, 2830873369530)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4170795984691,0,21258329993506,[(9, -9351086144433),(3, 4246310054295)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1049525667815,0,8773248726002,[(9, 12724806195),(5, 4246310054295)],[13,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4262317807329,0,21624417284058,[(13, -12851168558056),(11, -366087290552),(7, 5661746739060)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1543833140868,0,8031993951753,[(7, 16535685404904)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,128396456103,0,954810527928,[(23, 7077183423825),(15, 20669606756130)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5753698052506,0,30987085700212,[(3, -502396149150)],[35,39,43,47,55,63,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5845219875144,0,31353172990764,[(35, -366087290552),(7, -669861532200)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4338261367741,0,26536865120210,[(35, 5661746739060),(11, -669861532200)],[43,47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4429783190379,0,26994474233400,[(43, -457609113190),(39, 7077183423825),(15, -837326915250)],[47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1711298523918,0,10683566234634,[(39, 20669606756130),(23, -837326915250)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,295861839153,0,2190946126044,[(55, 8492620108590),(47, 24803528107356),(31, -1004792298300)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5557841240121,0,29397557880810,[(7, 479653007892)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4142404555356,0,25038859123446,[(71, 7077183423825),(15, 599566259865)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1423919888895,0,8727951124680,[(71, 20669606756130),(23, 599566259865)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,8483204130,0,235331016090,[(87, 8492620108590),(79, 24803528107356),(31, 719479511838)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5725306623171,0,36119173598151,[(71, -837326915250),(39, 599566259865)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4309869938406,0,30345038156022,[(103, 8492620108590),(79, -1004792298300),(47, 719479511838)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1591385271945,0,11315645490795,[(103, 24803528107356),(87, -1004792298300),(55, 719479511838)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,175948587180,0,1407588697440,[(119, 9908056793355),(111, 28937449458582),(95, -1172257681350),(63, 839392763811)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1535349936738,0,10867362809139,[(55, 1055691523080)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,119913251973,0,959306015784,[(183, 9908056793355),(63, 1231640110260)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨28,1415436684765,0,11323493478120,[(183, 839392763811),(119, 1231640110260)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 11323493478120),(191, 959306015784),(127, 1407588697440)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(29, 199, 649197759794400),(28, 30, -177995524773941),(27, 45, 19979276016762),(26, 8, -64293631132217),(25, 124, 249799435015139),(24, 22, -147513118177932),(23, 37, -831321826830322),(22, 8, -221257462989218),(21, 28, -17700585303677),(20, 6, -51671799035609),(19, 11, -253233005945949),(18, 3, -81823707637315),(17, 37, -40562231277481),(16, 8, -72739163316857),(15, 18, -426670234695659),(14, 5, -115712506362327),(13, 5, -139919605905478),(12, 2, -53915180066783),(11, 11, -44504584784793),(10, 3, -33655610446279),(9, 8, -197437378659029),(8, 2, -33248118050386),(7, 3, -71111235177064),(6, 1, -17342381372738),(5, 3, -83262666660991),(4, 1, -20164771538138),(3, 2, -52910387768483),(2, 1, -20077491317565),(1, 1, -20173254742268),(0, 1, -20081732919630)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,10,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,24,[6,7,8]⟩]
def batchB009 : List Choice := [⟨31,37,[1,2,3,4,5,6,16,21,26,27,31]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R04247

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04247

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04247

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04247

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04247

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04247

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R04247

namespace NOTTKernel.R04247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04247
