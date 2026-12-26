import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,37],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058943395652,[],[[169741429910900000,4,1,2],[32349203198930000,7,4,5],[24974473637700000000,1,6],[1662265971769000000000,5,5,6],[916372530553000,12,3,5],[84204850930000000,1,0],[84204850930000000,1,1],[84204850930000000,1,2],[84204850930000000,1,3],[84204850930000000,1,4],[84204850930000000,1,5]]⟩
def wire : List Int := (([7,6,-18135881235800,30,0,0,0,2671542035301,0,0,1,1,0,2786693311184,0,1,0,-115151275883,2,1,1,842135490124,0,1,0,1829406545177,3,2,1,957286766007,0,2,2,-230302551766,1,3658813090354,5,2,1,6818420781504,0,1,1,-8063454940640,7,3,1,4989014236327] ++ ([0,2,5,5488219635531,3,-12095182410960,9,2,1,1861900295538,0,1,1,1849586031292,11,3,1,32493750361,0,2,9,5488219635531,3,2774379046938,13,3,1,5893627765858,0,2,9,-12095182410960,5,2774379046938,15,4,1,4064221220681,0,3,13,7317626180708,11,-16126909881280,7,3699172062584,21,3] ++ [1,2771040531009,0,1,5,12142140751485,23,4,1,941633985832,0,2,21,7317626180708,7,16189521001980,29,4,1,1846247515363,0,2,21,3699172062584,13,16189521001980,31,5,1,16840970186,0,3,29,9147032725885,23,4623965078230,15,20236901252475,37,3,1,7636761203319,0,1,5,-2455021265445,39,4])) ++ (([1,5807354658142,0,2,37,7317626180708,7,-3273361687260,45,4,1,6711968187673,0,2,37,3699172062584,13,-3273361687260,47,5,1,4882561642496,0,3,45,9147032725885,39,4623965078230,15,-4091702109075,53,4,1,3589380952824,0,2,37,16189521001980,21,-3273361687260,55,5,1,1759974407647,0,3,53,9147032725885] ++ [39,20236901252475,23,-4091702109075,61,5,1,2664587937178,0,3,53,4623965078230,45,20236901252475,29,-4091702109075,63,6,1,835181392001,0,4,61,10976439271062,55,5548758093876,47,24284281502970,31,-4910042530890,101,4,1,6801579811318,0,1,37,3340725568004,103,5,1,4972173266141,0,2,101,9147032725885,39,4175906960005]) ++ ([109,5,1,5876786795672,0,2,101,4623965078230,45,4175906960005,111,6,1,4047380250495,0,3,109,10976439271062,103,5548758093876,47,5011088352006,117,5,1,2754199560823,0,2,101,20236901252475,53,4175906960005,119,6,1,924793015646,0,3,117,10976439271062,103,24284281502970,55,5011088352006,125,6,1,1829406545177] ++ [0,3,117,5548758093876,109,24284281502970,61,5011088352006,127,7,1,0,0,4,125,12805845816239,119,6473551109522,111,28331661753465,63,5846269744007])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127],30,127,-18135881235800,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2671542035301,0,9419701624661,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩] (HAppend.hAppend [⟨1,2786693311184,0,11479410721604,[(0, -115151275883)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩] [⟨2,842135490124,0,7590295079484,[(0, 1829406545177)],[2,3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,957286766007,0,7820597631250,[(2, -230302551766),(1, 3658813090354)],[3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6818420781504,0,25019959223540,[(1, -8063454940640)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4989014236327,0,21749713293327,[(5, 5488219635531),(3, -12095182410960)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1861900295538,0,10534438219843,[(1, 1849586031292)],[9,11,13,15,29,31,45,47,61,63,109,111,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,32493750361,0,5046218584312,[(9, 5488219635531),(3, 2774379046938)],[11,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5893627765858,0,26272780940982,[(9, -12095182410960),(5, 2774379046938)],[13,15,29,31,45,47,61,63,109,111,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4064221220681,0,21173128465592,[(13, 7317626180708),(11, -16126909881280),(7, 3699172062584)],[15,31,47,63,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2771040531009,0,12877818472055,[(5, 12142140751485)],[21,23,29,31,53,55,61,63,117,119,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,941633985832,0,5560192291347,[(21, 7317626180708),(7, 16189521001980)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1846247515363,0,10083259939002,[(21, 3699172062584),(13, 16189521001980)],[29,31,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,16840970186,0,936227213117,[(29, 9147032725885),(23, 4623965078230),(15, 20236901252475)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,7636761203319,0,36731581565748,[(5, -2455021265445)],[37,39,45,47,53,55,61,63,101,103,109,111,117,119,125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5807354658142,0,31631929090358,[(37, 7317626180708),(7, -3273361687260)],[39,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6711968187673,0,37059610267544,[(37, 3699172062584),(13, -3273361687260)],[45,47,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4882561642496,0,30130551246977,[(45, 9147032725885),(39, 4623965078230),(15, -4091702109075)],[47,63,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3589380952824,0,20542060563768,[(37, 16189521001980),(21, -3273361687260)],[53,55,61,63,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1759974407647,0,11395027837883,[(53, 9147032725885),(39, 20236901252475),(23, -4091702109075)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,2664587937178,0,16822709015069,[(53, 4623965078230),(45, 20236901252475),(29, -4091702109075)],[61,63,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,835181392001,0,5846269744007,[(61, 10976439271062),(55, 5548758093876),(47, 24284281502970),(31, -4910042530890)],[63,127]⟩]) (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨22,6801579811318,0,37686891633059,[(37, 3340725568004)],[101,103,109,111,117,119,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,4972173266141,0,30757832612492,[(101, 9147032725885),(39, 4175906960005)],[103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5876786795672,0,37090127319209,[(101, 4623965078230),(45, 4175906960005)],[109,111,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,4047380250495,0,28331661753465,[(109, 10976439271062),(103, 5548758093876),(47, 5011088352006)],[111,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2754199560823,0,17449990380584,[(101, 20236901252475),(53, 4175906960005)],[117,119,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,924793015646,0,6473551109522,[(117, 10976439271062),(103, 24284281502970),(55, 5011088352006)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,1829406545177,0,12805845816239,[(117, 5548758093876),(109, 24284281502970),(61, 5011088352006)],[125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,0,0,0,[(125, 12805845816239),(119, 6473551109522),(111, 28331661753465),(63, 5846269744007)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,101,103,109,111,117,119,125]⟩
def initial : Sparse.Cells := [(29, 105, 631977869397228),(28, 15, -51051387264264),(27, 18, -18400092514604),(26, 3, -26865764081165),(25, 24, -417302586887645),(24, 4, -91930894517959),(23, 5, -106995719485129),(22, 1, -25428783149764),(21, 48, -150460500946736),(20, 8, -86126835774696),(19, 10, -89000217796406),(18, 2, -30025696103886),(17, 15, -365191845718275),(16, 3, -83653797326440),(15, 4, -107417596901270),(14, 1, -28769508717768),(13, 15, -44054281345815),(12, 3, -30130869931030),(11, 4, -34431786816620),(10, 1, -14172346700838),(9, 8, -187323793108540),(8, 2, -52036737296736),(7, 3, -36493465414702),(6, 1, -16401446480391),(5, 3, -76145629302430),(4, 1, -26314487452323),(3, 2, -31128996663718),(2, 1, -16306474690623),(1, 1, -18251032511683),(0, 1, -18135881235800)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,8,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03368

namespace NOTTKernel.R03368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03368

namespace NOTTKernel.R03368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03368

namespace NOTTKernel.R03368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03368

namespace NOTTKernel.R03368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03368

namespace NOTTKernel.R03368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03368

namespace NOTTKernel.R03368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,37],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03368
