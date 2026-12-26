import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072423701457,[],[[126190352384100000,4,4,5],[43690482380800000,7,5,6],[21935770817220000000,1,7],[2184524119040000000000,5,6,7],[90529626820000000,1,0],[90529626820000000,1,1],[90529626820000000,1,2],[90529626820000000,1,3],[90529626820000000,1,4],[90529626820000000,1,5],[90529626820000000,1,6]]⟩
def wire : List Int := (([8,7,-18015173205889,21,0,0,0,2256947820494,0,0,1,1,0,2247894857812,0,1,0,9052962682,2,1,0,2247894857812,0,1,0,9052962682,3,2,1,2238841895130,0,2,2,18105925364,1,18105925364,5,2,1,2238841895130,0,1,1,18105925364,7,3,1,5592106567599] ++ [0,2,5,-10059794017407,3,-10059794017407,15,4,1,5674920181453,0,1,7,-331254455416,23,4,1,4229283504541,0,1,7,5451292252232,31,5,1,4312097118395,0,2,23,-414068069270,15,6814115315290,47,5,1,1380928988422,0,1,15,21469955965155,63,6,1,18105925364,0,2,47,8176938378348]) ++ ([31,25763947158186,71,4,1,5583053604917,0,1,7,36211850728,79,5,1,5665867218771,0,2,71,-414068069270,15,45264813410,87,5,1,4220230541859,0,2,71,6814115315290,23,45264813410,95,6,1,4303044155713,0,3,87,-496881683124,79,8176938378348,31,54317776092,111,6,1,1371876025740,0,2] ++ ([79,25763947158186,47,54317776092,127,7,1,9052962682,0,3,111,9539761441406,95,30057938351217,63,63370738774,207,6,1,5656814256089,0,1,79,54317776092,223,7,1,4293991193031,0,2,207,9539761441406,95,63370738774,239,7,1,1362823063058,0,2,207,30057938351217,111,63370738774,255,8,1,0] ++ [0,3,239,10902584504464,223,34351929544248,127,72423701456])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255],21,255,-18015173205889,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2256947820494,0,19418799198956,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] [⟨1,2247894857812,0,19409746236274,[(0, 9052962682)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2247894857812,0,19409746236274,[(0, 9052962682)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] [⟨3,2238841895130,0,19391640310910,[(2, 18105925364),(1, 18105925364)],[3,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2238841895130,0,19391640310910,[(1, 18105925364)],[5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5592106567599,0,29451434328317,[(5, -10059794017407),(3, -10059794017407)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5674920181453,0,29782688783733,[(7, -331254455416)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4229283504541,0,25485673529146,[(7, 5451292252232)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4312097118395,0,25899741598416,[(23, -414068069270),(15, 6814115315290)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1380928988422,0,8312732818578,[(15, 21469955965155)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,18105925364,0,135794440230,[(47, 8176938378348),(31, 25763947158186)],[63,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5583053604917,0,34962064231778,[(7, 36211850728)],[71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,5665867218771,0,35376132301048,[(71, -414068069270),(15, 45264813410)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4220230541859,0,29633480369549,[(71, 6814115315290),(23, 45264813410)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4303044155713,0,30130362052673,[(87, -496881683124),(79, 8176938378348),(31, 54317776092)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1371876025740,0,9612185142862,[(79, 25763947158186),(47, 54317776092)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,9052962682,0,72423701456,[(111, 9539761441406),(95, 30057938351217),(63, 63370738774)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨17,5656814256089,0,40960522855681,[(79, 54317776092)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4293991193031,0,34351929544248,[(207, 9539761441406),(95, 63370738774)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1362823063058,0,10902584504464,[(207, 30057938351217),(111, 63370738774)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 10902584504464),(223, 34351929544248),(127, 72423701456)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(20, 75, 691908229864851),(19, 15, -25293585972609),(18, 24, -500418171954984),(17, 6, -169952480936592),(16, 36, 227027657911116),(15, 9, -36259071792285),(14, 18, -388844932964760),(13, 6, -131246197316520),(12, 6, -170278387593144),(11, 3, -84034789453566),(10, 9, 24660582724635),(9, 3, -20727320476533),(8, 6, -133726594882992),(7, 3, -67789548249054),(6, 3, -85137188371998),(5, 3, -84143425005750),(4, 1, -17988014317843),(3, 2, -35976028635686),(2, 1, -18006120243207),(1, 1, -18006120243207),(0, 1, -18015173205889)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10239

namespace NOTTKernel.R10239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10239

namespace NOTTKernel.R10239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10239

namespace NOTTKernel.R10239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10239

namespace NOTTKernel.R10239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10239

namespace NOTTKernel.R10239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10239

namespace NOTTKernel.R10239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10239
