import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034035883880,[],[[106981281277500000,4,4,5],[38662281582230000,7,5,6],[22717981690390000000,1,7],[1598684474669000000000,5,6,7],[1197730870779000,13,3,5,6],[42544854850000000,1,0],[42544854850000000,1,1],[42544854850000000,1,2],[42544854850000000,1,3],[42544854850000000,1,4],[42544854850000000,1,5],[42544854850000000,1,6]]⟩
def wire : List Int := (([8,2,-18085151507572,30,0,0,0,2301579567431,0,0,1,1,0,2297325081946,0,1,0,4254485485,2,1,1,2297325081946,0,1,0,4254485485,3,2,1,2370952969232,0,2,2,-147255774572,1,-147255774572,5,2,1,4852706079857,0,1,1,-5110761995822,7,3,1,5004216339914] ++ ([0,2,5,-454530780171,3,-7899790112046,9,2,1,1095339725682,0,1,1,2403970712528,11,3,1,1168967612968,0,2,9,-220883661858,3,3605956068792,13,3,1,3650720723593,0,2,9,-7666142993733,5,3605956068792,15,4,1,3802230983650,0,3,13,-606041040228,11,-10533053482728,7,4807941425056,19,3] ++ [1,1219003298202,0,1,3,3455849013090,23,4,1,3852266668884,0,2,19,-10533053482728,7,4607798684120,27,4,1,17017941938,0,2,19,4807941425056,11,4607798684120,31,5,1,2650281312620,0,3,27,-13166316853410,23,6009926781320,15,5759748355150,39,4,1,2362443998264,0,1,7,10567089366600,47,5])) ++ (([1,1160458642000,0,2,39,6009926781320,15,13208861708250,55,5,1,1210494327234,0,2,39,5759748355150,23,13208861708250,63,6,1,8508970970,0,3,55,7211912137584,47,6911698026180,31,15850634049900,69,3,1,5517310803257,0,1,5,-1993814170200,71,4,1,5668821063314,0,2,69,-606041040228,7,-2658418893600] ++ [77,4,1,4315325446993,0,2,69,4807941425056,13,-2658418893600,79,5,1,4466835707050,0,3,77,-757551300285,71,6009926781320,15,-3323023617000,87,5,1,4516871392284,0,2,71,5759748355150,23,-3323023617000,95,6,1,3314886036020,0,3,87,7211912137584,79,6911698026180,31,-3987628340400,103,5,1,3027048721664]) ++ ([0,2,71,13208861708250,39,-3323023617000,111,6,1,1825063365400,0,3,103,7211912137584,79,15850634049900,47,-3987628340400,119,6,1,1875099050634,0,3,103,6911698026180,87,15850634049900,55,-3987628340400,127,7,1,673113694370,0,4,119,8413897493848,111,8063647697210,95,18492406391550,63,-4652233063800,223,7,1,2641772341650] ++ [0,1,95,4711795860590,255,8,1,0,0,2,223,21134178733200,127,5384909554960])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255],30,255,-18085151507572,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2301579567431,0,10212133907925,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,2297325081946,0,10207879422440,[(0, 4254485485)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] [⟨2,2297325081946,0,11483492665990,[(0, 4254485485)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2370952969232,0,11630748440562,[(2, -147255774572),(1, -147255774572)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4852706079857,0,23766859885089,[(1, -5110761995822)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5004216339914,0,24221390665260,[(5, -454530780171),(3, -7899790112046)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1095339725682,0,7803908709912,[(1, 2403970712528)],[9,11,13,15,27,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1168967612968,0,8024792371770,[(9, -220883661858),(3, 3605956068792)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3650720723593,0,20247195185362,[(9, -7666142993733),(5, 3605956068792)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3802230983650,0,20853236225590,[(13, -606041040228),(11, -10533053482728),(7, 4807941425056)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1219003298202,0,8224935112706,[(3, 3455849013090)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,3852266668884,0,21153450336994,[(19, -10533053482728),(7, 4607798684120)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,17017941938,0,3416993687650,[(19, 4807941425056),(11, 4607798684120)],[27,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2650281312620,0,16583310541060,[(27, -13166316853410),(23, 6009926781320),(15, 5759748355150)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2362443998264,0,13654301298660,[(7, 10567089366600)],[39,47,55,63,103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1160458642000,0,7644374517340,[(39, 6009926781320),(15, 13208861708250)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1210494327234,0,7944588628744,[(39, 5759748355150),(23, 13208861708250)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,8508970970,0,732676491160,[(55, 7211912137584),(47, 6911698026180),(31, 15850634049900)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,5517310803257,0,33263290057776,[(5, -1993814170200)],[69,71,77,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5668821063314,0,33869331098004,[(69, -606041040228),(7, -2658418893600)],[71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,4315325446993,0,28541640001785,[(69, 4807941425056),(13, -2658418893600)],[77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4466835707050,0,29299191302070,[(77, -757551300285),(71, 6009926781320),(15, -3323023617000)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4516871392284,0,29649441098708,[(71, 5759748355150),(23, -3323023617000)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3314886036020,0,23877315946510,[(87, 7211912137584),(79, 6911698026180),(31, -3987628340400)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3027048721664,0,20660469389754,[(71, 13208861708250),(39, -3323023617000)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1825063365400,0,13448557252170,[(103, 7211912137584),(79, 15850634049900),(47, -3987628340400)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1875099050634,0,13798807048808,[(103, 6911698026180),(87, 15850634049900),(55, -3987628340400)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,673113694370,0,5384909554960,[(119, 8413897493848),(111, 8063647697210),(95, 18492406391550),(63, -4652233063800)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,2641772341650,0,21134178733200,[(95, 4711795860590)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 21134178733200),(127, 5384909554960)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(29, 178, 579545655912318),(28, 42, -622704522478914),(27, 136, -417733027877728),(26, 24, -241367725438622),(25, 33, -334954490732767),(24, 7, -111003278058317),(23, 42, -820599948623694),(22, 9, -215934365284751),(21, 15, -365469593587386),(20, 3, -68623141802662),(19, 4, -109668846524627),(18, 1, -25185473188109),(17, 37, -93393222027427),(16, 8, -73566648004714),(15, 11, -102860603054252),(14, 3, -44200807515690),(13, 18, -336001359255313),(12, 5, -51247532091817),(11, 5, -112689394095724),(10, 2, -29544607567138),(9, 8, -182360469548522),(8, 2, -42928772252409),(7, 3, -45142203427151),(6, 1, -15676926309559),(5, 3, -75902075615490),(4, 1, -23191659017909),(3, 2, -36456305593318),(2, 1, -18080897022087),(1, 1, -18080897022087),(0, 1, -18085151507572)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,13,[]⟩,⟨11,8,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,8,[]⟩,⟨23,4,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩]
def batchB013 : List Choice := [⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R02528

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02528

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02528

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02528

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02528

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02528

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R02528

namespace NOTTKernel.R02528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02528
