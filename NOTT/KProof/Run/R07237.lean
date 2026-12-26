import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028918600368,[],[[270474599690300000,0,6,7],[63854167318950000,2,5,6],[30529707610510000,7,6,7],[296519989566700000,6,7],[36148250460000000,1,0],[36148250460000000,1,1],[36148250460000000,1,2],[36148250460000000,1,3],[36148250460000000,1,4],[36148250460000000,1,5],[36148250460000000,1,6],[36148250460000000,1,7]]⟩
def wire : List Int := (([8,3,-26708363308740,28,0,0,0,2994118496034,0,0,1,1,1,4025083143945,0,1,0,-1030964647911,2,1,1,2990503670988,0,1,0,3614825046,3,2,1,4021468318899,0,2,2,-2061929295822,1,7229650092,5,2,1,4021468318899,0,1,1,7229650092,7,3,1,4017853493853] ++ ([0,2,5,10844475138,3,10844475138,11,3,1,4017853493853,0,1,3,10844475138,15,4,1,4014238668807,0,2,11,14459300184,7,14459300184,21,3,1,4017853493853,0,1,5,10844475138,23,4,1,4014238668807,0,2,21,14459300184,7,14459300184,31,5,1,4010623843761,0,2] ++ [23,18074125230,15,18074125230,47,5,1,2733540497382,0,1,15,6403490857125,63,6,1,2729925672336,0,2,47,21688950276,31,7684189028550,95,6,1,1472305721384,0,1,31,15229908734262,127,7,1,191607549959,0,2,95,8964887199975,63,17768226856639,129,2,1,3833475593986,0,1,1,3087961096821])) ++ ([131,3,1,3829860768940,0,2,129,10844475138,3,3279568646780,133,3,1,3829860768940,0,2,129,10844475138,5,3279568646780,135,4,1,3826245943894,0,3,133,14459300184,131,14459300184,7,3471176196739,139,4,1,3826245943894,0,2,131,14459300184,11,3471176196739,143,5,1,3822631118848,0,3] ++ ([139,18074125230,135,18074125230,15,3662783746698,149,4,1,3826245943894,0,2,133,14459300184,21,3471176196739,151,5,1,3822631118848,0,3,149,18074125230,135,18074125230,23,3662783746698,159,6,1,3819016293802,0,3,151,21688950276,143,21688950276,31,3854391296657,175,6,1,2541932947423,0,2,143,7684189028550] ++ [47,3854391296657,191,7,1,2538318122377,0,3,175,25303775322,159,8964887199975,63,4045998846616,223,7,1,1280698171425,0,2,159,17768226856639,95,1341252849713,255,8,1,0,0,3,223,10245585371400,191,20306544979016,127,1532860399672])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,129,131,133,135,139,143,149,151,159,175,191,223,255],28,255,-26708363308740,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2994118496034,0,23693256368258,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,129,131,133,135,139,143,149,151,159,175,191,223,255]⟩] (HAppend.hAppend [⟨1,4025083143945,0,25758800489126,[(0, -1030964647911)],[1,3,5,7,11,15,21,23,31,47,63,95,127,129,131,133,135,139,143,149,151,159,175,191,223,255]⟩] [⟨2,2990503670988,0,23689641543212,[(0, 3614825046)],[2,3,7,11,15,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩])) (HAppend.hAppend [⟨3,4021468318899,0,25751570839034,[(2, -2061929295822),(1, 7229650092)],[3,7,11,15,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4021468318899,0,25751570839034,[(1, 7229650092)],[5,7,15,21,23,31,47,63,95,127,133,135,143,149,151,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4017853493853,0,25740726363896,[(5, 10844475138),(3, 10844475138)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4017853493853,0,25740726363896,[(3, 10844475138)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4014238668807,0,25726267063712,[(11, 14459300184),(7, 14459300184)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4017853493853,0,25760189759323,[(5, 10844475138)],[21,23,31,63,95,127,149,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4014238668807,0,25745730459139,[(21, 14459300184),(7, 14459300184)],[23,31,63,95,127,151,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4010623843761,0,25727656333909,[(23, 18074125230),(15, 18074125230)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2733540497382,0,19322776206587,[(15, 6403490857125)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2729925672336,0,19301087256311,[(47, 21688950276),(31, 7684189028550)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1472305721384,0,10497747599647,[(31, 15229908734262)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,191607549959,0,1532860399672,[(95, 8964887199975),(63, 17768226856639)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3833475593986,0,28059415683440,[(1, 3087961096821)],[129,131,133,135,139,143,149,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,3829860768940,0,28048571208302,[(129, 10844475138),(3, 3279568646780)],[131,135,139,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3829860768940,0,28048571208302,[(129, 10844475138),(5, 3279568646780)],[133,135,143,149,151,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,3826245943894,0,28034111908118,[(133, 14459300184),(131, 14459300184),(7, 3471176196739)],[135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3826245943894,0,28034111908118,[(131, 14459300184),(11, 3471176196739)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,3822631118848,0,28016037782888,[(139, 18074125230),(135, 18074125230),(15, 3662783746698)],[143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3826245943894,0,28053575303545,[(133, 14459300184),(21, 3471176196739)],[149,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3822631118848,0,28035501178315,[(149, 18074125230),(135, 18074125230),(23, 3662783746698)],[151,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3819016293802,0,28013812228039,[(151, 21688950276),(143, 21688950276),(31, 3854391296657)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2541932947423,0,20331848754338,[(143, 7684189028550),(47, 3854391296657)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2538318122377,0,20306544979016,[(175, 25303775322),(159, 8964887199975),(63, 4045998846616)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1280698171425,0,10245585371400,[(159, 17768226856639),(95, 1341252849713)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 10245585371400),(191, 20306544979016),(127, 1532860399672)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,129,131,133,135,139,143,149,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(27, 153, 419065067988327),(26, 51, -385016448649719),(25, 79, -1280500543785141),(24, 23, -394509814676645),(23, 42, -1028120208811398),(22, 15, -367711747410129),(21, 3, -73314211078785),(20, 18, -443511496357356),(19, 5, -124071518018976),(18, 8, -197385729097761),(17, 2, -49093052044471),(16, 3, -74580161177207),(15, 1, -24651366859830),(14, 23, -77415636052933),(13, 9, -115233043464576),(12, 14, -291621753381078),(11, 5, -108585677316474),(10, 9, -252302222072934),(9, 4, -111861757597905),(8, 1, -27721253831421),(7, 5, -140603131602099),(6, 2, -56477087135799),(5, 3, -84198340967220),(4, 1, -27732098306559),(3, 2, -56498776086075),(2, 1, -26704748483694),(1, 1, -27739327956651),(0, 1, -26708363308740)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[3,4]⟩,⟨63,4,[2,3]⟩,⟨95,9,[2,3,4,5,6,7,8]⟩,⟨127,9,[1,2,3,4,5,6,7,8]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07237

namespace NOTTKernel.R07237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07237

namespace NOTTKernel.R07237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07237

namespace NOTTKernel.R07237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07237

namespace NOTTKernel.R07237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07237

namespace NOTTKernel.R07237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07237

namespace NOTTKernel.R07237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07237
