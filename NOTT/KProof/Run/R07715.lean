import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023846126859,[],[[45017071209260000,7,5,6],[1601620822335000000000,5,6,8],[49829287907400000,26,7,20000,163707],[145004314929550000000,26,8,20,177],[26495696510000000,1,0],[26495696510000000,1,1],[26495696510000000,1,2],[26495696510000000,1,3],[26495696510000000,1,4],[26495696510000000,1,5],[26495696510000000,1,6],[26495696510000000,1,7],[26495696510000000,1,8]]⟩
def wire : List Int := (([9,1,-32475084627498,23,0,0,0,3920518183597,0,0,1,1,1,3917868613946,0,1,0,2649569651,2,1,1,3917868613946,0,1,0,2649569651,3,2,1,3915219044295,0,2,2,5299139302,1,5299139302,5,2,1,3915219044295,0,1,1,5299139302,7,3,1,3912569474644] ++ [0,2,5,7948708953,3,7948708953,15,4,1,6630440032235,0,1,7,-10871482230364,23,4,1,3909919904993,0,1,7,10598278604,31,5,1,6627790462584,0,2,23,-13589352787955,15,13247848255,47,5,1,1007184036752,0,1,15,28116279977415,63,6,1,1004534467101,0,2,47,15897417906]) ++ ([31,33739535972898,79,5,1,7926255938840,0,1,15,-6479079533025,95,6,1,7923606369189,0,2,79,15897417906,31,-7774895439630,111,6,1,2302999943357,0,2,79,33739535972898,47,-7774895439630,127,7,1,2300350373706,0,3,111,18546987557,95,39362791968381,63,-9070711346235,151,5,1,2910684577194,0,1] ++ ([23,4996176638995,159,6,1,5628555134785,0,2,151,-16307223345546,31,5995411966794,191,7,1,5299139302,0,2,159,39362791968381,63,6994647294593,223,7,1,6924371041390,0,2,159,-9070711346235,95,6994647294593,255,8,1,1301115045907,0,3,223,44986047963864,191,-10366527252840,127,7993882622392,367,7,1,1001884897450] ++ [0,1,111,9107805321349,383,8,1,999235327799,0,2,367,21196557208,127,10408920367256,511,9,1,0,0,2,383,8993117950191,255,11710035413163])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511],23,511,-32475084627498,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3920518183597,0,25614748037779,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] [⟨1,3917868613946,0,25612098468128,[(0, 2649569651)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,3917868613946,0,25612098468128,[(0, 2649569651)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (HAppend.hAppend [⟨3,3915219044295,0,25606799328826,[(2, 5299139302),(1, 5299139302)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3915219044295,0,25606799328826,[(1, 5299139302)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3912569474644,0,25598850619873,[(5, 7948708953),(3, 7948708953)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6630440032235,0,36470332850237,[(7, -10871482230364)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3909919904993,0,28488338639859,[(7, 10598278604)],[23,31,63,95,127,151,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6627790462584,0,42077691427814,[(23, -13589352787955),(15, 13247848255)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1007184036752,0,8354052872822,[(15, 28116279977415)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1004534467101,0,8338155454916,[(47, 15897417906),(31, 33739535972898)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,7926255938840,0,51861655801646,[(15, -6479079533025)],[79,95,111,127,223,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7923606369189,0,58764830285828,[(79, 15897417906),(31, -7774895439630)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2302999943357,0,18122119828748,[(79, 33739535972898),(47, -7774895439630)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2300350373706,0,19402038317447,[(111, 18546987557),(95, 39362791968381),(63, -9070711346235)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,2910684577194,0,24399076783158,[(23, 4996176638995)],[151,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5628555134785,0,40706300128704,[(151, -16307223345546),(31, 5995411966794)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5299139302,0,1343508160323,[(159, 39362791968381),(63, 6994647294593)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,6924371041390,0,56696083377027,[(159, -9070711346235),(95, 6994647294593)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1301115045907,0,11710035413163,[(223, 44986047963864),(191, -10366527252840),(127, 7993882622392)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) (HAppend.hAppend [⟨20,1001884897450,0,9014314507399,[(111, 9107805321349)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,999235327799,0,8993117950191,[(367, 21196557208),(127, 10408920367256)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 8993117950191),(255, 11710035413163)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383]⟩
def initial : Sparse.Cells := [(22, 90, 231756077470122),(21, 30, -232350247266768),(20, 6, -62531661778668),(19, 60, -508289338558620),(18, 18, -846154118743500),(17, 18, -57379921905468),(16, 9, -363372525043785),(15, 3, -82357236875979),(14, 24, -419759853645492),(13, 6, -117178493706762),(12, 9, -464097017234937),(11, 3, -149429246918943),(10, 9, -111224350228449),(9, 3, -45643168387623),(8, 6, -268066089931932),(7, 3, -97345766792964),(6, 3, -129992008319868),(5, 3, -97377561628776),(4, 1, -32467135918545),(3, 2, -64934271837090),(2, 1, -32472435057847),(1, 1, -32472435057847),(0, 1, -32475084627498)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,10,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07715

namespace NOTTKernel.R07715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07715

namespace NOTTKernel.R07715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07715

namespace NOTTKernel.R07715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07715

namespace NOTTKernel.R07715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07715

namespace NOTTKernel.R07715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07715

namespace NOTTKernel.R07715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07715
