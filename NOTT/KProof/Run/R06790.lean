import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009540916230,[],[[24539901070140000,7,0,1],[26346037788910000,7,3,4],[245399010701400000,4,4,5],[88593885905000000000,5,2,5],[3425900066000,12,2,5],[118269811055450000000,25,6,20,157],[13629880330000000,1,0],[13629880330000000,1,1],[13629880330000000,1,2],[13629880330000000,1,3],[13629880330000000,1,4],[13629880330000000,1,5],[13629880330000000,1,6]]⟩
def wire : List Int := (([7,1,-15962151418588,18,0,0,0,2984876378436,0,0,1,1,1,8177928196,0,1,0,2976698450240,2,1,1,5437503497417,0,1,0,-2452627118981,3,2,1,3294286296211,0,2,2,4286434402412,1,-6572216736030,5,2,1,4851748078,0,1,1,6652360236,7,3,1,3290960116093] ++ [0,2,5,-9858325104045,3,9978540354,11,3,1,3488760044,0,1,3,9872392608501,15,4,1,162579926,0,2,11,13304720472,7,13163190144668,19,3,1,3294886500265,0,1,3,-1800612162,23,4,1,3291560320147,0,2,19,13304720472,7,-2400816216,27,4,1,4088964098,0,2]) ++ ([19,13163190144668,11,-2400816216,31,5,1,762783980,0,3,27,16630900590,23,16453987680835,15,-3001020270,37,3,1,2370848173240,0,1,5,-7097989275486,39,4,1,5656956541255,0,2,37,-13144433472060,7,-9463985700648,47,5,1,2366159005088,0,2,39,16453987680835,15,-11829982125810,55,5,1,5657556745309] ++ [0,2,39,-3001020270,23,-11829982125810,63,6,1,2366759209142,0,3,55,19744785217002,47,-3601224324,31,-14195978550972,127,7,1,0,0,1,63,16567314463994]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,127],18,127,-15962151418588,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2984876378436,0,8656550743851,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,127]⟩] [⟨1,8177928196,0,5679852293611,[(0, 2976698450240)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,5437503497417,0,16540466624137,[(0, -2452627118981)],[2,3,7,11,15,19,23,27,31,39,47,55,63,127]⟩] [⟨3,3294286296211,0,12254032221725,[(2, 4286434402412),(1, -6572216736030)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4851748078,0,5673199933375,[(1, 6652360236)],[5,7,15,23,31,37,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3290960116093,0,15531525037420,[(5, -9858325104045),(3, 9978540354)],[7,15,23,31,39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3488760044,0,2381639613224,[(3, 9872392608501)],[11,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,162579926,0,2368334892752,[(11, 13304720472),(7, 13163190144668)],[15,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,3294886500265,0,15551156958280,[(3, -1800612162)],[19,23,27,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,3291560320147,0,18825323593857,[(19, 13304720472),(7, -2400816216)],[23,31,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,4088964098,0,2387966813612,[(19, 13163190144668),(11, -2400816216)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,762783980,0,2371335913022,[(27, 16630900590),(23, 16453987680835),(15, -3001020270)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,2370848173240,0,19873267448445,[(5, -7097989275486)],[37,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5656956541255,0,33017700920505,[(37, -13144433472060),(7, -9463985700648)],[39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2366159005088,0,16563713239670,[(39, 16453987680835),(15, -11829982125810)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5657556745309,0,36312099680996,[(39, -3001020270),(23, -11829982125810)],[55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2366759209142,0,16567314463994,[(55, 19744785217002),(47, -3601224324),(31, -14195978550972)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(63, 16567314463994)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63]⟩
def initial : Sparse.Cells := [(17, 32, 39161366948755),(16, 32, -490992695899053),(15, 9, -267451668181263),(14, 9, -142378554052865),(13, 4, -118116362928586),(12, 1, -20076789883598),(11, 14, -60089429885419),(10, 4, -21309265029488),(9, 5, -90173390542547),(8, 2, -33689615063859),(7, 5, -30928231218569),(6, 2, -13941228622533),(5, 3, -56503182470984),(4, 1, -12978800608112),(3, 2, -33686013839535),(2, 1, -18414778537569),(1, 1, -12985452968348),(0, 1, -15962151418588)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,23,[]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,12,[]⟩,⟨7,6,[]⟩,⟨11,20,[]⟩,⟨15,4,[]⟩,⟨19,6,[]⟩,⟨23,2,[]⟩,⟨27,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06790

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06790

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06790

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06790

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06790

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06790

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06790

namespace NOTTKernel.R06790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06790
