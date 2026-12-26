import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006466107528,[],[[152239220065900000,0,3,4],[688291147424800000,0,4,5],[82776866083200000,4,1,2],[132984610390000000,1,6],[7552457301040000000,1,7],[8082634410000000,1,0],[8082634410000000,1,1],[8082634410000000,1,2],[8082634410000000,1,3],[8082634410000000,1,4],[8082634410000000,1,5]]⟩
def wire : List Int := (([8,7,-9686774744125,29,0,0,0,833655330296,0,0,1,1,0,893108625364,0,1,0,-59453295068,2,1,0,-55183152485,0,1,0,888838482781,3,2,1,4270142583,0,2,2,-118906590136,1,1777676965562,5,2,1,1659807464247,0,1,1,-1533397677766,7,3,1,770968981466] ++ ([0,2,5,2666515448343,3,-2300096516649,11,3,1,3461879142,0,1,3,2424790323,15,4,1,770160718025,0,2,11,-3066795355532,7,3233053764,21,3,1,1658999200806,0,1,5,1524816990982,23,4,1,770160718025,0,2,21,3555353931124,7,1525625254423,31,5,1,769352454584,0,2] ++ [23,4041317205,15,4041317205,37,3,1,1658999200806,0,1,5,6885336264571,39,4,1,770160718025,0,2,37,3555353931124,7,6886144528012,47,5,1,769352454584,0,2,39,4041317205,15,6886952791453,53,4,1,1658190937365,0,2,37,1525625254423,21,3233053764,55,5,1,769352454584,0,3])) ++ ([53,4444192413905,39,1526433517864,23,4041317205,63,6,1,768544191143,0,3,55,4849580646,47,4849580646,31,4849580646,79,5,1,756862256986,0,1,15,66492305195,95,6,1,756053993545,0,2,79,4849580646,31,79790766234,111,6,1,756053993545,0,2,79,6887761054894,47,79790766234,127,7] ++ ([1,755245730104,0,3,111,5657844087,95,5657844087,63,93089227273,165,4,1,903753470702,0,1,37,3020982920416,167,5,1,14914987921,0,2,165,4444192413905,39,3776228650520,175,6,1,14106724480,0,2,167,4849580646,47,4531474380624,181,5,1,902945207261,0,2,165,1526433517864,53,3776228650520] ++ [183,6,1,14106724480,0,3,181,5333030896686,167,1527241781305,55,4531474380624,191,7,1,13298461039,0,3,183,5657844087,175,5657844087,63,5286720110728,239,7,1,808263441,0,2,175,93089227273,111,5286720110728,255,8,1,0,0,3,239,6466107528,191,106387688312,127,6041965840832])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255],29,255,-9686774744125,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,833655330296,0,3107560024327,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255]⟩] (HAppend.hAppend [⟨1,893108625364,0,4115305097244,[(0, -59453295068)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255]⟩] [⟨2,-55183152485,0,2218721541546,[(0, 888838482781)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,4270142583,0,2337628131682,[(2, -118906590136),(1, 1777676965562)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1659807464247,0,8071747198998,[(1, -1533397677766)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,770968981466,0,5405231750655,[(5, 2666515448343),(3, -2300096516649)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3461879142,0,2335203341359,[(3, 2424790323)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,770160718025,0,5401998696891,[(11, -3066795355532),(7, 3233053764)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1658999200806,0,8202915161352,[(5, 1524816990982)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,770160718025,0,4647561230228,[(21, 3555353931124),(7, 1525625254423)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,769352454584,0,5397957379686,[(23, 4041317205),(15, 4041317205)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1658999200806,0,7435987497091,[(5, 6885336264571)],[37,39,47,53,55,63,111,127,165,167,175,181,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,770160718025,0,3880633565967,[(37, 3555353931124),(7, 6886144528012)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,769352454584,0,4631029715425,[(39, 4041317205),(15, 6886952791453)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1658190937365,0,9087712326928,[(37, 1525625254423),(21, 3233053764)],[53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,769352454584,0,4643519913023,[(53, 4444192413905),(39, 1526433517864),(23, 4041317205)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,768544191143,0,5393107799040,[(55, 4849580646),(47, 4849580646),(31, 4849580646)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,756862256986,0,6052473265565,[(15, 66492305195)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,756053993545,0,6047623684919,[(79, 4849580646),(31, 79790766234)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,756053993545,0,5293186218256,[(79, 6887761054894),(47, 79790766234)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,755245730104,0,6041965840832,[(111, 5657844087),(95, 5657844087),(63, 93089227273)],[127,255]⟩]) (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨21,903753470702,0,4548597329352,[(37, 3020982920416)],[165,167,175,181,183,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,14914987921,0,104404915447,[(165, 4444192413905),(39, 3776228650520)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,14106724480,0,99555334801,[(167, 4849580646),(47, 4531474380624)],[175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨24,902945207261,0,5445076429085,[(165, 1526433517864),(53, 3776228650520)],[181,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,14106724480,0,112045532399,[(181, 5333030896686),(167, 1527241781305),(55, 4531474380624)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,13298461039,0,106387688312,[(183, 5657844087),(175, 5657844087),(63, 5286720110728)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,808263441,0,6466107528,[(175, 93089227273),(111, 5286720110728)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 6466107528),(191, 106387688312),(127, 6041965840832)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239]⟩
def initial : Sparse.Cells := [(28, 144, 106778037238190),(27, 28, 48544893837049),(26, 60, 47109406263405),(25, 18, 32321560014383),(24, 3, -4914655583246),(23, 14, 19772715589176),(22, 5, 7896601319760),(21, 1, -1373306531972),(20, 56, -333790662258360),(19, 14, -46545152484141),(18, 14, -136816344320977),(17, 5, -52770671595287),(16, 28, -153194083451322),(15, 10, -39610431124954),(14, 2, -12620239870178),(13, 9, -28931403059430),(12, 4, -10279199164253),(11, 1, -4394289452388),(10, 9, -84788037525026),(9, 4, -31721276258609),(8, 1, -9754808725977),(7, 5, -53103133121262),(6, 2, -16880544344465),(5, 3, -30098697227025),(4, 1, -11279625716959),(3, 2, -16885393925111),(2, 1, -8797936261344),(1, 1, -9746228039193),(0, 1, -9686774744125)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,71,[]⟩]
def batchB001 : List Choice := [⟨5,26,[]⟩,⟨7,21,[]⟩,⟨11,30,[21]⟩,⟨15,12,[]⟩]
def batchB005 : List Choice := [⟨21,4,[]⟩,⟨23,5,[]⟩,⟨31,6,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R08303

namespace NOTTKernel.R08303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08303
