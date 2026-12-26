import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,71],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099999999999,[],[[182522462631100000,4,1,2],[30068853236330000,7,5,6],[2043693843422000000000,5,6,7],[1080502363211000,12,4,6],[102184692171100000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-15077924528122,27,0,0,0,2276570196215,0,0,1,1,1,2396946549011,0,1,0,-120376352796,2,1,1,305969217109,0,1,0,1970600979106,3,2,1,426345569905,0,2,2,-240752705592,1,3941201958212,5,2,1,6867850013138,0,1,1,-8941806928254,7,3,1,4897249034032] ++ ([0,2,5,5911802937318,3,-13412710392381,11,3,1,413845569905,0,1,3,37500000000,15,4,1,4884749034032,0,2,11,-17883613856508,7,50000000000,21,3,1,5774847649927,0,1,5,3279007089633,23,4,1,3804246670821,0,2,21,7882403916424,7,4372009452844,31,5,1,3791746670821,0,2] ++ [23,62500000000,15,5465011816055,47,5,1,1118002363211,0,1,15,18833733354105,63,6,1,25000000000,0,2,47,6558014179266,31,22600480024926,69,3,1,6855350013138,0,1,5,37500000000,71,4,1,4884749034032,0,2,69,7882403916424,7,50000000000,79,5,1,4872249034032,0,2,71,62500000000])) ++ ([15,62500000000,85,4,1,5762347649927,0,2,69,4372009452844,21,50000000000,87,5,1,3791746670821,0,3,85,9853004895530,71,5465011816055,23,62500000000,95,6,1,3779246670821,0,3,87,75000000000,79,6558014179266,31,75000000000,111,6,1,1105502363211,0,2,79,22600480024926,47,75000000000,127,7] ++ ([1,12500000000,0,3,111,7651016542477,95,26367226695747,63,87500000000,199,5,1,4872249034032,0,1,71,62500000000,207,6,1,4859749034032,0,2,199,75000000000,79,75000000000,215,6,1,3779246670821,0,2,199,6558014179266,87,75000000000,223,7,1,3766746670821,0,3,215,87500000000,207,7651016542477] ++ [95,87500000000,239,7,1,1093002363211,0,2,207,26367226695747,111,87500000000,255,8,1,0,0,3,239,8744018905688,223,30133973366568,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255],27,255,-15077924528122,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2276570196215,0,9462981950377,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2396946549011,0,11674335635075,[(0, -120376352796)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] [⟨2,305969217109,0,7492380971271,[(0, 1970600979106)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,426345569905,0,7733133676863,[(2, -240752705592),(1, 3941201958212)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6867850013138,0,31541050470689,[(1, -8941806928254)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4897249034032,0,25629247533371,[(5, 5911802937318),(3, -13412710392381)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,413845569905,0,7695633676863,[(3, 37500000000)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4884749034032,0,25579247533371,[(11, -17883613856508),(7, 50000000000)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5774847649927,0,30732883941350,[(5, 3279007089633)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3804246670821,0,22850480024926,[(21, 7882403916424),(7, 4372009452844)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3791746670821,0,22787980024926,[(23, 62500000000),(15, 5465011816055)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1118002363211,0,6745514179266,[(15, 18833733354105)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,25000000000,0,187500000000,[(47, 6558014179266),(31, 22600480024926)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,6855350013138,0,38296400483827,[(5, 37500000000)],[69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4884749034032,0,30413996567403,[(69, 7882403916424),(7, 50000000000)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4872249034032,0,30351496567403,[(71, 62500000000),(15, 62500000000)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,5762347649927,0,36395231591277,[(69, 4372009452844),(21, 50000000000)],[85,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3791746670821,0,26542226695747,[(85, 9853004895530),(71, 5465011816055),(23, 62500000000)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3779246670821,0,26467226695747,[(87, 75000000000),(79, 6558014179266),(31, 75000000000)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1105502363211,0,7751016542477,[(79, 22600480024926),(47, 75000000000)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,12500000000,0,100000000000,[(111, 7651016542477),(95, 26367226695747),(63, 87500000000)],[127,255]⟩] (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨21,4872249034032,0,35186245601435,[(71, 62500000000)],[199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,4859749034032,0,35111245601435,[(199, 75000000000),(79, 75000000000)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3779246670821,0,30221473366568,[(199, 6558014179266),(87, 75000000000)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3766746670821,0,30133973366568,[(215, 87500000000),(207, 7651016542477),(95, 87500000000)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1093002363211,0,8744018905688,[(207, 26367226695747),(111, 87500000000)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 8744018905688),(223, 30133973366568),(127, 100000000000)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(26, 138, 1356020064708811),(25, 27, -2309291313244),(24, 55, -889067072946627),(23, 14, -212473364035392),(22, 13, -299477013177616),(21, 4, -85479104726678),(20, 56, 348339383353866),(19, 14, -46831225180339),(18, 28, -480254910785820),(17, 10, -153976316025778),(16, 2, -40541699075867),(15, 9, -214972908450938),(14, 4, -85729104726678),(13, 1, -24102607809172),(12, 14, 28803940244431),(11, 5, -35637636953735),(10, 9, -171752813922498),(9, 4, -69521569278513),(8, 1, -20861100719539),(7, 5, -129806303724260),(6, 2, -24530175177314),(5, 3, -69658900833930),(4, 1, -24140107809172),(3, 2, -24605175177314),(2, 1, -13107323549016),(1, 1, -15198300880918),(0, 1, -15077924528122)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,13,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07096

namespace NOTTKernel.R07096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07096

namespace NOTTKernel.R07096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07096

namespace NOTTKernel.R07096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07096

namespace NOTTKernel.R07096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07096

namespace NOTTKernel.R07096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07096

namespace NOTTKernel.R07096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,71],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07096
