import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002829574111,[],[[298897575682400000,0,2,3],[593789286422400000,0,3,4],[65611740213100000,0,5,6],[4174182016940000000,1,6],[4042248730000000,1,0],[4042248730000000,1,1],[4042248730000000,1,2],[4042248730000000,1,3],[4042248730000000,1,4],[4042248730000000,1,5]]⟩
def wire : List Int := (([7,2,-6699245809397,25,0,0,0,419843550932,0,0,1,1,0,419439326059,0,1,0,404224873,2,1,1,419439326059,0,1,0,404224873,3,2,1,419035101186,0,2,2,808449746,1,808449746,5,2,1,419035101186,0,1,1,808449746,7,3,1,418630876313] ++ ([0,2,5,1212674619,3,1212674619,9,2,1,419035101186,0,1,1,2989784206570,11,3,1,418630876313,0,2,9,1212674619,3,2990188431443,13,3,1,418630876313,0,2,9,1212674619,5,1212674619,15,4,1,418226651440,0,3,13,1616899492,11,1616899492,7,1616899492,18,2] ++ [1,419035101186,0,1,2,5938701313970,19,3,1,418630876313,0,2,18,1212674619,3,5939105538843,23,4,1,418226651440,0,2,19,1616899492,7,5939509763716,27,4,1,418226651440,0,2,19,2990592656316,11,1616899492,31,5,1,417822426567,0,3,27,2021124365,23,2021124365,15,2021124365])) ++ ([39,4,1,418226651440,0,1,7,1616899492,47,5,1,417822426567,0,2,39,2021124365,15,2021124365,55,5,1,417822426567,0,2,39,5939913988589,23,2021124365,63,6,1,417418201694,0,3,55,2425349238,47,2425349238,31,2425349238,83,4,1,1212674619,0,1,19,2325790208907] ++ ([87,5,1,808449746,0,2,83,2021124365,23,2743208410601,91,5,1,808449746,0,2,83,2990996881189,27,2743208410601,95,6,1,404224873,0,3,91,2425349238,87,2425349238,31,3160626612295,119,6,1,404224873,0,2,87,2425349238,55,2504509210164,127,7,1,0,0,3] ++ [119,2829574111,95,2829574111,63,2921927411858])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119,127],25,127,-6699245809397,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,419843550932,0,2930416134191,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] [⟨1,419439326059,0,2930011909318,[(0, 404224873)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩]) (HAppend.hAppend [⟨2,419439326059,0,2930011909318,[(0, 404224873)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨3,419035101186,0,2929203459572,[(2, 808449746),(1, 808449746)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,419035101186,0,2929203459572,[(1, 808449746)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,418630876313,0,2927990784953,[(5, 1212674619),(3, 1212674619)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,419035101186,0,2751292908061,[(1, 2989784206570)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,418630876313,0,2750080233442,[(9, 1212674619),(3, 2990188431443)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,418630876313,0,2927990784953,[(9, 1212674619),(5, 1212674619)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,418226651440,0,2926373885461,[(13, 1616899492),(11, 1616899492),(7, 1616899492)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,419035101186,0,2334278931240,[(2, 5938701313970)],[18,19,23,27,31,55,63,83,87,91,95,119,127]⟩] [⟨11,418630876313,0,2333066256621,[(18, 1212674619),(3, 5939105538843)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,418226651440,0,2509359908640,[(19, 1616899492),(7, 5939509763716)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,418226651440,0,2748463333950,[(19, 2990592656316),(11, 1616899492)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,417822426567,0,2924352761096,[(27, 2021124365),(23, 2021124365),(15, 2021124365)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,418226651440,0,2926373885461,[(7, 1616899492)],[39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,417822426567,0,2924352761096,[(39, 2021124365),(15, 2021124365)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,417822426567,0,2507338784275,[(39, 5939913988589),(23, 2021124365)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,417418201694,0,2921927411858,[(55, 2425349238),(47, 2425349238),(31, 2425349238)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) (HAppend.hAppend [⟨19,1212674619,0,7276047714,[(19, 2325790208907)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,808449746,0,5254923349,[(83, 2021124365),(23, 2743208410601)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,808449746,0,5254923349,[(83, 2990996881189),(27, 2743208410601)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,404224873,0,2829574111,[(91, 2425349238),(87, 2425349238),(31, 3160626612295)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨23,404224873,0,2829574111,[(87, 2425349238),(55, 2504509210164)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 2829574111),(95, 2829574111),(63, 2921927411858)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(24, 96, 85574355041481),(23, 18, 32386842382875),(22, 38, 55054511365062),(21, 9, 25709140715703),(20, 9, 16622037496959),(19, 3, 4700587838916),(18, 40, -118902551330992),(17, 9, -6797606148702),(16, 11, -61669103772026),(15, 3, -20085610682001),(14, 20, -50532855379784),(13, 6, -4423688230386),(12, 6, -4543864178658),(11, 3, -2276782787805),(10, 1, -760140270554),(9, 8, -41605725458040),(8, 2, -10404665163494),(7, 3, -11123534110005),(6, 1, -3709057377954),(5, 3, -20090461380477),(4, 1, -6698033134778),(3, 2, -13396066269556),(2, 1, -6698841584524),(1, 1, -6698841584524),(0, 1, -6699245809397)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,33,[]⟩]
def batchB002 : List Choice := [⟨5,54,[23,36,40,45,52]⟩,⟨7,16,[]⟩,⟨9,23,[20]⟩]
def batchB005 : List Choice := [⟨11,13,[10]⟩,⟨13,18,[13,14]⟩,⟨15,10,[7]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R02141

namespace NOTTKernel.R02141
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02141
