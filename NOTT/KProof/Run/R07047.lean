import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014581738649,[],[[30836815405430000,7,0,1],[115807759917200000,4,5,6],[26745593197430000,7,6,7],[154184077027150000000,25,7,20,173],[18227173310000000,1,0],[18227173310000000,1,1],[18227173310000000,1,2],[18227173310000000,1,3],[18227173310000000,1,4],[18227173310000000,1,5],[18227173310000000,1,6],[18227173310000000,1,7]]⟩
def wire : List Int := (([8,1,-23833449296965,28,0,0,0,3864712326089,0,0,1,1,1,12759021314,0,1,0,3851953304775,2,1,1,7611332868224,0,1,0,-3746620542135,3,2,1,3759379563449,0,2,2,7703906609550,1,-7493241084270,5,2,1,10936303983,0,1,1,3645434662,7,3,1,3757556846118] ++ ([0,2,5,-11239861626405,3,5468151993,11,3,1,3841864895338,0,1,3,-247455995667,15,4,1,3840042178007,0,2,11,7290869324,7,-329941327556,21,3,1,9113586652,0,1,5,5468151993,23,4,1,3755734128787,0,2,21,-14986482168540,7,7290869324,31,5,1,3922527509896,0,2] ++ [23,-833966905545,15,-412426659445,43,4,1,2597656529616,0,1,11,4976833462888,47,5,1,2595833812285,0,2,43,9113586655,15,6221041828610,63,6,1,2678319144174,0,2,47,-494911991334,31,7465250194332,95,6,1,1655153303853,0,1,31,13604245236258,127,7,1,410944938131,0,2,95,8709458560054])) ++ ([63,15871619442301,130,2,1,7200387930093,0,1,2,821889876262,131,3,1,3348434625318,0,2,130,11555859914325,3,1232834814393,135,4,1,3346611907987,0,2,131,7290869324,7,1643779752524,139,4,1,3430919957207,0,2,131,-329941327556,11,1643779752524,143,5,1,3429097239876,0,3,139,9113586655] ++ ([135,-412426659445,15,2054724690655,151,5,1,3344789190656,0,2,135,9113586655,23,2054724690655,159,6,1,3511582571765,0,3,151,-1000760286654,143,-494911991334,31,2465669628786,171,5,1,2186711591485,0,2,139,6221041828610,43,2054724690655,175,6,1,2184888874154,0,3,171,10936303986,143,7465250194332,47,2465669628786] ++ [191,7,1,2267374206043,0,3,175,-577397323223,159,8709458560054,63,2876614566917,223,7,1,1244208365722,0,2,159,15871619442301,95,2876614566917,255,8,1,0,0,3,223,9953666925776,191,18138993648344,127,3287559505048])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,130,131,135,139,143,151,159,171,175,191,223,255],28,255,-23833449296965,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3864712326089,0,13641881118705,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,130,131,135,139,143,151,159,171,175,191,223,255]⟩] (HAppend.hAppend [⟨1,12759021314,0,9789927813930,[(0, 3851953304775)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩] [⟨2,7611332868224,0,31106664619441,[(0, -3746620542135)],[2,3,7,11,15,23,31,43,47,63,95,127,130,131,135,139,143,151,159,171,175,191,223,255]⟩])) (HAppend.hAppend [⟨3,3759379563449,0,23402758009891,[(2, 7703906609550),(1, -7493241084270)],[3,7,11,15,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,10936303983,0,9786282379268,[(1, 3645434662)],[5,7,15,21,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3757556846118,0,24555367457069,[(5, -11239861626405),(3, 5468151993)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3841864895338,0,23650214005558,[(3, -247455995667)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3840042178007,0,24885308784625,[(11, 7290869324),(7, -329941327556)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,9113586652,0,9780814227275,[(5, 5468151993)],[21,23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3755734128787,0,24767296395815,[(21, -14986482168540),(7, 7290869324)],[23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3922527509896,0,25601263301360,[(23, -833966905545),(15, -412426659445)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,2597656529616,0,18673380542670,[(11, 4976833462888)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2595833812285,0,18664266956015,[(43, 9113586655),(15, 6221041828610)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2678319144174,0,19159178947349,[(47, -494911991334),(31, 7465250194332)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1655153303853,0,11997018065102,[(31, 13604245236258)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,410944938131,0,3287559505048,[(95, 8709458560054),(63, 15871619442301)],[127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨16,7200387930093,0,35019493044486,[(2, 821889876262)],[130,131,135,139,143,151,159,171,175,191,223,255]⟩] [⟨17,3348434625318,0,23463633130161,[(130, 11555859914325),(3, 1232834814393)],[131,135,139,143,151,159,171,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,3346611907987,0,24614419860008,[(131, 7290869324),(7, 1643779752524)],[135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3430919957207,0,23793574457717,[(131, -329941327556),(11, 1643779752524)],[139,143,159,171,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,3429097239876,0,25026846519453,[(139, 9113586655),(135, -412426659445),(15, 2054724690655)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3344789190656,0,24824526081423,[(135, 9113586655),(23, 2054724690655)],[151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3511582571765,0,25825286368077,[(151, -1000760286654),(143, -494911991334),(31, 2465669628786)],[159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨23,2186711591485,0,17572532629107,[(139, 6221041828610),(43, 2054724690655)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2184888874154,0,17561596325121,[(171, 10936303986),(143, 7465250194332),(47, 2465669628786)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2267374206043,0,18138993648344,[(175, -577397323223),(159, 8709458560054),(63, 2876614566917)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1244208365722,0,9953666925776,[(159, 15871619442301),(95, 2876614566917)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 9953666925776),(191, 18138993648344),(127, 3287559505048)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,130,131,135,139,143,151,159,171,175,191,223]⟩
def initial : Sparse.Cells := [(27, 150, 211507825072802),(26, 44, -382218393717224),(25, 81, -1287484472759355),(24, 30, -464542051336014),(23, 7, -108313114347909),(22, 35, -839781412627548),(21, 10, -238913102915660),(20, 16, -358861741844292),(19, 5, -105635627500701),(18, 6, -133692015046150),(17, 3, -60087550725737),(16, 1, -26758179962838),(15, 25, -108198126326827),(14, 9, -123833192672464),(13, 16, -316695971771665),(12, 7, -134147439782529),(11, 2, -37892145371568),(10, 9, -246271399798786),(9, 4, -113494668152060),(8, 1, -19972382405535),(7, 5, -127378730727321),(6, 2, -47845812297344),(5, 3, -78557676185957),(4, 1, -19977850557528),(3, 2, -47350900306010),(2, 1, -27580069839100),(1, 1, -19981495992190),(0, 1, -23833449296965)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[2]⟩,⟨127,2,[1]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07047

namespace NOTTKernel.R07047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07047

namespace NOTTKernel.R07047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07047

namespace NOTTKernel.R07047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07047

namespace NOTTKernel.R07047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07047

namespace NOTTKernel.R07047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07047

namespace NOTTKernel.R07047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07047
