import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043744270424,[],[[50000000000000000,7,4,5],[30399154536330000000,1,7],[1965552580170000000000,5,5,7],[54680338030000000,1,0],[54680338030000000,1,1],[54680338030000000,1,2],[54680338030000000,1,3],[54680338030000000,1,4],[54680338030000000,1,5],[54680338030000000,1,6]]⟩
def wire : List Int := (([8,2,-26993019284338,24,0,0,0,3078191690254,0,0,1,1,0,3072723656451,0,1,0,5468033803,2,1,1,6281026236621,0,1,0,-3202834546367,3,2,1,6275558202818,0,2,2,10936067606,1,-6405669092734,5,2,1,3067255622648,0,1,1,10936067606,7,3,1,6270090169015] ++ [0,2,5,-9608503639101,3,16404101409,9,2,1,3067255622648,0,1,1,10936067606,11,3,1,6270090169015,0,2,9,-9608503639101,3,16404101409,13,3,1,3061787588845,0,2,9,16404101409,5,16404101409,15,4,1,6264622135212,0,3,13,-12811338185468,11,21872135212,7,21872135212,23,4]) ++ ([1,21872135212,0,1,7,24992872135212,31,5,1,16404101409,0,2,23,27340169015,15,31241090169015,34,2,1,7344453042478,0,1,2,-2126853611714,35,3,1,7338985008675,0,2,34,16404101409,3,-3190280417571,39,4,1,7333516974872,0,2,35,21872135212,7,-4253707223428,43,4,1,7333516974872] ++ ([0,2,35,21872135212,11,-4253707223428,47,5,1,7328048941069,0,3,43,27340169015,39,27340169015,15,-5317134029285,55,5,1,1085298941069,0,2,39,31241090169015,23,-5317134029285,63,6,1,1079830907266,0,3,55,32808202818,47,37489308202818,31,-6380560835142,95,6,1,10936067606,0,1,31,32808202818] ++ [127,7,1,1074362873463,0,2,95,-7443987640999,63,38276236621,175,6,1,6253686067606,0,1,47,6446177240778,191,7,1,5468033803,0,2,175,43737526236621,63,7520540114241,255,8,1,0,0,2,191,43744270424,127,8594902987704])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,175,191,255],24,255,-26993019284338,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3078191690254,0,16611836316058,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,175,191,255]⟩] [⟨1,3072723656451,0,16606368282255,[(0, 5468033803)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,6281026236621,0,26231276022765,[(0, -3202834546367)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,6275558202818,0,26220339955159,[(2, 10936067606),(1, -6405669092734)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3067255622648,0,16595432214649,[(1, 10936067606)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6270090169015,0,26203935853750,[(5, -9608503639101),(3, 16404101409)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3067255622648,0,19629879634479,[(1, 10936067606)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6270090169015,0,32446685853750,[(9, -9608503639101),(3, 16404101409)],[11,15,31,43,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3061787588845,0,19613475533070,[(9, 16404101409),(5, 16404101409)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6264622135212,0,32424813718538,[(13, -12811338185468),(11, 21872135212),(7, 21872135212)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,21872135212,0,1211063718538,[(7, 24992872135212)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,16404101409,0,1183723549523,[(23, 27340169015),(15, 31241090169015)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7344453042478,0,38876458993119,[(2, -2126853611714)],[34,35,39,43,47,55,63,127,175,191,255]⟩] [⟨13,7338985008675,0,38860054891710,[(34, 16404101409),(3, -3190280417571)],[35,39,43,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,7333516974872,0,38838182756498,[(35, 21872135212),(7, -4253707223428)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7333516974872,0,45080932756498,[(35, 21872135212),(11, -4253707223428)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7328048941069,0,45053592587483,[(43, 27340169015),(39, 27340169015),(15, -5317134029285)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1085298941069,0,7597092587483,[(39, 31241090169015),(23, -5317134029285)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1079830907266,0,7564284384665,[(55, 32808202818),(47, 37489308202818),(31, -6380560835142)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,10936067606,0,1150915346705,[(31, 32808202818)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1074362873463,0,8594902987704,[(95, -7443987640999),(63, 38276236621)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,6253686067606,0,43781270507045,[(47, 6446177240778)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,5468033803,0,43744270424,[(175, 43737526236621),(63, 7520540114241)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 43744270424),(127, 8594902987704)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(23, 111, 467131137737910),(22, 60, 356702107660760),(21, 20, -623140121109900),(20, 51, -330535678521194),(19, 11, -54452963403645),(18, 40, -195729900531400),(17, 9, -68747649666457),(16, 20, -752063665925460),(15, 6, -215090956272748),(14, 6, -215090956272748),(13, 3, -102265002282520),(12, 1, -32322707442419),(11, 11, -54813853634643),(10, 3, -25151832319944),(9, 8, -279672763173864),(8, 2, -53920422163040),(7, 3, -100130448725580),(6, 1, -26976615182929),(5, 3, -100130448725580),(4, 1, -26976615182929),(3, 2, -63578138106368),(2, 1, -30195853830705),(1, 1, -26987551250535),(0, 1, -26993019284338)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,14,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩]
def batchB008 : List Choice := [⟨23,22,[1]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04193

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04193

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04193

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04193

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04193

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04193

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04193

namespace NOTTKernel.R04193
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04193
