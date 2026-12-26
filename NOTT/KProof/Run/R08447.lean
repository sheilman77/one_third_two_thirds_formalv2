import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002621822800,[],[[317476058144900000,0,3,4],[568810287636900000,0,4,5],[73354103357900000,0,6,7],[4039232364530000000,1,7],[3277278500000000,1,0],[3277278500000000,1,1],[3277278500000000,1,2],[3277278500000000,1,3],[3277278500000000,1,4],[3277278500000000,1,5],[3277278500000000,1,6]]⟩
def wire : List Int := (([8,7,-6995338030914,27,0,0,0,406217331403,0,0,1,1,0,405889603553,0,1,0,327727850,2,1,0,405889603553,0,1,0,327727850,3,2,1,405561875703,0,2,2,655455700,1,655455700,5,2,1,405561875703,0,1,1,655455700,7,3,1,405234147853] ++ ([0,2,5,983183550,3,983183550,11,3,1,405234147853,0,1,3,983183550,15,4,1,404906420003,0,2,11,1310911400,7,1310911400,21,3,1,405234147853,0,1,5,3175743764999,23,4,1,404906420003,0,2,21,1310911400,7,3176071492849,31,5,1,404578692153,0,2] ++ [23,1638639250,15,1638639250,39,4,1,404906420003,0,1,7,5689413787769,47,5,1,404578692153,0,2,39,1638639250,15,5689741515619,55,5,1,404578692153,0,2,39,3176399220699,23,1638639250,63,6,1,404250964303,0,3,55,1966367100,47,1966367100,31,1966367100,69,3,1,405234147853])) ++ ([0,1,5,983183550,71,4,1,404906420003,0,2,69,1310911400,7,1310911400,79,5,1,404578692153,0,2,71,1638639250,15,1638639250,85,4,1,404906420003,0,2,69,3176071492849,21,1310911400,87,5,1,404578692153,0,3,85,1638639250,71,3176399220699,23,1638639250,95,6] ++ ([1,404250964303,0,3,87,1966367100,79,1966367100,31,1966367100,103,5,1,404578692153,0,2,71,5689741515619,39,1638639250,111,6,1,404250964303,0,3,103,1966367100,79,5690069243469,47,1966367100,119,6,1,404250964303,0,3,103,3176726948549,87,1966367100,55,1966367100,127,7,1,403923236453] ++ [0,4,119,2294094950,111,2294094950,95,2294094950,63,2294094950,191,7,1,327727850,0,1,63,3561003688750,255,8,1,0,0,2,191,2621822800,127,3231385891624])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,191,255],27,255,-6995338030914,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,406217331403,0,3240562271424,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend [⟨1,405889603553,0,3240234543574,[(0, 327727850)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,191,255]⟩] [⟨2,405889603553,0,3240234543574,[(0, 327727850)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩])) (HAppend.hAppend [⟨3,405561875703,0,3239579087874,[(2, 655455700),(1, 655455700)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,405561875703,0,3239579087874,[(1, 655455700)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,405234147853,0,3238595904324,[(5, 983183550),(3, 983183550)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,405234147853,0,3238595904324,[(3, 983183550)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,404906420003,0,3237284992924,[(11, 1310911400),(7, 1310911400)],[15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,405234147853,0,3238595904324,[(5, 3175743764999)],[21,23,31,55,63,85,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,404906420003,0,3237284992924,[(21, 1310911400),(7, 3176071492849)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,404578692153,0,3235646353674,[(23, 1638639250),(15, 1638639250)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,404906420003,0,3237284992924,[(7, 5689413787769)],[39,47,55,63,103,111,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,404578692153,0,3235646353674,[(39, 1638639250),(15, 5689741515619)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,404578692153,0,3235646353674,[(39, 3176399220699),(23, 1638639250)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,404250964303,0,3233679986574,[(55, 1966367100),(47, 1966367100),(31, 1966367100)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,405234147853,0,3238595904324,[(5, 983183550)],[69,71,79,85,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,404906420003,0,3237284992924,[(69, 1310911400),(7, 1310911400)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,404578692153,0,3235646353674,[(71, 1638639250),(15, 1638639250)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,404906420003,0,3237284992924,[(69, 3176071492849),(21, 1310911400)],[85,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,404578692153,0,3235646353674,[(85, 1638639250),(71, 3176399220699),(23, 1638639250)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,404250964303,0,3233679986574,[(87, 1966367100),(79, 1966367100),(31, 1966367100)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,404578692153,0,3235646353674,[(71, 5689741515619),(39, 1638639250)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,404250964303,0,3233679986574,[(103, 1966367100),(79, 5690069243469),(47, 1966367100)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,404250964303,0,3233679986574,[(103, 3176726948549),(87, 1966367100),(55, 1966367100)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,403923236453,0,3231385891624,[(119, 2294094950),(111, 2294094950),(95, 2294094950),(63, 2294094950)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,327727850,0,2621822800,[(63, 3561003688750)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 2621822800),(127, 3231385891624)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,191]⟩
def initial : Sparse.Cells := [(26, 124, 51345894386268),(25, 24, 15232648660462),(24, 100, -287088267183794),(23, 24, -34647655187070),(22, 24, -31208468872680),(21, 7, -9116234657565),(20, 28, -151230112749506),(19, 10, -38156615317150),(18, 2, -7634600341930),(17, 9, -62913799018476),(16, 4, -27968243009656),(15, 1, -6993371663814),(14, 24, -70231439869538),(13, 7, -9645322092898),(12, 8, -10418553894360),(11, 3, -3911873628135),(10, 9, -50214756692680),(9, 4, -15269200683860),(8, 1, -3818611082365),(7, 5, -34960303762070),(6, 2, -13986743327628),(5, 3, -20980114991442),(4, 1, -6994354847364),(3, 2, -13988709694728),(2, 1, -6995010303064),(1, 1, -6995010303064),(0, 1, -6995338030914)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,88,[]⟩]
def batchB001 : List Choice := [⟨5,71,[]⟩]
def batchB002 : List Choice := [⟨7,30,[]⟩,⟨11,30,[21]⟩,⟨15,16,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩]
def batchB007 : List Choice := [⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,18,[]⟩,⟨71,10,[]⟩,⟨79,4,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB007))
end NOTTKernel.R08447

namespace NOTTKernel.R08447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08447
