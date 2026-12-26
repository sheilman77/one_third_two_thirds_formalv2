import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,1,7,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023270172582,[],[[71407652831100000,4,1,2],[31730505679680000,7,2,3],[30504434172310000,7,3,4],[153103796270000000,1,5],[16717760101880000000,1,6],[1381991717412000000000,5,4,6],[33243103690000000,1,0],[33243103690000000,1,1],[33243103690000000,1,2],[33243103690000000,1,3],[33243103690000000,1,4]]⟩
def wire : List Int := (([7,3,-11810140432265,32,0,0,0,1755692712918,0,0,1,1,1,4733194321245,0,1,0,-2977501608327,2,1,1,986307102977,0,1,0,769385609941,3,2,1,3963808711304,0,2,2,-5955003216654,1,1538771219882,5,2,1,1430249481290,0,1,1,6605889679910,7,3,1,660863871349] ++ ([0,2,5,2308156829823,3,9908834519865,9,2,1,4094289450261,0,1,1,1277809741968,11,3,1,3324903840320,0,2,9,2308156829823,3,1916714612952,13,3,1,791344610306,0,2,9,9908834519865,5,1916714612952,15,4,1,21959000365,0,3,13,3077542439764,11,13211779359820,7,2555619483936,17,2] ++ [1,5016329993283,0,1,1,-566271344076,19,3,1,4246944383342,0,2,17,2308156829823,3,-849407016114,21,3,1,1713385153328,0,2,17,9908834519865,5,-849407016114,23,4,1,943999543387,0,3,21,3077542439764,19,13211779359820,7,-1132542688152,25,3,1,4377425122299,0,2,17,1916714612952,9,-849407016114])) ++ (([27,4,1,3608039512358,0,3,25,3077542439764,19,2555619483936,11,-1132542688152,29,4,1,1074480282344,0,3,25,13211779359820,21,2555619483936,13,-1132542688152,31,5,1,305094672403,0,4,29,3846928049705,27,16514724199775,23,3194524354920,15,-1415678360190,39,4,1,645553491722,0,1,7,61241518508,47,5] ++ [1,6648620738,0,2,39,3194524354920,15,76551898135,55,5,1,928689163760,0,2,39,-1415678360190,23,76551898135,63,6,1,289784292776,0,3,55,3833429225904,47,-1698814032228,31,91862277762,81,3,1,4726545700507,0,1,17,869352878328,83,4,1,3957160090566,0,2,81,3077542439764,19,1159137171104]) ++ ([85,4,1,1423600860552,0,2,81,13211779359820,21,1159137171104,87,5,1,654215250611,0,3,85,3846928049705,83,16514724199775,23,1448921463880,89,4,1,4087640829523,0,2,81,2555619483936,25,1159137171104,91,5,1,3318255219582,0,3,89,3846928049705,83,3194524354920,27,1448921463880,93,5,1,784695989568] ++ [0,3,89,16514724199775,85,3194524354920,29,1448921463880,95,6,1,15310379627,0,4,93,4616313659646,91,19817669039730,87,3833429225904,31,1738705756656,119,6,1,638904870984,0,2,87,91862277762,55,1738705756656,127,7,1,0,0,3,119,4472334096888,95,107172657389,63,2028490049432])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,81,83,85,87,89,91,93,95,119,127],32,127,-11810140432265,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1755692712918,0,7685064312427,[],[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,81,83,85,87,89,91,93,95,119,127]⟩] (HAppend.hAppend [⟨1,4733194321245,0,11875893909008,[(0, -2977501608327)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,81,83,85,87,89,91,93,95,119,127]⟩] [⟨2,986307102977,0,6915678702486,[(0, 769385609941)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3963808711304,0,12870681919140,[(2, -5955003216654),(1, 1538771219882)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1430249481290,0,5270004229098,[(1, 6605889679910)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,660863871349,0,2961847399275,[(5, 2308156829823),(3, 9908834519865)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4094289450261,0,13392604874968,[(1, 1277809741968)],[9,11,13,15,25,27,29,31,47,63,89,91,93,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3324903840320,0,13618007275159,[(9, 2308156829823),(3, 1916714612952)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,791344610306,0,3483770355103,[(9, 9908834519865),(5, 1916714612952)],[13,15,29,31,47,63,93,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,21959000365,0,406227915339,[(13, 3077542439764),(11, 13211779359820),(7, 2555619483936)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,5016329993283,0,18026779728594,[(1, -566271344076)],[17,19,21,23,25,27,29,31,55,63,81,83,85,87,89,91,93,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,4246944383342,0,18252182128785,[(17, 2308156829823),(3, -849407016114)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1713385153328,0,8117945208729,[(17, 9908834519865),(5, -849407016114)],[21,23,29,31,55,63,85,87,93,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,943999543387,0,5040402768965,[(21, 3077542439764),(19, 13211779359820),(7, -1132542688152)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,4377425122299,0,18904585823570,[(17, 1916714612952),(9, -849407016114)],[25,27,29,31,63,89,91,93,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3608039512358,0,18360602613820,[(25, 3077542439764),(19, 2555619483936),(11, -1132542688152)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1074480282344,0,5692806463750,[(25, 13211779359820),(21, 2555619483936),(13, -1132542688152)],[29,31,63,93,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,305094672403,0,1845878414045,[(29, 3846928049705),(27, 16514724199775),(23, 3194524354920),(15, -1415678360190)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,645553491722,0,3524200372124,[(7, 61241518508)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6648620738,0,329676017204,[(39, 3194524354920),(15, 76551898135)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,928689163760,0,5861919275336,[(39, -1415678360190),(23, 76551898135)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,289784292776,0,2028490049432,[(55, 3833429225904),(47, -1698814032228),(31, 91862277762)],[63,127]⟩] (List.replicate 17 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4726545700507,0,20999309292818,[(17, 869352878328)],[81,83,85,87,89,91,93,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨23,3957160090566,0,20455326083068,[(81, 3077542439764),(19, 1159137171104)],[83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1423600860552,0,7787529932998,[(81, 13211779359820),(21, 1159137171104)],[85,87,93,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,654215250611,0,3940601883293,[(85, 3846928049705),(83, 16514724199775),(23, 1448921463880)],[87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,4087640829523,0,21238210516810,[(81, 2555619483936),(25, 1159137171104)],[89,91,93,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,3318255219582,0,19924841697119,[(89, 3846928049705),(83, 3194524354920),(27, 1448921463880)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,784695989568,0,4723486317035,[(89, 16514724199775),(85, 3194524354920),(29, 1448921463880)],[93,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,15310379627,0,107172657389,[(93, 4616313659646),(91, 19817669039730),(87, 3833429225904),(31, 1738705756656)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,638904870984,0,4472334096888,[(87, 91862277762),(55, 1738705756656)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(119, 4472334096888),(95, 107172657389),(63, 2028490049432)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,81,83,85,87,89,91,93,95,119]⟩
def initial : Sparse.Cells := [(31, 150, 440494296818650),(30, 26, -43152647877108),(29, 72, 294407834532602),(28, 12, -5885574908530),(27, 15, -154389854855760),(26, 3, -37407104766650),(25, 15, -10531696531326),(24, 3, -13430745045911),(23, 4, -52918806000025),(22, 1, -14484560506340),(21, 52, -40239490258404),(20, 11, -53124648835428),(19, 11, -16243027114548),(18, 3, -16116830795293),(17, 30, 2891550228276),(16, 6, -22868999543334),(15, 8, -99974197368920),(14, 2, -27796438086454),(13, 8, -33373198144645),(12, 2, -14476238241599),(11, 3, -44989199446761),(10, 1, -15353913384668),(9, 8, -10322184569095),(8, 2, -9866035526489),(7, 3, -37612875102585),(6, 1, -13509832298624),(5, 3, -16300555350817),(4, 1, -8181752360682),(3, 2, -30244628859688),(2, 1, -11040754822324),(1, 1, -14787642040592),(0, 1, -11810140432265)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,11,[]⟩,⟨3,6,[]⟩,⟨5,30,[]⟩,⟨7,14,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]
def batchB017 : List Choice := [⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨81,0,[]⟩,⟨83,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨89,0,[]⟩,⟨91,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB017)⟩
end NOTTKernel.R00401

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00401

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00401

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00401

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00401

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00401

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB017)
end NOTTKernel.R00401

namespace NOTTKernel.R00401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,1,7,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00401
