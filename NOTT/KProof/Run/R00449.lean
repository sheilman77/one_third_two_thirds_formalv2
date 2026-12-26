import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068725261682,[],[[4741985926505000,12,2,5],[258014073495000,12,3,5],[250000000000000000000,25,6,20,157],[98178945260000000,1,0],[98178945260000000,1,1],[98178945260000000,1,2],[98178945260000000,1,3],[98178945260000000,1,4],[98178945260000000,1,5],[98178945260000000,1,6]]⟩
def wire : List Int := (([7,4,-28571680547947,26,0,0,0,5068725261682,0,0,1,1,1,5058907367156,0,1,0,9817894526,2,1,1,5058907367156,0,1,0,9817894526,3,2,1,5049089472630,0,2,2,19635789052,1,19635789052,5,2,1,307103546125,0,1,1,9503607642062,7,3,1,297285651599] ++ ([0,2,5,29453683578,3,14255411463093,9,2,1,4791075399135,0,1,1,535663936042,11,3,1,4781257504609,0,2,9,29453683578,3,803495904063,13,3,1,39271578104,0,2,9,14255411463093,5,803495904063,15,4,1,29453683578,0,3,13,39271578104,11,19007215284124,7,1071327872084,18,2] ++ [1,5049089472630,0,1,2,19635789052,19,3,1,5039271578104,0,2,18,29453683578,3,29453683578,23,4,1,287467757073,0,2,19,19007215284124,7,39271578104,27,4,1,4771439610083,0,2,19,1071327872084,11,39271578104,31,5,1,19635789052,0,3,27,23759019105155,23,1339159840105,15,49089472630])) ++ ([34,2,1,10049089472630,0,1,2,-9980364210948,35,3,1,10039271578104,0,2,34,29453683578,3,-14970546316422,39,4,1,5287467757073,0,2,35,19007215284124,7,-19960728421896,43,4,1,9771439610083,0,2,35,1071327872084,11,-19960728421896,47,5,1,5019635789052,0,3,43,23759019105155,39,1339159840105] ++ ([15,-24950910527370,50,3,1,10039271578104,0,2,34,29453683578,18,-14970546316422,51,4,1,10029453683578,0,3,50,39271578104,35,39271578104,19,-19960728421896,55,5,1,5277649862547,0,3,51,23759019105155,39,49089472630,23,-24950910527370,59,5,1,9761621715557,0,3,51,1339159840105,43,49089472630,27,-24950910527370] ++ [63,6,1,5009817894526,0,4,59,28510822926186,55,1606991808126,47,58907367156,31,-29941092632844,127,7,1,0,0,1,63,35068725261682])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,127],26,127,-28571680547947,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5068725261682,0,15532915120223,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,127]⟩] [⟨1,5058907367156,0,15523097225697,[(0, 9817894526)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,127]⟩]) (HAppend.hAppend [⟨2,5058907367156,0,20523097225697,[(0, 9817894526)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,127]⟩] (HAppend.hAppend [⟨3,5049089472630,0,20503461436645,[(2, 19635789052),(1, 19635789052)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,307103546125,0,6019489583635,[(1, 9503607642062)],[5,7,13,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,297285651599,0,6248049973552,[(5, 29453683578),(3, 14255411463093)],[7,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4791075399135,0,19471405142665,[(1, 535663936042)],[9,11,13,15,27,31,43,47,59,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4781257504609,0,24183937385592,[(9, 29453683578),(3, 803495904063)],[11,15,27,31,43,47,59,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,39271578104,0,5215993679572,[(9, 14255411463093),(5, 803495904063)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,29453683578,0,5176722101468,[(13, 39271578104),(11, 19007215284124),(7, 1071327872084)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,5049089472630,0,25503461436645,[(2, 19635789052)],[18,19,23,27,31,50,51,55,59,63,127]⟩] [⟨11,5039271578104,0,25474007753067,[(18, 29453683578),(3, 29453683578)],[19,23,27,31,51,55,59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,287467757073,0,6466792468943,[(19, 19007215284124),(7, 39271578104)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4771439610083,0,28886651733993,[(19, 1071327872084),(11, 39271578104)],[27,31,59,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,19635789052,0,5127632628838,[(27, 23759019105155),(23, 1339159840105),(15, 49089472630)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨15,10049089472630,0,55503461436645,[(2, -9980364210948)],[34,35,39,43,47,50,51,55,59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨16,10039271578104,0,55474007753067,[(34, 29453683578),(3, -14970546316422)],[35,39,43,47,51,55,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,5287467757073,0,36466792468943,[(35, 19007215284124),(7, -19960728421896)],[39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,9771439610083,0,58886651733993,[(35, 1071327872084),(11, -19960728421896)],[43,47,59,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,5019635789052,0,35127632628838,[(43, 23759019105155),(39, 1339159840105),(15, -24950910527370)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,10039271578104,0,60474007753067,[(34, 29453683578),(18, -14970546316422)],[50,51,55,59,63,127]⟩])) (HAppend.hAppend [⟨21,10029453683578,0,60434736174963,[(50, 39271578104),(35, 39271578104),(19, -19960728421896)],[51,55,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5277649862547,0,36675717069808,[(51, 23759019105155),(39, 49089472630),(23, -24950910527370)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,9761621715557,0,63579548187868,[(51, 1339159840105),(43, 49089472630),(27, -24950910527370)],[59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,5009817894526,0,35068725261682,[(59, 28510822926186),(55, 1606991808126),(47, 58907367156),(31, -29941092632844)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(63, 35068725261682)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63]⟩
def initial : Sparse.Cells := [(25, 80, 536257639902480),(24, 80, -2269240381032080),(23, 20, -922847116721540),(22, 20, -564129368480740),(21, 8, -352788012821496),(20, 2, -82025546361582),(19, 20, -593488242601140),(18, 6, -265680728146222),(17, 6, -176001291086022),(16, 3, -125538319542373),(15, 1, -38542226864369),(14, 20, -193488242601140),(13, 6, -165680728146222),(12, 6, -76001291086022),(11, 3, -85538319542373),(10, 1, -28542226864369),(9, 8, -102788012821496),(8, 2, -32025546361582),(7, 3, -83474206954413),(6, 1, -28026198717379),(5, 3, -47602432130333),(4, 1, -19058255011359),(3, 2, -57084453728738),(2, 1, -28561862653421),(1, 1, -28561862653421),(0, 1, -28571680547947)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,143,[]⟩]
def batchB001 : List Choice := [⟨2,26,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,83,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,16,[]⟩,⟨11,6,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩]
def batchB021 : List Choice := [⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB021)))⟩
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 21, 1078255521311445122606547894729673014188231322189188641809453728755644358592034571250247091958303875596870347265811536782619385837490813027391796812855026083244034489206552082569834277481756245655302702850517501045939815796130808645550221418452442601021154256050167369133008609152606341045491210678710214164982813601319111862454003838785313399510608511471797981040531758215105986534151462235521395038575006383771247168646441807875002727909248627857995930264712364920088535970885784809223268333494058460522881231083263721878325125378713411953769560963010922421100069050859638819284139418760015657894679265703976094776225638463126663173972451901290008834784809694728528024482818746251142144003633813610154310974123608209533109078174404879843264969442518739974045721)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(9007199254740992, 6, 1013069189296683855771256593222794497959006928258131720227280069391374847023874454293865619721330674704125237912667530246889082302082375831008139848291321862858743175340010438681)] 3 130054157),(Sparse.frame 125 [(18014398509481984, 6, 751511244362741871459653134428976245757102668089464618962080284150453582070610378038934694398142283327165089040276198520574035153119007545899639193944267964413338593544642277634901546905872002203991422299406361)] 2 63503),(Sparse.frame 126 [(36028797018963968, 11, 1598156442404995381175717848338253827398350777403890382613280456106899471394810190695070725288410974878775630402220977478641541544090358406484604636785640251396987076853194370503071629446195931342848659265564089898529462559951977792208719996233402988526093230319530354825772199948759216048864705759214558681283157432484149585216477641263728121267934954584811813261052873827876247608568838769606681)] 3 130070543),(Sparse.frame 127 [(36028797018963968, 21, 1078255521311445122606547894729673014188231322189188641809453728755644358592034571250247091958303875596870347265811536782619385837490813027391796812855026083244034489206552082569834277481756245655302702850517501045939815796130808645550221418452442601021154256050167369133008609152606341045491210678710214164982813601319111862454003838785313399510608511471797981040531758215105986534151462235521395038575006383771247168646441807875002727909248627857995930264712364920088535970885784809223268333494058460522881231083263721878325125378713411953769560963010922421100069050859638819284139418760015657894679265703976094776225638463126663173972451901290008834784809694728528024482818746251142144003633813610154310974123608209533109078174404879843264969442518739974045721)] 9 9598117126888162423077881863)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 143 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 47 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB021)))
end NOTTKernel.R00449

namespace NOTTKernel.R00449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00449
