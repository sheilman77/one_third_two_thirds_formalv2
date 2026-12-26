import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009763271362,[],[[530636869956200000,0,3,4],[140972665314800000,0,5,6],[77042186443700000,4,3,4],[5662600703600000,3,5,6,5],[12284283879090000,7,6,7],[7715066723660000000,1,8],[458006523472000000000,5,7,8],[10848079290000000,1,0],[10848079290000000,1,1],[10848079290000000,1,2],[10848079290000000,1,3],[10848079290000000,1,4],[10848079290000000,1,5],[10848079290000000,1,6],[10848079290000000,1,7]]⟩
def wire : List Int := (([9,7,-9550951925414,25,0,0,0,780185135794,0,0,1,1,0,779100327865,0,1,0,1084807929,2,1,0,779100327865,0,1,0,1084807929,3,2,1,834102231668,0,2,2,-110003807606,1,-110003807606,5,2,1,839368450323,0,1,1,-120536244916,7,3,1,894370354126] ++ [0,2,5,-165005711409,3,-180804367374,11,3,1,6508847571,0,1,3,2482780152291,15,4,1,66776970029,0,2,11,-241072489832,7,3310373536388,21,3,1,1552618795100,0,1,5,3166617665231,23,4,1,1607620698903,0,2,21,-220007615212,7,2453367320454,31,5,1,1543359714093,0,2]) ++ ([23,321304924050,15,-7382913720320,37,3,1,776391416704,0,1,5,188931100857,39,4,1,831393320507,0,2,37,-220007615212,7,251908134476,47,5,1,3799936410,0,2,39,4137966920485,15,314885168095,53,4,1,1489641761481,0,2,37,2453367320454,21,251908134476,55,5,1,1544643665284,0,3] ++ ([53,-275009519015,39,1740116975677,23,314885168095,63,6,1,1480382680474,0,3,55,385565908860,47,-8859496464384,31,377862201714,95,6,1,65146649477,0,1,31,10279005040844,127,7,1,2169615858,0,2,95,440839235333,63,10347491452312,159,6,1,1854690247129,0,1,31,-1867983198216,191,7,1,1791713213510] ++ [0,2,159,440839235333,63,-2179313731252,223,7,1,376477182513,0,2,159,11757218105460,95,-2179313731252,255,8,1,313500148894,0,3,223,503816268952,191,11825704516928,127,-2490644264288,479,8,1,62977033619,0,1,223,2508001191152,511,9,1,0,0,2,479,566793302571,255,2821501340046])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,479,511],25,511,-9550951925414,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,780185135794,0,4266525894563,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,479,511]⟩] [⟨1,779100327865,0,4265441086634,[(0, 1084807929)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,779100327865,0,4265441086634,[(0, 1084807929)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,834102231668,0,4375444894240,[(2, -110003807606),(1, -110003807606)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,839368450323,0,5279105056760,[(1, -120536244916)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,894370354126,0,5444110768169,[(5, -165005711409),(3, -180804367374)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6508847571,0,1892664741949,[(3, 2482780152291)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,66776970029,0,2133737231781,[(11, -241072489832),(7, 3310373536388)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1552618795100,0,11040813052391,[(5, 3166617665231)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1607620698903,0,11372006275985,[(21, -220007615212),(7, 2453367320454)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1543359714093,0,11050701351935,[(23, 321304924050),(15, -7382913720320)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,776391416704,0,5736811368959,[(5, 188931100857)],[37,39,47,53,55,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,831393320507,0,5956818984171,[(37, -220007615212),(7, 251908134476)],[39,47,55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3799936410,0,1818852063686,[(39, 4137966920485),(15, 314885168095)],[47,63,127,191,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1489641761481,0,10788904917915,[(37, 2453367320454),(21, 251908134476)],[53,55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1544643665284,0,11063914436930,[(53, -275009519015),(39, 1740116975677),(23, 314885168095)],[55,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1480382680474,0,10678348528070,[(55, 385565908860),(47, -8859496464384),(31, 377862201714)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,65146649477,0,771696311091,[(31, 10279005040844)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,2169615858,0,330857075758,[(95, 440839235333),(63, 10347491452312)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1854690247129,0,14832012599183,[(31, -1867983198216)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,1791713213510,0,14647205856974,[(159, 440839235333),(63, -2179313731252)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,376477182513,0,3074794493723,[(159, 11757218105460),(95, -2179313731252)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,313500148894,0,2821501340046,[(223, 503816268952),(191, 11825704516928),(127, -2490644264288)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨23,62977033619,0,566793302571,[(223, 2508001191152)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 566793302571),(255, 2821501340046)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(24, 110, 113699782215482),(23, 18, 9180826412260),(22, 92, -165261446927288),(21, 18, -35963195028476),(20, 37, -471918806689480),(19, 9, -115743614273944),(18, 37, -11845367398148),(17, 9, -6420720122404),(16, 28, -299121961058477),(15, 10, -72952959108554),(14, 2, -13279982503784),(13, 9, -54758187184493),(12, 4, -38462515132068),(11, 1, -9481472261544),(10, 9, -98931765490000),(9, 4, -28880451009760),(8, 1, -6503785697170),(7, 5, -34421965574840),(6, 2, -14354181545600),(5, 3, -29516759658740),(4, 1, -9670403362401),(3, 2, -19319741850182),(2, 1, -9549867117485),(1, 1, -9549867117485),(0, 1, -9550951925414)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,61,[]⟩]
def batchB001 : List Choice := [⟨5,42,[]⟩,⟨7,14,[]⟩]
def batchB003 : List Choice := [⟨11,45,[]⟩,⟨15,15,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R08419

namespace NOTTKernel.R08419
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08419
