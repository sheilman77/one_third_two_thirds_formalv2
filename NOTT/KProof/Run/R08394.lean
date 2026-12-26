import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055386780623,[],[[21552643880500000,4,5,6],[48922367805970000,7,6,7],[30611207414660000000,1,8],[1837270125867000000000,5,7,8],[61540867360000000,1,0],[61540867360000000,1,1],[61540867360000000,1,2],[61540867360000000,1,3],[61540867360000000,1,4],[61540867360000000,1,5],[61540867360000000,1,6],[61540867360000000,1,7]]⟩
def wire : List Int := (([9,7,-30288047562320,29,0,0,0,3110353435351,0,0,1,1,0,3104199348615,0,1,0,6154086736,2,1,0,3104199348615,0,1,0,6154086736,3,2,1,3098045261879,0,2,2,12308173472,1,12308173472,5,2,1,3113735586625,0,1,1,-19072476020,7,3,1,3107581499889] ++ ([0,2,5,18462260208,3,-28608714030,11,3,1,3091891175143,0,1,3,18462260208,15,4,1,6154662990838,0,2,11,-12251087262780,7,-12188325963796,21,3,1,3107581499889,0,1,5,18462260208,23,4,1,3101427413153,0,2,21,24616346944,7,24616346944,31,5,1,6164199228848,0,2] ++ [23,-15313859078475,15,-47681190050,37,3,1,2876364736339,0,1,5,712112550858,39,4,1,2870210649603,0,2,37,24616346944,7,949483401144,47,5,1,5917292140552,0,2,39,-15235407454745,15,1186854251430,53,4,1,2870210649603,0,2,37,24616346944,21,949483401144,55,5,1,2864056562867,0,3])) ++ ([53,30770433680,39,30770433680,23,1186854251430,63,6,1,5926828378562,0,3,55,-18376630894170,47,-57217428060,31,1424225101716,95,6,1,249679023758,0,1,31,35487121230540,127,7,1,12308173472,0,2,95,1661595952002,63,41401641435630,143,5,1,7366205432965,0,1,15,-6057712210635,159,6,1,7375741670975] ++ ([0,2,143,-57217428060,31,-7269254652762,175,6,1,7128834582679,0,2,143,1424225101716,47,-7269254652762,191,7,1,7138370820689,0,3,175,-66753666070,159,1661595952002,63,-8480797094889,223,7,1,1461221465885,0,2,159,41401641435630,95,-8480797094889,255,8,1,1223850615599,0,3,223,1898966802288,191,47316161640720] ++ [127,-9692339537016,415,7,1,6151891055376,0,1,159,8566954309193,447,8,1,5914520205090,0,2,415,1898966802288,191,9790804924792,479,8,1,237370850286,0,2,415,47316161640720,223,9790804924792,511,9,1,0,0,3,479,2136337652574,447,53230681845810,255,11014655540391])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,415,447,479,511],29,511,-30288047562320,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3110353435351,0,23171644000564,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3104199348615,0,23165489913828,[(0, 6154086736)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,3104199348615,0,23165489913828,[(0, 6154086736)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3098045261879,0,23153181740356,[(2, 12308173472),(1, 12308173472)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3113735586625,0,23200252714594,[(1, -19072476020)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3107581499889,0,23181790454386,[(5, 18462260208),(3, -28608714030)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3091891175143,0,26172264733087,[(3, 18462260208)],[11,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6154662990838,0,38423351995867,[(11, -12251087262780),(7, -12188325963796)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3107581499889,0,23181790454386,[(5, 18462260208)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3101427413153,0,23157174107442,[(21, 24616346944),(7, 24616346944)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6164199228848,0,38471033185917,[(23, -15313859078475),(15, -47681190050)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2876364736339,0,24402713325459,[(5, 712112550858)],[37,39,47,53,55,63,127,175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,2870210649603,0,24378096978515,[(37, 24616346944),(7, 949483401144)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5917292140552,0,42666740010945,[(39, -15235407454745),(15, 1186854251430)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2870210649603,0,24378096978515,[(37, 24616346944),(21, 949483401144)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2864056562867,0,24347326544835,[(53, 30770433680),(39, 30770433680),(23, 1186854251430)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5926828378562,0,42723957439005,[(55, -18376630894170),(47, -57217428060),(31, 1424225101716)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,249679023758,0,2983911955377,[(31, 35487121230540)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,12308173472,0,1322316003375,[(95, 1661595952002),(63, 41401641435630)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7366205432965,0,53271566584936,[(15, -6057712210635)],[143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,7375741670975,0,53328784012996,[(143, -57217428060),(31, -7269254652762)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7128834582679,0,58264063515041,[(143, 1424225101716),(47, -7269254652762)],[175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,7138370820689,0,58330817181111,[(175, -66753666070),(159, 1661595952002),(63, -8480797094889)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1461221465885,0,11927142577366,[(159, 41401641435630),(95, -8480797094889)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,1223850615599,0,11014655540391,[(223, 1898966802288),(191, 47316161640720),(127, -9692339537016)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6151891055376,0,49452499293294,[(159, 8566954309193)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,5914520205090,0,53230681845810,[(415, 1898966802288),(191, 9790804924792)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,237370850286,0,2136337652574,[(415, 47316161640720),(223, 9790804924792)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 2136337652574),(447, 53230681845810),(255, 11014655540391)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(28, 223, 1318366251905114),(27, 37, 28324385755481),(26, 70, -2857459942018875),(25, 14, -583513932479953),(24, 116, -935390456868786),(23, 23, -275776458004862),(22, 56, -2848816620559306),(21, 14, -686089345004205),(20, 14, -703451292808655),(19, 5, -242736851277611),(18, 37, -145562103767970),(17, 9, -75620971441026),(16, 28, -1244141456092602),(15, 10, -292622826337604),(14, 2, -58897257344054),(13, 9, -385050327360316),(12, 4, -117594678574050),(11, 1, -29588853400746),(10, 9, -395005062515886),(9, 4, -121062930027300),(8, 1, -30282503691396),(7, 5, -212448290224436),(6, 2, -60502246083808),(5, 3, -90878891723680),(4, 1, -30300965951604),(3, 2, -60539170604224),(2, 1, -30281893475584),(1, 1, -30281893475584),(0, 1, -30288047562320)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,10,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,4,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩]
def batchB015 : List Choice := [⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB015)⟩
end NOTTKernel.R08394

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08394

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08394

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08394

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08394

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08394

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB015)
end NOTTKernel.R08394

namespace NOTTKernel.R08394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08394
