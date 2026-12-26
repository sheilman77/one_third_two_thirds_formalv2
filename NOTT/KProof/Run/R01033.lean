import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,75],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061373631751,[],[[2774996246400000,4,5,6],[351394452679000000000,5,3,6],[700749283116000000000,5,6,7],[4621875395977000,12,4,6],[214911545288150000000,25,7,20,173],[76717039690000000,1,0],[76717039690000000,1,1],[76717039690000000,1,2],[76717039690000000,1,3],[76717039690000000,1,4],[76717039690000000,1,5],[76717039690000000,1,6],[76717039690000000,1,7]]⟩
def wire : List Int := (([8,4,-31221543701226,28,0,0,0,4359604537513,0,0,1,1,1,4703327286223,0,1,0,-343722748710,2,1,1,4351932833544,0,1,0,7671703969,3,2,1,4695655582254,0,2,2,-687445497420,1,15343407938,5,2,1,4695655582254,0,1,1,15343407938,7,3,1,4690004075553] ++ ([0,2,5,16954520103,3,16954520103,9,2,1,4695636157280,0,1,1,15382257886,11,3,1,4687964453311,0,2,9,23015111907,3,23073386829,13,3,1,4687964453311,0,2,9,23015111907,5,23073386829,15,4,1,4682312946610,0,3,13,22606026804,11,22606026804,7,30764515772,23,4] ++ [1,60456975607,0,1,7,18518188399784,31,5,1,52765846664,0,2,23,38455644715,15,23147735499730,39,4,1,4652562211853,0,1,7,149767454800,47,5,1,4644871082910,0,2,39,38455644715,15,187209318500,55,5,1,23015111907,0,2,39,23147735499730,23,187209318500,63,6,1,15323982964])) ++ ([0,3,55,46146773658,47,27777282599676,31,224651182200,73,3,1,8285465500932,0,1,9,-10769488030956,75,4,1,8277793796963,0,2,73,30686815876,11,-14359317374608,77,4,1,8277793796963,0,2,73,30686815876,13,-14359317374608,79,5,1,8272142290262,0,3,77,28257533505,75,28257533505,15,-17949146718260] ++ ([95,6,1,3642595190316,0,2,79,27777282599676,31,-21538976061912,111,6,1,8234700426562,0,2,79,224651182200,47,-21538976061912,127,7,1,3605153326616,0,3,111,32406829699622,95,262093045900,63,-25128805405564,203,5,1,4672640470347,0,1,75,18025766633080,207,6,1,4666988963646,0,2,203,33909040206] ++ [79,21630919959696,223,7,1,37441863700,0,2,207,32406829699622,95,25236073286312,239,7,1,4629547099946,0,2,207,262093045900,111,25236073286312,255,8,1,0,0,3,239,37036376799568,223,299534909600,127,28841226612928])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,203,207,223,239,255],28,255,-31221543701226,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4359604537513,0,21801146425958,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,4703327286223,0,22496263627347,[(0, -343722748710)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,203,207,223,239,255]⟩] [⟨2,4351932833544,0,21793474721989,[(0, 7671703969)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4695655582254,0,22480920219409,[(2, -687445497420),(1, 15343407938)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4695655582254,0,22480920219409,[(1, 15343407938)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4690004075553,0,22463965699306,[(5, 16954520103),(3, 16954520103)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4695636157280,0,27130429028005,[(1, 15382257886)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4687964453311,0,27107413916098,[(9, 23015111907),(3, 23073386829)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4687964453311,0,27107413916098,[(9, 23015111907),(5, 23073386829)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4682312946610,0,27084807889294,[(13, 22606026804),(11, 22606026804),(7, 30764515772)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,60456975607,0,3945777299522,[(7, 18518188399784)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,52765846664,0,3937072389564,[(23, 38455644715),(15, 23147735499730)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4652562211853,0,26906303480752,[(7, 149767454800)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4644871082910,0,31489703807040,[(39, 38455644715),(15, 187209318500)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,23015111907,0,3758567981022,[(39, 23147735499730),(23, 187209318500)],[55,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,15323982964,0,3712421207364,[(55, 46146773658),(47, 27777282599676),(31, 224651182200)],[63,127,255]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend [⟨16,8285465500932,0,50796727098384,[(9, -10769488030956)],[73,75,77,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,8277793796963,0,50766040282508,[(73, 30686815876),(11, -14359317374608)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,8277793796963,0,53341148329093,[(73, 30686815876),(13, -14359317374608)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,8272142290262,0,53312890795588,[(77, 28257533505),(75, 28257533505),(15, -17949146718260)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3642595190316,0,25535608195912,[(79, 27777282599676),(31, -21538976061912)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,8234700426562,0,61248056312550,[(79, 224651182200),(47, -21538976061912)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3605153326616,0,28841226612928,[(111, 32406829699622),(95, 262093045900),(63, -25128805405564)],[127,255]⟩])) (HAppend.hAppend (List.replicate 75 (default : Site)) (HAppend.hAppend [⟨23,4672640470347,0,32740273649428,[(75, 18025766633080)],[203,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4666988963646,0,32706364609222,[(203, 33909040206),(79, 21630919959696)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,37441863700,0,299534909600,[(207, 32406829699622),(95, 25236073286312)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4629547099946,0,37036376799568,[(207, 262093045900),(111, 25236073286312)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 37036376799568),(223, 299534909600),(127, 28841226612928)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(27, 170, 1015484786586672),(26, 45, -1122627344390303),(25, 45, 140201595577347),(24, 19, -494081766478347),(23, 4, -108195533841794),(22, 80, -1989503620547172),(21, 26, -1289663251228168),(20, 26, -637584307681236),(19, 15, -710485668192817),(18, 3, -134061038891658),(17, 4, -180298600374114),(16, 1, -42319372223006),(15, 28, -208041501665548),(14, 6, -63891898018286),(13, 11, -345618614087319),(12, 3, -94500997653964),(11, 11, -106829141802527),(10, 3, -39395734819012),(9, 8, -252730657915500),(8, 2, -63053718735312),(7, 3, -94931962843160),(6, 1, -31549884192050),(5, 3, -94950300018364),(4, 1, -31549923041998),(3, 2, -63451240536675),(2, 1, -31213871997257),(1, 1, -31565266449936),(0, 1, -31221543701226)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,27,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,24,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R01033

namespace NOTTKernel.R01033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,75],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01033
