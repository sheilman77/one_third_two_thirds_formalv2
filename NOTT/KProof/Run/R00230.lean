import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223772709522348645840855,[],[[3288887144276902587782700000,7,4,5],[3981628499328099174909290000,7,5,6],[89497354876811377416789000,13,3,5,6],[327783808503700000,24,6,1214711769170000,8602688867880647],[12944200503181678091340000000,1,0],[12944200503181678091340000000,1,1],[12944200503181678091340000000,1,2],[12944200503181678091340000000,1,3],[12944200503181678091340000000,1,4],[12944200503181678091340000000,1,5],[12944200503181678091340000000,1,6]]⟩
def wire : List Int := (([7,0,-18565980302343,32,0,0,1,4167138077385,0,0,1,1,1,4156481886483,0,1,0,10656190902,2,1,1,4156481886483,0,1,0,10656190902,3,2,1,4145825695581,0,2,2,21312381804,1,21312381804,5,2,1,4145825695581,0,1,1,21312381804,7,3,1,4808129889569] ++ ([0,2,5,-1986912581964,3,-1986912581964,9,2,1,3409047167964,0,1,1,1494869437038,11,3,1,3398390977062,0,2,9,31968572706,3,2242304155557,13,3,1,3398390977062,0,2,9,31968572706,5,2242304155557,15,4,1,4060695171050,0,3,13,-2649216775952,11,-2649216775952,7,2989738874076,23,4] ++ [1,1416968011468,0,1,7,13564647512404,31,5,1,669533292949,0,2,23,3737173592595,15,16955809390505,39,4,1,4149252787522,0,1,7,2635508408188,47,5,1,3401818069003,0,2,39,3737173592595,15,3294385510235,55,5,1,758090909421,0,2,39,16955809390505,23,3294385510235,63,6,1,10656190902])) ++ (([0,3,55,4484608311114,47,20346971268606,31,3953262612282,64,1,1,4156481886483,0,1,0,10656190902,65,2,1,4145825695581,0,2,64,21312381804,1,21312381804,66,2,1,4145825695581,0,2,64,21312381804,2,21312381804,67,3,1,4135169504679,0,3,66,31968572706,65,31968572706,3,31968572706] ++ [69,3,1,4135169504679,0,2,65,31968572706,5,31968572706,71,4,1,4797473698667,0,3,69,-2649216775952,67,-2649216775952,7,42624763608,73,3,1,3398390977062,0,2,65,2242304155557,9,31968572706,75,4,1,3387734786160,0,3,73,42624763608,67,2989738874076,11,42624763608,77,4,1,3387734786160]) ++ ([0,3,73,42624763608,69,2989738874076,13,42624763608,79,5,1,4050038980148,0,4,77,-3311520969940,75,-3311520969940,71,3737173592595,15,53280954510,87,5,1,1406311820566,0,2,71,16955809390505,23,53280954510,95,6,1,658877102047,0,3,87,4484608311114,79,20346971268606,31,63937145412,103,5,1,4138596596620] ++ [0,2,71,3294385510235,39,53280954510,111,6,1,3391161878101,0,3,103,4484608311114,79,3953262612282,47,63937145412,119,6,1,747434718519,0,3,103,20346971268606,87,3953262612282,55,63937145412,127,7,1,0,0,4,119,5232043029633,111,23738133146707,95,4612139714329,63,74593336314])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,64,65,66,67,69,71,73,75,77,79,87,95,103,111,119,127],32,127,-18565980302343,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4167138077385,0,19374733044337,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,64,65,66,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,4156481886483,0,19364076853435,[(0, 10656190902)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,65,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] [⟨2,4156481886483,0,19364076853435,[(0, 10656190902)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4145825695581,0,19342764471631,[(2, 21312381804),(1, 21312381804)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4145825695581,0,19342764471631,[(1, 21312381804)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4808129889569,0,21329677053595,[(5, -1986912581964),(3, -1986912581964)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3409047167964,0,18366417135855,[(1, 1494869437038)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3398390977062,0,18334448563149,[(9, 31968572706),(3, 2242304155557)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3398390977062,0,18334448563149,[(9, 31968572706),(5, 2242304155557)],[13,15,31,47,63,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4060695171050,0,20983665339101,[(13, -2649216775952),(11, -2649216775952),(7, 2989738874076)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1416968011468,0,7765029541191,[(7, 13564647512404)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,669533292949,0,4027855948596,[(23, 3737173592595),(15, 16955809390505)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4149252787522,0,21515011037933,[(7, 2635508408188)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3401818069003,0,20421564604920,[(39, 3737173592595),(15, 3294385510235)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,758090909421,0,4559201647428,[(39, 16955809390505),(23, 3294385510235)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,10656190902,0,74593336314,[(55, 4484608311114),(47, 20346971268606),(31, 3953262612282)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4156481886483,0,23456621594506,[(0, 10656190902)],[64,65,66,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨17,4145825695581,0,23435309212702,[(64, 21312381804),(1, 21312381804)],[65,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] [⟨18,4145825695581,0,23435309212702,[(64, 21312381804),(2, 21312381804)],[66,67,71,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨19,4135169504679,0,23403340639996,[(66, 31968572706),(65, 31968572706),(3, 31968572706)],[67,71,75,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,4135169504679,0,23403340639996,[(65, 31968572706),(5, 31968572706)],[69,71,77,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,4797473698667,0,26052557415948,[(69, -2649216775952),(67, -2649216775952),(7, 42624763608)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3398390977062,0,21690214776603,[(65, 2242304155557),(9, 31968572706)],[73,75,77,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,3387734786160,0,21647590012995,[(73, 42624763608),(67, 2989738874076),(11, 42624763608)],[75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,3387734786160,0,21647590012995,[(73, 42624763608),(69, 2989738874076),(13, 42624763608)],[77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,4050038980148,0,24959110982935,[(77, -3311520969940),(75, -3311520969940),(71, 3737173592595),(15, 53280954510)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,1406311820566,0,9096748025443,[(71, 16955809390505),(23, 53280954510)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,658877102047,0,4612139714329,[(87, 4484608311114),(79, 20346971268606),(31, 63937145412)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,4138596596620,0,25579014298239,[(71, 3294385510235),(39, 53280954510)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,3391161878101,0,23738133146707,[(103, 4484608311114),(79, 3953262612282),(47, 63937145412)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,747434718519,0,5232043029633,[(103, 20346971268606),(87, 3953262612282),(55, 63937145412)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(119, 5232043029633),(111, 23738133146707),(95, 4612139714329),(63, 74593336314)],[127]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,64,65,66,67,69,71,73,75,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(31, 196, 1270536154681284),(30, 36, 16317108028440),(29, 66, -947342282355666),(28, 15, -265760016763815),(27, 66, 47209376127990),(26, 15, -69035512887927),(25, 40, -742823825380830),(24, 8, -129255883956159),(23, 12, -192041879615196),(22, 3, -49611901249857),(21, 12, -251796238039926),(20, 3, -55506129470793),(19, 6, -111012258941586),(18, 2, -37068023459274),(17, 2, -37068023459274),(16, 1, -18555324111441),(15, 28, 92791781568564),(14, 6, -13774493405610),(13, 11, -164861377968543),(12, 3, -53656247710239),(11, 11, -22782569613735),(10, 3, -20868830397591),(9, 8, -148771735117969),(8, 2, -33320193675777),(7, 3, -49611901249857),(6, 1, -17060454674403),(5, 3, -61562772934803),(4, 1, -18534011729637),(3, 2, -37068023459274),(2, 1, -18555324111441),(1, 1, -18555324111441),(0, 1, -18565980302343)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00230

namespace NOTTKernel.R00230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00230

namespace NOTTKernel.R00230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00230

namespace NOTTKernel.R00230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00230

namespace NOTTKernel.R00230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00230

namespace NOTTKernel.R00230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00230

namespace NOTTKernel.R00230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00230
