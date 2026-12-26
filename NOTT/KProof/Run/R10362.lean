import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006796205945,[],[[358237796865600000,0,6,7],[158573253145500000,4,5,6],[13767772158500000,7,6,7],[17808471403210000,7,7,8],[167426514371700000,6,8],[7551339940000000,1,0],[7551339940000000,1,1],[7551339940000000,1,2],[7551339940000000,1,3],[7551339940000000,1,4],[7551339940000000,1,5],[7551339940000000,1,6],[7551339940000000,1,7],[7551339940000000,1,8]]⟩
def wire : List Int := ((([9,7,-17479355558054,34,0,0,0,1681061349659,0,0,1,1,0,1680306215665,0,1,0,755133994,2,1,0,1680306215665,0,1,0,755133994,3,2,1,1679551081671,0,2,2,1510267988,1,1510267988,5,2,1,2277887296764,0,1,1,-1195162162198,7,3,1,2277132162770] ++ [0,2,5,2265401982,3,-1792743243297,15,4,1,2734016334066,0,1,7,-1827536685184,23,4,1,2276377028776,0,1,7,3020535976,31,5,1,2848702528362,0,2,23,-2861627497930,15,-573430971480,47,5,1,1032087340328,0,1,15,8509644968690,63,6,1,1146773534624,0,2,47,-688117165776]) ++ ([31,10211573962428,95,6,1,2599263404684,0,1,31,1496634742068,127,7,1,897334410946,0,2,95,11913502956166,63,1746073865746,143,5,1,1886561718875,0,1,15,7819651044611,159,6,1,2001247913171,0,2,143,-688117165776,31,8667105659802,175,6,1,184632725137,0,2,143,10211573962428,47,8667105659802] ++ [191,7,1,299318919433,0,3,175,-802803360072,159,11913502956166,63,9514560274993,223,7,1,1751808789493,0,2,159,1746073865746,95,5932182306337,255,8,1,49879795755,0,3,223,13615431949904,191,1995512989424,127,6779636921528,261,3,1,2228007501009,0,1,5,149639387265,263,4,1,2227252367015,0,2])) ++ (([261,3020535976,7,199519183020,271,5,1,2684136538311,0,2,263,-2284420856480,15,249398978775,279,5,1,2226497233021,0,2,263,3775669970,23,249398978775,287,6,1,2798822732607,0,3,279,-3433952997516,271,-688117165776,31,299278774530,303,6,1,982207544573,0,2,271,10211573962428,47,299278774530,319,7] ++ [1,1096893738869,0,3,303,-802803360072,287,11913502956166,63,349158570285,351,7,1,2549383608929,0,2,287,1746073865746,95,349158570285,383,8,1,847454615191,0,3,351,13615431949904,319,1995512989424,127,399038366040,399,6,1,1836681923120,0,2,271,8667105659802,143,299278774530,415,7,1,1951368117416,0,3]) ++ ([399,-802803360072,287,9514560274993,159,349158570285,431,7,1,134752929382,0,3,399,11913502956166,303,9514560274993,175,349158570285,447,8,1,249439123678,0,4,431,-917489554368,415,13615431949904,319,10362014890184,191,399038366040,479,8,1,1701928993738,0,3,415,1995512989424,351,6779636921528,223,399038366040,511,9,1,0] ++ [0,4,479,15317360943642,447,2244952113102,383,7627091536719,255,448918161795])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,261,263,271,279,287,303,319,351,383,399,415,431,447,479,511],34,511,-17479355558054,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1681061349659,0,13178142225484,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,261,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,1680306215665,0,13177387091490,[(0, 755133994)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,261,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,1680306215665,0,13177387091490,[(0, 755133994)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,1679551081671,0,13175876823502,[(2, 1510267988),(1, 1510267988)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2277887296764,0,14970885468781,[(1, -1195162162198)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,261,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2277132162770,0,14968620066799,[(5, 2265401982),(3, -1792743243297)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2734016334066,0,16796156751983,[(7, -1827536685184)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2276377028776,0,16324575413567,[(7, 3020535976)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2848702528362,0,19186202911497,[(23, -2861627497930),(15, -573430971480)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1032087340328,0,8286511783293,[(15, 8509644968690)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1146773534624,0,8974628949069,[(47, -688117165776),(31, 10211573962428)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2599263404684,0,19142058039489,[(31, 1496634742068)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,897334410946,0,7228555083323,[(95, 11913502956166),(63, 1746073865746)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1886561718875,0,11853201753575,[(15, 7819651044611)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2001247913171,0,14357934107385,[(143, -688117165776),(31, 8667105659802)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,184632725137,0,1641627791147,[(143, 10211573962428),(47, 8667105659802)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,299318919433,0,2444431151219,[(175, -802803360072),(159, 11913502956166),(63, 9514560274993)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,1751808789493,0,14064350111699,[(159, 1746073865746),(95, 5932182306337)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,49879795755,0,448918161795,[(223, 13615431949904),(191, 1995512989424),(127, 6779636921528)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,2228007501009,0,16749974807995,[(5, 149639387265)],[261,263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,2227252367015,0,16746954272019,[(261, 3020535976),(7, 199519183020)],[263,271,279,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2684136538311,0,19031375128499,[(263, -2284420856480),(15, 249398978775)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2226497233021,0,18102154484793,[(263, 3775669970),(23, 249398978775)],[279,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,2798822732607,0,21536107482309,[(279, -3433952997516),(271, -688117165776),(31, 299278774530)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,982207544573,0,8819801166071,[(271, 10211573962428),(47, 299278774530)],[303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1096893738869,0,9622604526143,[(303, -802803360072),(287, 11913502956166),(63, 349158570285)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2549383608929,0,21242523486623,[(287, 1746073865746),(95, 349158570285)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,847454615191,0,7627091536719,[(351, 13615431949904),(319, 1995512989424),(127, 399038366040)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1836681923120,0,13240965514900,[(271, 8667105659802),(143, 299278774530)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1951368117416,0,15860384063006,[(399, -802803360072),(287, 9514560274993),(159, 349158570285)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,134752929382,0,1327462558734,[(399, 11913502956166),(303, 9514560274993),(175, 349158570285)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,249439123678,0,2244952113102,[(431, -917489554368),(415, 13615431949904),(319, 10362014890184),(191, 399038366040)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,1701928993738,0,15317360943642,[(415, 1995512989424),(351, 6779636921528),(223, 399038366040)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 15317360943642),(447, 2244952113102),(383, 7627091536719),(255, 448918161795)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,261,263,271,279,287,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(33, 342, 433246217117476),(32, 80, -941609657018396),(31, 128, -90673058917489),(30, 26, -38275206721942),(29, 39, -493025557619817),(28, 10, -123884214587661),(27, 80, -644457365691581),(26, 26, -519254166431574),(25, 39, -420828652517745),(24, 10, -111002954697042),(23, 20, -435049351798730),(22, 7, -131572511855852),(21, 7, -146216969625132),(20, 4, -75133709096971),(19, 1, -18524123198993),(18, 54, -37165350897924),(17, 15, -189411075004869),(16, 24, -59386261192809),(15, 6, -19763621170539),(14, 9, -119497590265131),(13, 3, -39234820904733),(12, 15, -142186359517902),(11, 6, -121221243369474),(10, 9, -108160798677138),(9, 3, -37164839132496),(8, 6, -130201051821882),(7, 3, -57202102375086),(6, 3, -62693774038566),(5, 3, -57211163983014),(4, 1, -18673762586258),(3, 2, -34954180312144),(2, 1, -17478600424060),(1, 1, -17478600424060),(0, 1, -17479355558054)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,13,[]⟩,⟨7,11,[]⟩,⟨15,10,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB006 : List Choice := [⟨47,37,[9,11,12,13,14,15,16,17,18,19,25,26,27,28,29,30,31,32]⟩,⟨63,18,[2,4,5,6,7,8,9,12,13,14,15,16]⟩,⟨95,2,[]⟩,⟨127,20,[1,3,4,5,6,7,8,9,10,12,13,14,15,16,17,18,19]⟩,⟨143,2,[]⟩,⟨159,0,[]⟩,⟨175,9,[5,6,7]⟩]
def batchB013 : List Choice := [⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,4,[1,2,3]⟩,⟨261,4,[]⟩,⟨263,3,[]⟩,⟨271,2,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,1,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB006 batchB013))⟩
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB006 passB013))
end NOTTKernel.R10362

namespace NOTTKernel.R10362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10362
