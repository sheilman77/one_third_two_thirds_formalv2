import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,77],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053471788775,[],[[28420844742070000,7,4,5],[284195188931000000,4,5,6],[841447605518000000000,5,3,6],[20071882573890000000,1,7],[1474011747172000000000,5,6,7],[66839735970000000,1,0],[66839735970000000,1,1],[66839735970000000,1,2],[66839735970000000,1,3],[66839735970000000,1,4],[66839735970000000,1,5],[66839735970000000,1,6]]⟩
def wire : List Int := (([8,6,-16985989256240,32,0,0,0,2053976072566,0,0,1,1,0,2888739704487,0,1,0,-834763631921,2,1,1,2047292098969,0,1,0,6683973597,3,2,1,2882055730890,0,2,2,-1669527263842,1,13367947194,5,2,1,3795349924496,0,1,1,-1813220440018,7,3,1,3788665950899] ++ ([0,2,5,20051920791,3,-2719830660027,9,2,1,2880066364568,0,1,1,17346679838,11,3,1,2873382390971,0,2,9,20051920791,3,26020019757,13,3,1,3786676584577,0,2,9,-2719830660027,5,26020019757,15,4,1,3779992610980,0,3,13,26735894388,11,-3626440880036,7,34693359676,23,4] ++ [1,233497407031,0,1,7,14220674175472,31,5,1,224824067112,0,2,23,43366699595,15,17775842719340,37,3,1,3581904438255,0,1,5,640336458723,39,4,1,3575220464658,0,2,37,26735894388,7,853781944964,45,4,1,3573231098336,0,2,37,34693359676,13,853781944964,47,5,1,3566547124739])) ++ (([0,3,45,33419867985,39,43366699595,15,1067227431205,55,5,1,20051920790,0,2,39,17775842719340,23,1067227431205,63,6,1,11378580871,0,3,55,52040039514,47,21331011263208,31,1280672917446,73,3,1,3401864293914,0,1,9,-1565393788038,75,4,1,3395180320317,0,2,73,26735894388,11,-2087191717384] ++ [77,4,1,4308474513923,0,2,73,-3626440880036,13,-2087191717384,79,5,1,4301790540326,0,3,77,33419867985,75,-4533051100045,15,-2608989646730,95,6,1,746621996458,0,2,79,21331011263208,31,-3130787576076,109,5,1,4095029027682,0,2,77,1067227431205,45,-2608989646730,111,6,1,4088345054085,0,3]) ++ ([109,40103841582,79,1280672917446,47,-3130787576076,127,7,1,533176510217,0,3,111,24886179807076,95,1494118403687,63,-3652585505422,205,5,1,3775298003706,0,1,77,2665882551085,207,6,1,3768614030109,0,2,205,40103841582,79,3199059061302,223,7,1,213445486241,0,2,207,24886179807076,95,3732235571519,237,6] ++ [1,3561852517465,0,2,205,1280672917446,109,3199059061302,239,7,1,3555168543868,0,3,237,46787815179,207,1494118403687,111,3732235571519,255,8,1,0,0,3,239,28441348350944,223,1707563889928,127,4265412081736])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,205,207,223,237,239,255],32,255,-16985989256240,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2053976072566,0,11570094272233,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (HAppend.hAppend [⟨1,2888739704487,0,13246305509672,[(0, -834763631921)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,205,207,223,237,239,255]⟩] [⟨2,2047292098969,0,11563410298636,[(0, 6683973597)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2882055730890,0,13232937562478,[(2, -1669527263842),(1, 13367947194)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3795349924496,0,15972820143296,[(1, -1813220440018)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3788665950899,0,15952768222505,[(5, 20051920791),(3, -2719830660027)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2880066364568,0,16062953253855,[(1, 17346679838)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2873382390971,0,16042901333064,[(9, 20051920791),(3, 26020019757)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3786676584577,0,19696078107488,[(9, -2719830660027),(5, 26020019757)],[13,15,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3779992610980,0,19669342213100,[(13, 26735894388),(11, -3626440880036),(7, 34693359676)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,233497407031,0,1732094047033,[(7, 14220674175472)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,224824067112,0,1893499493760,[(23, 43366699595),(15, 17775842719340)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3581904438255,0,18467445229556,[(5, 640336458723)],[37,39,45,47,55,63,109,111,127,237,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3575220464658,0,18440709335168,[(37, 26735894388),(7, 853781944964)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3573231098336,0,21977257707507,[(37, 34693359676),(13, 853781944964)],[45,47,63,109,111,127,237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3566547124739,0,21943837839522,[(45, 33419867985),(39, 43366699595),(15, 1067227431205)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,20051920790,0,664866615828,[(39, 17775842719340),(23, 1067227431205)],[55,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,11378580871,0,612826576314,[(55, 52040039514),(47, 21331011263208),(31, 1280672917446)],[63,127,255]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3401864293914,0,22264495518998,[(9, -1565393788038)],[73,75,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3395180320317,0,22237759624610,[(73, 26735894388),(11, -2087191717384)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4308474513923,0,26804230592640,[(73, -3626440880036),(13, -2087191717384)],[77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4301790540326,0,26770810724655,[(77, 33419867985),(75, -4533051100045),(15, -2608989646730)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,746621996458,0,5439799461447,[(79, 21331011263208),(31, -3130787576076)],[95,127,223,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨23,4095029027682,0,29191695730394,[(77, 1067227431205),(45, -2608989646730)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4088345054085,0,29151591888812,[(109, 40103841582),(79, 1280672917446),(47, -3130787576076)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,533176510217,0,4265412081736,[(111, 24886179807076),(95, 1494118403687),(63, -3652585505422)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨26,3775298003706,0,26633847538586,[(77, 2665882551085)],[205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,3768614030109,0,26593743697004,[(205, 40103841582),(79, 3199059061302)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,213445486241,0,1707563889928,[(207, 24886179807076),(95, 3732235571519)],[223,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨29,3561852517465,0,28488136166123,[(205, 1280672917446),(109, 3199059061302)],[237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,3555168543868,0,28441348350944,[(237, 46787815179),(207, 1494118403687),(111, 3732235571519)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 28441348350944),(223, 1707563889928),(127, 4265412081736)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,205,207,223,237,239]⟩
def initial : Sparse.Cells := [(31, 202, 1050863497302432),(30, 63, -1170045452512740),(29, 9, -165575464645668),(28, 44, 71165388179253),(27, 18, -363743109737443),(26, 3, -59303166834682),(25, 95, -122408343395305),(24, 36, -802402580307290),(23, 6, -129308670931136),(22, 26, -110080863470166),(21, 15, -352546140347037),(20, 3, -67300814487937),(19, 4, -79791170989595),(18, 1, -19368799996361),(17, 33, -24139129489521),(16, 7, -22458079872573),(15, 15, -293036672199159),(14, 3, -57382569796624),(13, 4, -77915355355070),(12, 1, -18993636869456),(11, 11, -43061228734413),(10, 3, -18847777688478),(9, 8, -166550292899440),(8, 2, -40131190176772),(7, 3, -54187531735470),(6, 1, -17803406208323),(5, 3, -61509800214894),(4, 1, -19633973328179),(3, 2, -36456217487452),(2, 1, -16979305282643),(1, 1, -17820752888161),(0, 1, -16985989256240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,22,[]⟩,⟨5,20,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,40,[1,2]⟩,⟨31,4,[]⟩,⟨37,5,[]⟩,⟨39,4,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R05479

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05479

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05479

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05479

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05479

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05479

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R05479

namespace NOTTKernel.R05479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,77],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05479
