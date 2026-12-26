import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044140705280,[],[[4207568672142000,12,2,5],[792431327858000,12,3,5],[250000000000000000000,25,6,20,157],[63058150400000000,1,0],[63058150400000000,1,1],[63058150400000000,1,2],[63058150400000000,1,3],[63058150400000000,1,4],[63058150400000000,1,5],[63058150400000000,1,6]]⟩
def wire : List Int := (([7,4,-28915912774069,25,0,0,0,5044140705280,0,0,1,1,1,5037834890240,0,1,0,6305815040,2,1,1,5037834890240,0,1,0,6305815040,3,2,1,5031529075200,0,2,2,12611630080,1,12611630080,5,2,1,823960403058,0,1,1,8427748974364,7,3,1,817654588018] ++ ([0,2,5,18917445120,3,12641623461546,9,2,1,4239097747342,0,1,1,1597474285796,11,3,1,4232791932302,0,2,9,18917445120,3,2396211428694,13,3,1,25223260160,0,2,9,12641623461546,5,2396211428694,15,4,1,18917445120,0,3,13,25223260160,11,16855497948728,7,3194948571592,18,2] ++ [1,5031529075200,0,1,2,12611630080,19,3,1,5025223260160,0,2,18,18917445120,3,18917445120,23,4,1,811348772978,0,2,19,16855497948728,7,25223260160,27,4,1,4226486117262,0,2,19,3194948571592,11,25223260160,31,5,1,12611630080,0,3,27,21069372435910,23,3993685714490,15,31529075200])) ++ ([35,3,1,10025223260160,0,1,3,-14981082554880,39,4,1,5811348772978,0,2,35,16855497948728,7,-19974776739840,43,4,1,9226486117262,0,2,35,3194948571592,11,-19974776739840,47,5,1,5012611630080,0,3,43,21069372435910,39,3993685714490,15,-24968470924800,51,4,1,10018917445120,0,2,35,25223260160] ++ ([19,-19974776739840,55,5,1,5805042957938,0,3,51,21069372435910,39,31529075200,23,-24968470924800,59,5,1,9220180302222,0,3,51,3993685714490,43,31529075200,27,-24968470924800,63,6,1,5006305815040,0,4,59,25283246923092,55,4792422857388,47,37834890240,31,-29962165109760,119,6,1,798737142898,0,1,55,30037834890240] ++ [127,7,1,0,0,2,119,5591160000286,63,35044140705280])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,119,127],25,127,-28915912774069,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5044140705280,0,15968994148978,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩] [⟨1,5037834890240,0,15962688333938,[(0, 6305815040)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩]) (HAppend.hAppend [⟨2,5037834890240,0,20962688333938,[(0, 6305815040)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨3,5031529075200,0,20950076703858,[(2, 12611630080),(1, 12611630080)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,823960403058,0,7534939359574,[(1, 8427748974364)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,817654588018,0,8308453242312,[(5, 18917445120),(3, 12641623461546)],[7,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4239097747342,0,17780351392426,[(1, 1597474285796)],[9,11,13,15,27,31,43,47,59,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4232791932302,0,21969002619448,[(9, 18917445120),(3, 2396211428694)],[11,15,27,31,43,47,59,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,25223260160,0,5138727930880,[(9, 12641623461546),(5, 2396211428694)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,18917445120,0,5113504670720,[(13, 25223260160),(11, 16855497948728),(7, 3194948571592)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,5031529075200,0,25950076703858,[(2, 12611630080)],[18,19,23,27,31,51,55,59,63,119,127]⟩] [⟨11,5025223260160,0,25931159258738,[(18, 18917445120),(3, 18917445120)],[19,23,27,31,51,55,59,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,811348772978,0,9075661310010,[(19, 16855497948728),(7, 25223260160)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4226486117262,0,26151348031430,[(19, 3194948571592),(11, 25223260160)],[27,31,59,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,12611630080,0,5081975595520,[(27, 21069372435910),(23, 3993685714490),(15, 31529075200)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,10025223260160,0,52516021914454,[(3, -14981082554880)],[35,39,43,47,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5811348772978,0,35660523965726,[(35, 16855497948728),(7, -19974776739840)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,9226486117262,0,56151348031430,[(35, 3194948571592),(11, -19974776739840)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5012611630080,0,35081975595520,[(43, 21069372435910),(39, 3993685714490),(15, -24968470924800)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,10018917445120,0,56698367326436,[(35, 25223260160),(19, -19974776739840)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,5805042957938,0,35628994890526,[(51, 21069372435910),(39, 31529075200),(23, -24968470924800)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,9220180302222,0,60327387628372,[(51, 3993685714490),(43, 31529075200),(27, -24968470924800)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,5006305815040,0,35044140705280,[(59, 25283246923092),(55, 4792422857388),(47, 37834890240),(31, -29962165109760)],[63,127]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨23,798737142898,0,5591160000286,[(55, 30037834890240)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 5591160000286),(63, 35044140705280)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,119]⟩
def initial : Sparse.Cells := [(24, 86, 323829901767144),(23, 16, -53874161531002),(22, 70, -2164844346076030),(21, 16, -742802897776166),(20, 16, -534479519774842),(19, 5, -234264273118345),(18, 18, -568783859872442),(17, 5, -221585371872617),(16, 5, -166943174364073),(15, 2, -87756155767658),(14, 20, -201426510969380),(13, 6, -157268501184854),(12, 6, -88965754299174),(11, 3, -86634233651487),(10, 1, -28896995328949),(9, 8, -105822836989352),(8, 2, -32756155767658),(7, 3, -80294783028623),(6, 1, -27312132673233),(5, 3, -52973684274351),(4, 1, -20481857984665),(3, 2, -57793990657898),(2, 1, -28909606959029),(1, 1, -28909606959029),(0, 1, -28915912774069)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,128,[]⟩]
def batchB001 : List Choice := [⟨2,26,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,81,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,30,[]⟩,⟨11,6,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩]
def batchB011 : List Choice := [⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 22, 2911476913763986395586115663286933847487408475441532859497640526459001816412949224700893608533431534230093174456989872779966259300341788593424806580143545471066538757604809276825235216940779951054849287240875280363633102509640634768900490207725561196617349624720618439557243104143945113955046717368898965025701618954414147023436856177164017668711602255005440614718881449581892882700980711809987120730480299569772628839293075381506549865627909889859730143801428751623631328904078332861688317278815339529651568116928775699495191712493669408233860057867301856049936757646639790215969932187762207241946421107946759010127816782318577704284052988040235044685898599993787288749489740851626966285777602632510319190300140414422597543102553429832404476812578852093635428958329743291195152261227331188974338072)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 11, 22060120960445066189936689590090640616952556321887248014697206114146350799799180802809371462989457147887780698888657058954548252191548460422587543234125823366200125810453064887985064180935047638699251644336104674169947926773275636121275623575248921383568283964944306608149149803002381029184946506752143080127756299502966995758532841547467711113006378598912444811563127558094638816458136065731231768)] 3 62941195),(Sparse.frame 127 [(36028797018963968, 22, 2911476913763986395586115663286933847487408475441532859497640526459001816412949224700893608533431534230093174456989872779966259300341788593424806580143545471066538757604809276825235216940779951054849287240875280363633102509640634768900490207725561196617349624720618439557243104143945113955046717368898965025701618954414147023436856177164017668711602255005440614718881449581892882700980711809987120730480299569772628839293075381506549865627909889859730143801428751623631328904078332861688317278815339529651568116928775699495191712493669408233860057867301856049936757646639790215969932187762207241946421107946759010127816782318577704284052988040235044685898599993787288749489740851626966285777602632510319190300140414422597543102553429832404476812578852093635428958329743291195152261227331188974338072)] 7 2288369447443047147531)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 128 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB011)))
end NOTTKernel.R00469

namespace NOTTKernel.R00469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00469
