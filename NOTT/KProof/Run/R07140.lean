import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011812557896,[],[[154964586847900000,0,6,7],[14819422162620000,7,0,1],[82317719740700000,4,4,5],[18569533104300000,7,5,6],[19831619937540000,7,6,7],[115255970683400000000,25,7,20,173],[14765697370000000,1,0],[14765697370000000,1,1],[14765697370000000,1,2],[14765697370000000,1,3],[14765697370000000,1,4],[14765697370000000,1,5],[14765697370000000,1,6],[14765697370000000,1,7]]⟩
def wire : List Int := (([8,1,-18019351635515,29,0,0,0,2685268709411,0,0,1,1,1,833513185561,0,1,0,1851755523850,2,1,1,4165734355936,0,1,0,-1480465646525,3,2,1,2806893745634,0,2,2,2717681220604,1,-3946761120146,5,2,1,891963915796,0,1,1,-116901460470,7,3,1,2865344475869] ++ ([0,2,5,-5920141680219,3,-175352190705,11,3,1,2805417175897,0,1,3,4429709211,15,4,1,3385340951412,0,2,11,-2319695102060,7,-2079985902172,21,3,1,7382848681,0,1,5,2653743201345,23,4,1,1980763408754,0,2,21,-7893522240292,7,3538324268460,31,5,1,2500759884297,0,2] ++ [23,-2599982377715,15,4422905335575,47,5,1,1828615223374,0,1,15,7783628640190,63,6,1,944034156259,0,2,47,5307486402690,31,9340354368228,79,5,1,2764740784804,0,1,15,3103000833040,95,6,1,1880159717689,0,2,79,5307486402690,31,3723600999648,111,6,1,1208015056766,0,2,79,9340354368228])) ++ (([47,3723600999648,127,7,1,323433989651,0,3,111,6192067469805,95,10897080096266,63,4344201166256,131,3,1,2483459755983,0,1,3,2519947837432,135,4,1,2541910486218,0,2,131,-233802920940,7,2843381827083,139,4,1,2481983186246,0,2,131,5906278948,11,2843381827083,143,5,1,3061906961761,0,3] ++ [139,-2899618877575,135,-2599982377715,15,3166815816734,151,5,1,1657329419103,0,2,135,4422905335575,23,3166815816734,159,6,1,2177325894646,0,3,151,-3119978853258,143,5307486402690,31,3490249806385,175,6,1,1505181233723,0,2,143,9340354368228,47,3490249806385,191,7,1,620600166608,0,3,175,6192067469805,159,10897080096266]) ++ ([63,3813683796036,207,6,1,2441306795153,0,2,143,3723600999648,79,1940603937906,223,7,1,1556725728038,0,3,207,6192067469805,159,4344201166256,95,2264037927557,239,7,1,884581067115,0,3,207,10897080096266,175,4344201166256,111,2264037927557,255,8,1,0,0,4,239,7076648536920,223,12453805824304,191,4964801332864] ++ [127,2587471917208])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255],29,255,-18019351635515,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2685268709411,0,10167120098410,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,833513185561,0,8315364574560,[(0, 1851755523850)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩] [⟨2,4165734355936,0,19752698372336,[(0, -1480465646525)],[2,3,7,11,15,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2806893745634,0,17035017151732,[(2, 2717681220604),(1, -3946761120146)],[3,7,11,15,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,891963915796,0,8432266035030,[(1, -116901460470)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2865344475869,0,17210369342437,[(5, -5920141680219),(3, -175352190705)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2805417175897,0,17703093024284,[(3, 4429709211)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3385340951412,0,20022788126344,[(11, -2319695102060),(7, -2079985902172)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,7382848681,0,5778522833685,[(5, 2653743201345)],[21,23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1980763408754,0,13672045073977,[(21, -7893522240292),(7, 3538324268460)],[23,31,63,95,127,151,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2500759884297,0,16272027451692,[(23, -2599982377715),(15, 4422905335575)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1828615223374,0,12239159486154,[(15, 7783628640190)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,944034156259,0,6931673083464,[(47, 5307486402690),(31, 9340354368228)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2764740784804,0,18119893755241,[(15, 3103000833040)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1880159717689,0,13484552013474,[(79, 5307486402690),(31, 3723600999648)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1208015056766,0,8779539387013,[(79, 9340354368228),(47, 3723600999648)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,323433989651,0,2587471917208,[(111, 6192067469805),(95, 10897080096266),(63, 4344201166256)],[127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,2483459755983,0,16931004990507,[(3, 2519947837432)],[131,135,139,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2541910486218,0,17164807911447,[(131, -233802920940),(7, 2843381827083)],[135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,2481983186246,0,17597604293322,[(131, 5906278948),(11, 2843381827083)],[139,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3061906961761,0,20497223170897,[(139, -2899618877575),(135, -2599982377715),(15, 3166815816734)],[143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1657329419103,0,12741902575872,[(135, 4422905335575),(23, 3166815816734)],[151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2177325894646,0,15861881429130,[(151, -3119978853258),(143, 5307486402690),(31, 3490249806385)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1505181233723,0,11156868802669,[(143, 9340354368228),(47, 3490249806385)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,620600166608,0,4964801332864,[(175, 6192067469805),(159, 10897080096266),(63, 3813683796036)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2441306795153,0,17973728633186,[(143, 3723600999648),(79, 1940603937906)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1556725728038,0,12453805824304,[(207, 6192067469805),(159, 4344201166256),(95, 2264037927557)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,884581067115,0,7076648536920,[(207, 10897080096266),(175, 4344201166256),(111, 2264037927557)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 7076648536920),(223, 12453805824304),(191, 4964801332864),(127, 2587471917208)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(28, 216, 246640125693072),(27, 48, -256964190572697),(26, 65, -670632180631535),(25, 19, -292145058077518),(24, 65, -255505177821274),(23, 19, -182359142539253),(22, 32, -469328036971142),(21, 9, -118825245693927),(20, 14, -262274677214848),(19, 4, -63045655281146),(18, 5, -83245894906025),(17, 2, -31856597618383),(16, 38, -140470853123406),(15, 10, -94684713219414),(14, 14, -197519335815160),(13, 5, -91703814547272),(12, 14, -123565416462190),(11, 5, -68300675511522),(10, 9, -165865362278170),(9, 4, -70361140732713),(8, 1, -13630754370790),(7, 5, -107218818712472),(6, 2, -36887633874825),(5, 3, -59451836927011),(4, 1, -16284497572135),(3, 2, -36896493293247),(2, 1, -19499817282040),(1, 1, -16167596111665),(0, 1, -18019351635515)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,21,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,10,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,7,[6]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,5,[4]⟩,⟨63,4,[2,3]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,3,[2]⟩,⟨127,3,[1,2]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07140

namespace NOTTKernel.R07140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07140

namespace NOTTKernel.R07140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07140

namespace NOTTKernel.R07140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07140

namespace NOTTKernel.R07140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07140

namespace NOTTKernel.R07140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07140

namespace NOTTKernel.R07140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07140
