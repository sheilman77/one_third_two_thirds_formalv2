import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,23,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006383397056,[],[[311220276688900000,0,1,2],[504029288888500000,0,5,6],[92375217211300000,4,1,2],[923752172113000000,27,8688],[7979246320000000,1,0],[7979246320000000,1,1],[7979246320000000,1,2],[7979246320000000,1,3],[7979246320000000,1,4],[7979246320000000,1,5],[7979246320000000,1,6],[7979246320000000,1,7]]⟩
def wire : List Int := (([8,6,-10424206168670,21,0,0,0,997384727297,-5542513032678,0,1,1,0,1063835960795,-5542513032678,1,0,-66451233498,2,1,1,5585472423,0,1,0,991799254874,3,2,1,72036705921,0,2,2,-132902466996,1,1983598509748,5,2,1,1919541050147,-5542513032678,1,1,1400792588185,7,3,1,927741795273] ++ [0,2,5,2975397764622,3,-2567115268056,9,2,1,1063038036163,-5542513032678,1,1,1595849264,11,3,1,71238781289,0,2,9,2975397764622,3,2393773896,13,3,1,1918743125515,-5542513032678,2,9,545087498833,5,2393773896,15,4,1,926943870641,0,3,13,3967197019496,11,-3422820357408,7,3191698528,23,4]) ++ ([1,926943870641,0,1,7,3191698528,31,5,1,926145946009,0,2,23,3989623160,15,3989623160,45,4,1,1917945200883,-5542513032678,1,13,3191698528,47,5,1,926145946009,0,2,45,4958996274370,15,3989623160,63,6,1,925348021377,0,2,47,4787547792,31,4787547792,87,5,1,926145946009] ++ ([0,1,23,5044282512045,95,6,1,925348021377,0,2,87,4787547792,31,5045080436677,127,7,1,924550096745,0,2,95,5585472424,63,5585472424,215,6,1,1595849264,0,1,87,5547300580470,223,7,1,797924632,0,2,215,5585472424,95,6471850677215,255,8,1,0,0,2] ++ [223,6383397056,127,7396400773960])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,215,223,255],21,255,-10424206168670,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,997384727297,-5542513032678,4849233621702,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,215,223,255]⟩] [⟨1,1063835960795,-5542513032678,5973935343572,[(0, -66451233498)],[1,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,5585472423,0,3857434366828,[(0, 991799254874)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨3,72036705921,0,3990336833824,[(2, -132902466996),(1, 1983598509748)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1919541050147,-5542513032678,10389352880486,[(1, 1400792588185)],[5,7,13,15,23,31,45,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,927741795273,0,7413955115864,[(5, 2975397764622),(3, -2567115268056)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1063038036163,-5542513032678,6963340824550,[(1, 1595849264)],[9,11,13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,71238781289,0,3987943059928,[(9, 2975397764622),(3, 2393773896)],[11,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1918743125515,-5542513032678,11377960436832,[(9, 545087498833),(5, 2393773896)],[13,15,31,45,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,926943870641,0,7410763417336,[(13, 3967197019496),(11, -3422820357408),(7, 3191698528)],[15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,926943870641,0,7410763417336,[(7, 3191698528)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,926145946009,0,7406773794176,[(23, 3989623160),(15, 3989623160)],[31,63,95,127,223,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨12,1917945200883,-5542513032678,12365770068546,[(13, 3191698528)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,926145946009,0,7406773794176,[(45, 4958996274370),(15, 3989623160)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,925348021377,0,7401986246384,[(47, 4787547792),(31, 4787547792)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,926145946009,0,5559269449950,[(23, 5044282512045)],[87,95,127,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,925348021377,0,6478234074271,[(87, 4787547792),(31, 5045080436677)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,924550096745,0,7396400773960,[(95, 5585472424),(63, 5585472424)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1595849264,0,11968869480,[(87, 5547300580470)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,797924632,0,6383397056,[(215, 5585472424),(95, 6471850677215)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 6383397056),(127, 7396400773960)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(20, 52, 33116751224587),(19, 17, 28891676320049),(18, 3, 2463258514444),(17, 35, -254757469934014),(16, 14, -64194248092677),(15, 3, -14178643226966),(14, 21, -190758713376177),(13, 10, -85333399567275),(12, 2, -30110087762458),(11, 11, -105525852312534),(10, 3, -29311490763101),(9, 8, -76258247404193),(8, 2, -30116471159514),(7, 3, -25581244513702),(6, 1, -16031574585582),(5, 3, -29321065858685),(4, 1, -14632377846661),(3, 2, -18072368273212),(2, 1, -9432406913796),(1, 1, -16033170434846),(0, 1, -15966719201348)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,96,[]⟩]
def batchB001 : List Choice := [⟨3,36,[]⟩,⟨5,9,[]⟩,⟨7,6,[]⟩,⟨9,31,[]⟩]
def batchB005 : List Choice := [⟨11,10,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R06320

namespace NOTTKernel.R06320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,23,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06320
