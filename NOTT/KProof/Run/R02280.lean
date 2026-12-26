import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,7,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009782515777,[],[[217524260652000000,0,4,5],[176725204034700000,0,5,6],[84320555101500000,4,3,4],[140917685888100000,4,4,5],[197514816674700000,4,5,6],[14103996733530000000,1,7],[420797917610000000000,5,6,7],[12228144720000000,1,0],[12228144720000000,1,1],[12228144720000000,1,2],[12228144720000000,1,3],[12228144720000000,1,4],[12228144720000000,1,5],[12228144720000000,1,6]]⟩
def wire : List Int := (([8,2,-12918744773987,32,0,0,0,1418959374653,0,0,1,1,0,1479121924295,0,1,0,-60162549642,2,1,1,1417736560181,0,1,0,1222814472,3,2,1,1641872549264,0,2,2,-448271978166,1,-325501249938,5,2,1,1724277971689,0,1,1,-490312094788,7,3,1,2451617300808] ++ ([0,2,5,-2182017987357,3,-2429234254632,9,2,1,573308194695,0,1,1,1811627459200,11,3,1,736058819664,0,2,9,-488251874907,3,2717441188800,13,3,1,818464242089,0,2,9,-735468142182,5,2717441188800,15,4,1,1545803571208,0,3,13,-2909357316476,11,-3238979006176,7,3623254918400,19,3] ++ [1,910704987486,0,1,3,2193502685334,23,4,1,1720449739030,0,2,19,-3238979006176,7,2924670247112,27,4,1,4891257886,0,2,19,3623254918400,11,2924670247112,31,5,1,814636009430,0,3,27,-4048723757720,23,4529068648000,15,3655837808890,37,3,1,910704987486,0,1,5,4615961559129,39,4])) ++ (([1,1638044316605,0,2,37,-2909357316476,7,5429534543332,45,4,1,4891257886,0,2,37,3623254918400,13,5429534543332,47,5,1,732230587005,0,3,45,-3636696645595,39,4529068648000,15,6243107527535,55,5,1,906876754827,0,2,39,3655837808890,23,4067864921015,63,6,1,1063025227,0,3,55,5434882377600] ++ [47,4387005370668,31,4881437905218,71,4,1,3440156031324,0,1,7,-2186902881717,79,5,1,2534342301724,0,2,71,4529068648000,15,-3175441612233,87,5,1,2708988469546,0,2,71,3655837808890,23,-3175441612233,95,6,1,1803174739946,0,3,87,5434882377600,79,4387005370668,31,-4163980342749,103,5,1,2626583047121]) ++ ([0,2,71,6243107527535,39,-4942693652580,111,6,1,1720769317521,0,3,103,5434882377600,79,7056680511738,47,-5931232383096,119,6,1,1895415485343,0,3,103,4387005370668,87,4881437905218,55,-5931232383096,127,7,1,989601755743,0,4,119,6340696107200,111,5118172932446,95,5695010889421,63,-6919771113612,215,6,1,1719386713803] ++ [0,1,87,5937610534458,223,7,1,813572984203,0,2,215,6340696107200,95,6927212290201,247,7,1,905813729600,0,2,215,5695010889421,119,6927212290201,255,8,1,0,0,3,247,7246509836800,223,6508583873624,127,7916814045944])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255],32,255,-12918744773987,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1418959374653,0,6017640361593,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1479121924295,0,6077802911235,[(0, -60162549642)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,1417736560181,0,7023596537576,[(0, 1222814472)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1641872549264,0,7471868515742,[(2, -448271978166),(1, -325501249938)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1724277971689,0,9342402518764,[(1, -490312094788)],[5,7,13,15,23,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2451617300808,0,13157573564840,[(5, -2182017987357),(3, -2429234254632)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,573308194695,0,4266175452035,[(1, 1811627459200)],[9,11,13,15,27,31,45,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,736058819664,0,4754427326942,[(9, -488251874907),(3, 2717441188800)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,818464242089,0,6624961329964,[(9, -735468142182),(5, 2717441188800)],[13,15,31,45,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1545803571208,0,9534318646440,[(13, -2909357316476),(11, -3238979006176),(7, 3623254918400)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,910704987486,0,5453011998230,[(3, 2193502685334)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,1720449739030,0,10407549485550,[(19, -3238979006176),(7, 2924670247112)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4891257886,0,1829757079830,[(19, 3623254918400),(11, 2924670247112)],[27,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,814636009430,0,5878480837550,[(27, -4048723757720),(23, 4529068648000),(15, 3655837808890)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,910704987486,0,5370606575805,[(5, 4615961559129)],[37,39,45,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1638044316605,0,9913116951000,[(37, -2909357316476),(7, 5429534543332)],[39,47,55,63,103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,4891257886,0,1747351657405,[(37, 3623254918400),(13, 5429534543332)],[45,47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,732230587005,0,5384048303000,[(45, -3636696645595),(39, 4529068648000),(15, 6243107527535)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,906876754827,0,6431925309932,[(39, 3655837808890),(23, 4067864921015)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1063025227,0,997042932332,[(55, 5434882377600),(47, 4387005370668),(31, 4881437905218)],[63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3440156031324,0,22351870182493,[(7, -2186902881717)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,2534342301724,0,17822801534493,[(71, 4529068648000),(15, -3175441612233)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2708988469546,0,18786890515282,[(71, 3655837808890),(23, -3175441612233)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,1803174739946,0,13435796163825,[(87, 5434882377600),(79, 4387005370668),(31, -4163980342749)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2626583047121,0,18469869355990,[(71, 6243107527535),(39, -4942693652580)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1720769317521,0,13034986978390,[(103, 5434882377600),(79, 7056680511738),(47, -5931232383096)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1895415485343,0,14173722127001,[(103, 4387005370668),(87, 4881437905218),(55, -5931232383096)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,989601755743,0,7916814045944,[(119, 6340696107200),(111, 5118172932446),(95, 5695010889421),(63, -6919771113612)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨28,1719386713803,0,12849279980824,[(87, 5937610534458)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,813572984203,0,6508583873624,[(215, 6340696107200),(95, 6927212290201)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,905813729600,0,7246509836800,[(215, 5695010889421),(119, 6927212290201)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 7246509836800),(223, 6508583873624),(127, 7916814045944)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(31, 213, 195421628117754),(30, 32, -148235499383723),(29, 45, -235328394527908),(28, 8, -78316480268150),(27, 136, -1022475777309679),(26, 24, -281732201195765),(25, 33, -353604438621196),(24, 7, -97435989071206),(23, 37, -464044337854795),(22, 8, -125817364543814),(21, 11, -172948117457079),(20, 3, -53740617071437),(19, 42, -164256229118314),(18, 9, -74858296969301),(17, 15, -109919508618789),(16, 3, -17025460090452),(15, 4, -42653919972054),(14, 1, -8853257859288),(13, 18, -182063327782568),(12, 5, -39153528435428),(11, 5, -67167052837882),(10, 2, -22283197140580),(9, 8, -107391173431778),(8, 2, -22654526236228),(7, 3, -32890851872984),(6, 1, -11167279864429),(5, 3, -47179908426286),(4, 1, -13469219418417),(3, 2, -26670202511248),(2, 1, -12917521959515),(1, 1, -12978907323629),(0, 1, -12918744773987)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,96,[]⟩]
def batchB001 : List Choice := [⟨3,69,[]⟩]
def batchB002 : List Choice := [⟨5,37,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,87,[]⟩]
def batchB005 : List Choice := [⟨11,33,[]⟩,⟨13,23,[]⟩,⟨15,12,[]⟩]
def batchB008 : List Choice := [⟨19,33,[]⟩,⟨23,12,[]⟩,⟨27,13,[]⟩,⟨31,4,[]⟩,⟨37,13,[]⟩,⟨39,6,[]⟩,⟨45,8,[]⟩]
def batchB015 : List Choice := [⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB008 batchB015)))⟩
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB008 passB015)))
end NOTTKernel.R02280

namespace NOTTKernel.R02280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,7,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02280
