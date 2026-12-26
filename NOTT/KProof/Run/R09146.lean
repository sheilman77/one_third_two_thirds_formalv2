import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079001511600,[],[[47036804923770000,7,5,6],[26684530790430000000,1,7],[2341422109907000000000,5,6,7],[296319507623000,28,4,6,5],[98751889500000000,1,0],[98751889500000000,1,1],[98751889500000000,1,2],[98751889500000000,1,3],[98751889500000000,1,4],[98751889500000000,1,5],[98751889500000000,1,6]]⟩
def wire : List Int := (([8,7,-23375849163188,23,0,0,0,2737579401692,0,0,1,1,0,2727704212742,0,1,0,9875188950,2,1,0,2727704212742,0,1,0,9875188950,3,2,1,2717829023792,0,2,2,19750377900,1,19750377900,5,2,1,2717829023792,0,1,1,19750377900,7,3,1,6218475731130] ++ [0,2,5,-10501940122014,3,-10501940122014,11,3,1,2707953834842,0,1,3,29625566850,15,4,1,6208600542180,0,2,11,-14002586829352,7,39500755800,21,3,1,2411634327219,0,1,5,918584089719,23,4,1,5912281034557,0,2,21,-14002586829352,7,1224778786292,31,5,1,5902405845607,0,2]) ++ ([23,49375944750,15,1530973482865,47,5,1,325945074473,0,1,15,29413277338535,63,6,1,19750377900,0,2,47,1837168179438,31,35295932806242,71,4,1,6525756322366,0,1,7,-1229122364944,79,5,1,6515881133416,0,2,71,49375944750,15,-1536402956180,87,5,1,6219561625793,0,2,71,1530973482865] ++ ([23,-1536402956180,95,6,1,6209686436843,0,3,87,59251133700,79,1837168179438,31,-1843683547416,111,6,1,633225665709,0,2,79,35295932806242,47,-1843683547416,127,7,1,327030969136,0,3,111,2143362876011,95,41178588273949,63,-2150964138652,207,6,1,6188850164280,0,1,79,1962185814816,223,7,1,5882655467707] ++ [0,2,207,2143362876011,95,2289216783952,239,7,1,306194696573,0,2,207,41178588273949,111,2289216783952,255,8,1,0,0,3,239,2449557572584,223,47061243741656,127,2616247753088])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255],23,255,-23375849163188,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2737579401692,0,17772393436757,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] [⟨1,2727704212742,0,17762518247807,[(0, 9875188950)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2727704212742,0,17762518247807,[(0, 9875188950)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2717829023792,0,17742767869907,[(2, 19750377900),(1, 19750377900)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2717829023792,0,21253289766195,[(1, 19750377900)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6218475731130,0,31755229888209,[(5, -10501940122014),(3, -10501940122014)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2707953834842,0,17713142303057,[(3, 29625566850)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6208600542180,0,31715729132409,[(11, -14002586829352),(7, 39500755800)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2411634327219,0,21808005536076,[(5, 918584089719)],[21,23,31,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5912281034557,0,35810592365428,[(21, -14002586829352),(7, 1224778786292)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5902405845607,0,35761216420678,[(23, 49375944750),(15, 1530973482865)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,325945074473,0,2302451793874,[(15, 29413277338535)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,19750377900,0,465283614436,[(47, 1837168179438),(31, 35295932806242)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6525756322366,0,40084083107528,[(7, -1229122364944)],[71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6515881133416,0,40034707162778,[(71, 49375944750),(15, -1536402956180)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6219561625793,0,43854087160737,[(71, 1530973482865),(23, -1536402956180)],[87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6209686436843,0,43794836027037,[(87, 59251133700),(79, 1837168179438),(31, -1843683547416)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,633225665709,0,4738774356536,[(79, 35295932806242),(47, -1843683547416)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,327030969136,0,2616247753088,[(111, 2143362876011),(95, 41178588273949),(63, -2150964138652)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨19,6188850164280,0,43628145846533,[(79, 1962185814816)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5882655467707,0,47061243741656,[(207, 2143362876011),(95, 2289216783952)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,306194696573,0,2449557572584,[(207, 41178588273949),(111, 2289216783952)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 2449557572584),(223, 47061243741656),(127, 2616247753088)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(22, 104, 800040808199854),(21, 21, 41376876097943),(20, 32, -1034952963119950),(19, 8, -273132617283346),(18, 51, 102787751057117),(17, 13, -44679031001679),(16, 24, -833908451659540),(15, 7, -241084930758164),(14, 8, -288830103801874),(13, 3, -105231858249888),(12, 14, -4661104303455),(11, 5, -28997971912661),(10, 9, -302512368544162),(9, 4, -134300381132151),(8, 1, -22427639506619),(7, 5, -176064358605336),(6, 2, -46633196058976),(5, 3, -101544491155056),(4, 1, -23346223596338),(3, 2, -46692447192676),(2, 1, -23365973974238),(1, 1, -23365973974238),(0, 1, -23375849163188)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09146

namespace NOTTKernel.R09146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09146

namespace NOTTKernel.R09146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09146

namespace NOTTKernel.R09146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09146

namespace NOTTKernel.R09146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09146

namespace NOTTKernel.R09146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09146

namespace NOTTKernel.R09146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09146
