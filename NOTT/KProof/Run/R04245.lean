import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030792579640,[],[[134521204350600000,4,3,4],[41674806451850000,7,4,5],[3236757385790000000,1,6],[30716145474930000000,1,7],[1099715170147000000000,5,5,7],[38490724550000000,1,0],[38490724550000000,1,1],[38490724550000000,1,2],[38490724550000000,1,3],[38490724550000000,1,4],[38490724550000000,1,5]]⟩
def wire : List Int := (([8,2,-29656931161211,31,0,0,0,3418384720799,0,0,1,1,0,3512467085112,0,1,0,-94082364313,2,1,1,3414535648344,0,1,0,3849072455,3,2,1,5644160497165,0,2,2,-4459249697642,1,-4263386824106,5,2,1,3508618012657,0,1,1,7698144910,7,3,1,5738242861478] ++ ([0,2,5,-6688874546463,3,-282247092939,9,2,1,2065474532384,0,1,1,2893985105456,11,3,1,4197167944437,0,2,9,-6395080236159,3,4340977658184,13,3,1,2061625459929,0,2,9,11547217365,5,4340977658184,15,4,1,4291250308750,0,3,13,-8918499395284,11,-376329457252,7,5787970210912,23,4] ++ [1,1778366436217,0,1,7,15839505701044,31,5,1,331373883489,0,2,23,7234962763640,15,19799382126305,35,3,1,7608361729601,0,1,3,-5892603697308,39,4,1,7702444093914,0,2,35,-376329457252,7,-7856804929744,43,4,1,6161369176873,0,2,35,5787970210912,11,-7856804929744,47,5,1,6255451541186])) ++ (([0,3,43,-470411821565,39,7234962763640,15,-9821006162180,55,5,1,3742567668653,0,2,39,19799382126305,23,-9821006162180,63,6,1,2295575115925,0,3,55,8681955316368,47,23759258551566,31,-11785207394616,71,4,1,5414567122899,0,1,7,1294702954316,79,5,1,3967574570171,0,2,71,7234962763640,15,1618378692895] ++ [87,5,1,1454690697638,0,2,71,19799382126305,23,1618378692895,95,6,1,7698144910,0,3,87,8681955316368,79,23759258551566,31,1942054431474,103,5,1,7378768355335,0,2,71,-9821006162180,39,1618378692895,111,6,1,5931775802607,0,3,103,8681955316368,79,-11785207394616,47,1942054431474,119,6,1,3418891930074]) ++ ([0,3,103,23759258551566,87,-11785207394616,55,1942054431474,127,7,1,1971899377346,0,4,119,10128947869096,111,27719134976827,95,-13749408627052,63,2265730170053,171,5,1,4189469799527,0,1,43,9859496886730,175,6,1,4283552163840,0,2,171,-564494185878,47,11831396264076,191,7,1,323675738579,0,2,175,27719134976827] ++ [63,13803295641422,239,7,1,3959876425261,0,2,175,2265730170053,111,13803295641422,255,8,1,0,0,3,239,31679011402088,191,2589405908632,127,15775195018768])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255],31,255,-29656931161211,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3418384720799,0,17660173512719,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3512467085112,0,17754255877032,[(0, -94082364313)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩] [⟨2,3414535648344,0,22300812497293,[(0, 3849072455)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5644160497165,0,26760062194935,[(2, -4459249697642),(1, -4263386824106)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3508618012657,0,19189701212395,[(1, 7698144910)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5738242861478,0,27042309287874,[(5, -6688874546463),(3, -282247092939)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2065474532384,0,14860270771576,[(1, 2893985105456)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4197167944437,0,23390893492243,[(9, -6395080236159),(3, 4340977658184)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2061625459929,0,14848723554211,[(9, 11547217365),(5, 4340977658184)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4291250308750,0,23767222949495,[(13, -8918499395284),(11, -376329457252),(7, 5787970210912)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1778366436217,0,11202803586830,[(7, 15839505701044)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,331373883489,0,3967840823190,[(23, 7234962763640),(15, 19799382126305)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7608361729601,0,44497709535475,[(3, -5892603697308)],[35,39,43,47,55,63,103,111,119,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,7702444093914,0,44874038992727,[(35, -376329457252),(7, -7856804929744)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6161369176873,0,39603543586311,[(35, 5787970210912),(11, -7856804929744)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6255451541186,0,40151960101620,[(43, -470411821565),(39, 7234962763640),(15, -9821006162180)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3742567668653,0,25074656866422,[(39, 19799382126305),(23, -9821006162180)],[55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2295575115925,0,16392701550054,[(55, 8681955316368),(47, 23759258551566),(31, -11785207394616)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5414567122899,0,30507123834389,[(7, 1294702954316)],[71,79,87,95,103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3967574570171,0,25785044943282,[(71, 7234962763640),(15, 1618378692895)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1454690697638,0,10707741708084,[(71, 19799382126305),(23, 1618378692895)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,7698144910,0,2025786391716,[(87, 8681955316368),(79, 23759258551566),(31, 1942054431474)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,7378768355335,0,49663401439430,[(71, -9821006162180),(39, 1618378692895)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5931775802607,0,43494329995595,[(103, 8681955316368),(79, -11785207394616),(47, 1942054431474)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3418891930074,0,25904142887864,[(103, 23759258551566),(87, -11785207394616),(55, 1942054431474)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1971899377346,0,15775195018768,[(119, 10128947869096),(111, 27719134976827),(95, -13749408627052),(63, 2265730170053)],[127,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨26,4189469799527,0,29744046699581,[(43, 9859496886730)],[171,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,4283552163840,0,30308540885459,[(171, -564494185878),(47, 11831396264076)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,323675738579,0,2589405908632,[(175, 27719134976827),(63, 13803295641422)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,3959876425261,0,31679011402088,[(175, 2265730170053),(111, 13803295641422)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 31679011402088),(191, 2589405908632),(127, 15775195018768)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(30, 244, 712579978650598),(29, 60, -1418534969386703),(28, 60, -116775123554547),(27, 23, -615540373740269),(26, 5, -135305814940289),(25, 124, -1764339149378584),(24, 22, -489089962953354),(23, 37, -1365828328290267),(22, 8, -331968861891463),(21, 28, -207217487118266),(20, 6, -94590924074286),(19, 11, -318257586731546),(18, 3, -101239307386035),(17, 37, -649496793013913),(16, 8, -197429436484229),(15, 18, -690377220623958),(14, 5, -184603299373939),(13, 5, -209358429483363),(12, 2, -79911939530644),(11, 11, -129175151024082),(10, 3, -57604899145851),(9, 8, -251670197179591),(8, 2, -52247818925133),(7, 3, -92696885475887),(6, 1, -26857028420068),(5, 3, -105123416248983),(4, 1, -29743315380614),(3, 2, -68126732136028),(2, 1, -29653082088756),(1, 1, -29751013525524),(0, 1, -29656931161211)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,20,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,34,[]⟩,⟨11,7,[]⟩,⟨13,18,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,5,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB014 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,6,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB014))⟩
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB014))
end NOTTKernel.R04245

namespace NOTTKernel.R04245
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04245
