import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046789483175,[],[[149412749584800000,4,4,5],[1384309124903000000000,5,5,6],[3276799657627000,12,2,5],[283982031998000,12,3,5],[178039084481250000000,25,6,20,157],[66842118820000000,1,0],[66842118820000000,1,1],[66842118820000000,1,2],[66842118820000000,1,3],[66842118820000000,1,4],[66842118820000000,1,5],[66842118820000000,1,6]]⟩
def wire : List Int := (([7,4,-19844173571570,25,0,0,0,3607571172797,0,0,1,1,1,3600886960915,0,1,0,6684211882,2,1,1,3709659442613,0,1,0,-102088269816,3,2,1,5196056837332,0,2,2,-2972794789438,1,-3190339752834,5,2,1,317403091406,0,1,1,6566967739018,7,3,1,1912572967823] ++ ([0,2,5,-4785509629251,3,9850451608527,9,2,1,3310220717035,0,1,1,581332487760,11,3,1,4905390593452,0,2,9,-4785509629251,3,871998731640,13,3,1,26736847526,0,2,9,9850451608527,5,871998731640,15,4,1,1621906723943,0,3,13,-6380679505668,11,13133935478036,7,1162664975520,18,2] ++ [1,2100075253186,0,1,2,3219168378854,19,3,1,3586472647905,0,2,18,-4459192184157,3,4828752568281,23,4,1,302988778396,0,2,19,13133935478036,7,6438336757708,27,4,1,3295806404025,0,2,19,1162664975520,11,6438336757708,31,5,1,12322534516,0,3,27,16417419347545,23,1453331219400,15,8047920947135])) ++ ([35,3,1,7366891079420,0,1,3,-6512502726264,39,4,1,4083407209911,0,2,35,13133935478036,7,-8683336968352,43,4,1,7076224835540,0,2,35,1162664975520,11,-8683336968352,47,5,1,3792740966031,0,3,43,16417419347545,39,1453331219400,15,-10854171210440,51,4,1,5757306889993,0,2,35,6438336757708] ++ ([19,-8683336968352,55,5,1,2473823020484,0,3,51,16417419347545,39,8047920947135,23,-10854171210440,59,5,1,5466640646113,0,3,51,1453331219400,43,8047920947135,27,-10854171210440,63,6,1,2183156776604,0,4,59,19700903217054,55,1743997463280,47,9657505136562,31,-13025005452528,111,6,1,1609584189427,0,1,47,13098940659624] ++ [127,7,1,0,0,2,111,11267089325989,63,15282097436228])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,111,127],25,127,-19844173571570,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3607571172797,0,11369984107707,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩] [⟨1,3600886960915,0,11363299895825,[(0, 6684211882)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩]) (HAppend.hAppend [⟨2,3709659442613,0,15604334875833,[(0, -102088269816)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩] (HAppend.hAppend [⟨3,5196056837332,0,19999211569335,[(2, -2972794789438),(1, -3190339752834)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,317403091406,0,4796332156807,[(1, 6566967739018)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1912572967823,0,10148759960808,[(5, -4785509629251),(3, 9850451608527)],[7,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3310220717035,0,13774785033694,[(1, 581332487760)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4905390593452,0,23438948408871,[(9, -4785509629251),(3, 871998731640)],[11,15,27,31,43,47,59,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,26736847526,0,3924333425167,[(9, 9850451608527),(5, 871998731640)],[13,15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1621906723943,0,10305012930835,[(13, -6380679505668),(11, 13133935478036),(7, 1162664975520)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,2100075253186,0,12385166496979,[(2, 3219168378854)],[18,19,23,27,31,51,55,59,63,127]⟩] [⟨11,3586472647905,0,16844358681136,[(18, -4459192184157),(3, 4828752568281)],[19,23,27,31,51,55,59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,302988778396,0,3710423203100,[(19, 13133935478036),(7, 6438336757708)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3295806404025,0,18674511331245,[(19, 1162664975520),(11, 6438336757708)],[27,31,59,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,12322534516,0,2257091983700,[(27, 16417419347545),(23, 1453331219400),(15, 8047920947135)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7366891079420,0,38207951324679,[(3, -6512502726264)],[35,39,43,47,51,55,59,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4083407209911,0,25074015846643,[(35, 13133935478036),(7, -8683336968352)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,7076224835540,0,40783449333158,[(35, 1162664975520),(11, -8683336968352)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3792740966031,0,24366029985613,[(43, 16417419347545),(39, 1453331219400),(15, -10854171210440)],[47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,5757306889993,0,33443514247053,[(35, 6438336757708),(19, -8683336968352)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,2473823020484,0,17026094899508,[(51, 16417419347545),(39, 8047920947135),(23, -10854171210440)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5466640646113,0,34983000653282,[(51, 1453331219400),(43, 8047920947135),(27, -10854171210440)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,2183156776604,0,15282097436228,[(59, 19700903217054),(55, 1743997463280),(47, 9657505136562),(31, -13025005452528)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,1609584189427,0,11267089325989,[(47, 13098940659624)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(111, 11267089325989),(63, 15282097436228)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,111]⟩
def initial : Sparse.Cells := [(24, 88, 355163773000610),(23, 18, -119918211188326),(22, 70, -797472444214826),(21, 16, -401098004035121),(20, 16, -218536128871752),(19, 5, -129620894838987),(18, 18, -355699143061558),(17, 5, -150941126931135),(16, 5, -103056044921071),(15, 2, -58971891195874),(14, 20, -78592562539295),(13, 6, -102917215835034),(12, 6, -43060863322454),(11, 3, -57475666253473),(10, 1, -16727093462532),(9, 8, -104222354360557),(8, 2, -21804228152431),(7, 3, -68244554781245),(6, 1, -19256156871928),(5, 3, -44302013776213),(4, 1, -13270521620670),(3, 2, -45946885743346),(2, 1, -19946261841386),(1, 1, -19837489359688),(0, 1, -19844173571570)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,40,[]⟩,⟨7,10,[]⟩]
def batchB005 : List Choice := [⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R00467

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00467

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00467

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00467

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00467

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00467

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R00467

namespace NOTTKernel.R00467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00467
