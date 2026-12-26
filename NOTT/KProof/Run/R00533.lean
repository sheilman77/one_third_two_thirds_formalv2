import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021930727076,[],[[78580311998100000,4,1,2],[36049211487590000,7,2,3],[27424441228700000,4,4,5],[1404660274140000000000,5,3,5],[19797626105340000,7,5,6],[195060843429800000,6,6],[31329610110000000,1,0],[31329610110000000,1,1],[31329610110000000,1,2],[31329610110000000,1,3],[31329610110000000,1,4],[31329610110000000,1,5],[31329610110000000,1,6]]⟩
def wire : List Int := ((([7,3,-14416295984342,33,0,0,0,2029745628504,0,0,1,1,1,5057959141531,0,1,0,-3028213513027,2,1,1,1203568073593,0,1,0,826177554911,3,2,1,4231781586620,0,2,2,-6056427026054,1,1652355109822,5,2,1,1282498533084,0,1,1,7550921216894,7,3,1,456320978173] ++ [0,2,5,2478532664733,3,11326381825341,9,2,1,5850426780999,0,1,1,-1584935278936,11,3,1,5024249226088,0,2,9,2478532664733,3,-2377402918404,13,3,1,2094931165767,0,2,9,11266486845696,5,-2437297898049,15,4,1,1268753610856,0,3,13,3304710219644,11,15021982460928,7,-3249730530732,18,2]) ++ ([1,906225707081,0,1,2,594684733024,19,3,1,3934439220108,0,2,18,-9084640539081,3,892027099536,23,4,1,158978611661,0,2,19,15101842433788,7,1189369466048,27,4,1,4726906859576,0,2,19,-3169870557872,11,1189369466048,31,5,1,971411244344,0,3,27,18777478076160,23,-4062163163415,15,1486711832560] ++ [45,4,1,1278905290587,0,1,13,3264103500720,47,5,1,452727735676,0,2,45,4130887774555,15,4080129375900,63,6,1,155385369164,0,2,47,1784054199072,31,4896155251080,65,2,1,4902573772367,0,1,1,310770738328,67,3,1,4076396217456,0,2,65,2478532664733,3,466156107492,69,3])) ++ (([1,1127113163920,0,2,65,11326381825341,5,466156107492,71,4,1,300935609009,0,3,69,3304710219644,67,15101842433788,7,621541476656,73,3,1,5695041411835,0,2,65,-2377402918404,9,466156107492,75,4,1,4868863856924,0,3,73,3304710219644,67,-3169870557872,11,621541476656,77,4,1,1939545796603,0,3] ++ [73,15021982460928,69,-3249730530732,13,621541476656,79,5,1,1113368241692,0,4,77,4130887774555,75,18777478076160,71,-4062163163415,15,776926845820,83,4,1,3779053850944,0,2,67,1189369466048,19,621541476656,87,5,1,3593242497,0,3,83,18877303042235,71,1486711832560,23,776926845820,91,5,1,4571521490412,0,3]) ++ ([83,-3962338197340,75,1486711832560,27,776926845820,95,6,1,816025875180,0,4,91,22532973691392,87,-4874595796098,79,1784054199072,31,932312214984,109,5,1,1123519921423,0,2,77,4080129375900,45,776926845820,111,6,1,297342366512,0,3,109,4957065329466,79,4896155251080,47,932312214984,127,7,1,0,0,3] ++ [111,2081396565584,95,5712181126260,63,1087697584148])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111,127],33,127,-14416295984342,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2029745628504,0,8900013996228,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111,127]⟩] (HAppend.hAppend [⟨1,5057959141531,0,12833335523657,[(0, -3028213513027)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111,127]⟩] [⟨2,1203568073593,0,8073836441317,[(0, 826177554911)],[2,3,7,11,15,18,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4231781586620,0,14130263467371,[(2, -6056427026054),(1, 1652355109822)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1282498533084,0,5282414306763,[(1, 7550921216894)],[5,7,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,456320978173,0,2803881642030,[(5, 2478532664733),(3, 11326381825341)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,5850426780999,0,21523078224460,[(1, -1584935278936)],[9,11,13,15,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5024249226088,0,21973863620048,[(9, 2478532664733),(3, -2377402918404)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2094931165767,0,10256591378764,[(9, 11266486845696),(5, -2437297898049)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1268753610856,0,6951881159120,[(13, 3304710219644),(11, 15021982460928),(7, -3249730530732)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,906225707081,0,7631714070689,[(2, 594684733024)],[18,19,23,27,31,63,83,87,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨11,3934439220108,0,16716354609770,[(18, -9084640539081),(3, 892027099536)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,158978611661,0,1614512175982,[(19, 15101842433788),(7, 1189369466048)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4726906859576,0,24761330911388,[(19, -3169870557872),(11, 1189369466048)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,971411244344,0,5983852835228,[(27, 18777478076160),(23, -4062163163415),(15, 1486711832560)],[31,63,95,127]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,1278905290587,0,7002639557775,[(13, 3264103500720)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,452727735676,0,2871751783220,[(45, 4130887774555),(15, 4080129375900)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,155385369164,0,1087697584148,[(47, 1784054199072),(31, 4896155251080)],[63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,4902573772367,0,16955389207707,[(1, 310770738328)],[65,67,69,71,73,75,77,79,83,87,91,95,109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4076396217456,0,17426139596510,[(65, 2478532664733),(3, 466156107492)],[67,71,75,79,83,87,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,1127113163920,0,5629007382366,[(65, 11326381825341),(5, 466156107492)],[69,71,77,79,87,95,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,300935609009,0,2324297162722,[(69, 3304710219644),(67, 15101842433788),(7, 621541476656)],[71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,5695041411835,0,26130422052147,[(65, -2377402918404),(9, 466156107492)],[73,75,77,79,91,95,109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,4868863856924,0,25755029892824,[(73, 3304710219644),(67, -3169870557872),(11, 621541476656)],[75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,1939545796603,0,11108439591219,[(73, 15021982460928),(69, -3249730530732),(13, 621541476656)],[77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,1113368241692,0,6977551816664,[(77, 4130887774555),(75, 18777478076160),(71, -4062163163415),(15, 776926845820)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,3779053850944,0,19714888372397,[(67, 1189369466048),(19, 621541476656)],[83,87,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3593242497,0,837585330162,[(83, 18877303042235),(71, 1486711832560),(23, 776926845820)],[87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,4571521490412,0,28245154817652,[(83, -3962338197340),(75, 1486711832560),(27, 776926845820)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,816025875180,0,5712181126260,[(91, 22532973691392),(87, -4874595796098),(79, 1784054199072),(31, 932312214984)],[95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨30,1123519921423,0,7038461895050,[(77, 4080129375900),(45, 776926845820)],[109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨31,297342366512,0,2081396565584,[(109, 4957065329466),(79, 4896155251080),(47, 932312214984)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(111, 2081396565584),(95, 5712181126260),(63, 1087697584148)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111]⟩
def initial : Sparse.Cells := [(32, 168, 431757330665388),(31, 48, 1102809736623),(30, 8, -36146483909023),(29, 90, -203557275813108),(28, 20, -370119003833050),(27, 20, -27524385239425),(26, 6, -99463580773692),(25, 30, -130839104642178),(24, 6, -48615476748370),(23, 8, -145016008664386),(22, 2, -38074430346258),(21, 8, -30817802466511),(20, 2, -15234789106683),(19, 3, -49161593722356),(18, 1, -17133738759041),(17, 30, -12422467293999),(16, 10, -27775904030144),(15, 2, -13565637107693),(14, 20, -100410210276175),(13, 6, -118420640946332),(12, 6, -27062075988032),(11, 3, -55734719879448),(10, 1, -12995433696407),(9, 8, -55113077478761),(8, 2, -20093844109133),(7, 3, -56744417791412),(6, 1, -19029444776305),(5, 3, -20200991808092),(4, 1, -9893588280475),(3, 2, -35438699843032),(2, 1, -13590118429431),(1, 1, -17444509497369),(0, 1, -14416295984342)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,17,[]⟩,⟨2,22,[]⟩,⟨3,12,[]⟩]
def batchB003 : List Choice := [⟨5,48,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩]
def batchB018 : List Choice := [⟨67,0,[]⟩,⟨69,8,[]⟩,⟨71,4,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB018))⟩
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB018))
end NOTTKernel.R00533

namespace NOTTKernel.R00533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00533
