import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015919688928,[],[[270709061832100000,4,1,2],[35594683838900000,7,4,5],[1026350379468000000000,5,5,7],[8698630694900000,25,6,20000,159707],[126655900221150000000,25,7,20,173],[19899611160000000,1,0],[19899611160000000,1,1],[19899611160000000,1,2],[19899611160000000,1,3],[19899611160000000,1,4],[19899611160000000,1,5],[19899611160000000,1,6],[19899611160000000,1,7]]⟩
def wire : List Int := (([8,4,-21155367904226,22,0,0,0,2920086504260,0,0,1,1,1,3115172740158,0,1,0,-195086235898,2,1,1,13929727810,0,1,0,2906156776450,3,2,1,209015963708,0,2,2,-390172471796,1,5812313552900,5,2,1,7534253446634,0,1,1,-8838161412952,7,3,1,4628096670184] ++ [0,2,5,8718470329350,3,-13257242119428,9,2,1,3113182779042,0,1,1,3979922232,11,3,1,207026002592,0,2,9,8718470329350,3,5969883348,13,3,1,7532263485518,0,2,9,-13257242119428,5,5969883348,15,4,1,4626106709068,0,3,13,11624627105800,11,-17676322825904,7,7959844464,23,4]) ++ ([1,181932458363,0,1,7,17784656847284,31,5,1,179942497247,0,2,23,9949805580,15,22230821059105,37,3,1,9039031110472,0,1,5,-4514332991514,39,4,1,6132874334022,0,2,37,11624627105800,7,-6019110655352,45,4,1,9037041149356,0,2,37,7959844464,13,-6019110655352,47,5,1,6130884372906] ++ ([0,3,45,14530783882250,39,9949805580,15,-7523888319190,55,5,1,1686710122201,0,2,39,22230821059105,23,-7523888319190,63,6,1,1684720161085,0,3,55,11939766696,47,26676985270926,31,-9028665983028,95,6,1,3979922233,0,1,31,1055775450084,127,7,1,1508757586071,0,2,95,-10533443646866,63,1231738025098] ++ [191,7,1,175962575014,0,1,63,10561303102497,255,8,1,0,0,2,191,1407700600112,127,12070060688568])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191,255],22,255,-21155367904226,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2920086504260,0,9645741329876,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191,255]⟩] [⟨1,3115172740158,0,12942070578122,[(0, -195086235898)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,13929727810,0,6739584553426,[(0, 2906156776450)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,209015963708,0,7129757025222,[(2, -390172471796),(1, 5812313552900)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7534253446634,0,29105469474000,[(1, -8838161412952)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4628096670184,0,20386999144650,[(5, 8718470329350),(3, -13257242119428)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3113182779042,0,15865361054337,[(1, 3979922232)],[9,11,13,15,31,45,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,207026002592,0,7146890724987,[(9, 8718470329350),(3, 5969883348)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7532263485518,0,36447840656691,[(9, -13257242119428),(5, 5969883348)],[13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4626106709068,0,24823213550891,[(13, 11624627105800),(11, -17676322825904),(7, 7959844464)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,181932458363,0,2602342297366,[(7, 17784656847284)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,179942497247,0,2592392491786,[(23, 9949805580),(15, 22230821059105)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,9039031110472,0,45836391634210,[(5, -4514332991514)],[37,39,45,47,55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,6132874334022,0,34211764528410,[(37, 11624627105800),(7, -6019110655352)],[39,47,55,63,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,9037041149356,0,53176772855785,[(37, 7959844464),(13, -6019110655352)],[45,47,63,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,6130884372906,0,38645988973535,[(45, 14530783882250),(39, 9949805580),(15, -7523888319190)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1686710122201,0,11980943469305,[(39, 22230821059105),(23, -7523888319190)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1684720161085,0,11969003702609,[(55, 11939766696),(47, 26676985270926),(31, -9028665983028)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,3979922233,0,1536617041702,[(31, 1055775450084)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1508757586071,0,12070060688568,[(95, -10533443646866),(63, 1231738025098)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,175962575014,0,1407700600112,[(63, 10561303102497)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 1407700600112),(127, 12070060688568)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(21, 77, 119752459959947),(20, 33, 14387685746881),(19, 44, -472172015887622),(18, 11, -62816173964810),(17, 33, -334135316635520),(16, 7, -85754370882900),(15, 15, -474874273454340),(14, 3, -111519572017878),(13, 4, -123297807054224),(12, 1, -34702948544590),(11, 11, -74429703915734),(10, 3, -28808183107526),(9, 8, -223497938697788),(8, 2, -64786362007048),(7, 3, -46793588308642),(6, 1, -21346474217892),(5, 3, -82162153649378),(4, 1, -30188615553076),(3, 2, -34177524186796),(2, 1, -18249211127776),(1, 1, -21350454140124),(0, 1, -21155367904226)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,29,[]⟩]
def batchB001 : List Choice := [⟨2,116,[]⟩]
def batchB002 : List Choice := [⟨3,46,[]⟩,⟨5,15,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩]
def batchB006 : List Choice := [⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 15, 8222333451346467823189046708148009251602792206380196854335230515375662253913575866119465059083350621228599283298263527760198591521017792910214157963357209087794251628794860711579863100424419452884675551294575527630380617805637210097489234846513703095990276879769864851127706443958145083389766502557690609690727421830382379393122520476233945386694559081322331186478534332676840995993050300625484918294529587276558464139462782088237061668053768519168272993621097293242700236574912862635756673896870455223967649849465897247232021)] 8 14358282333115170179520514)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 6, 44764550220067695835432511504603657703273985334255632256275616465166125444679036029468801000917698334157007904790988476564045191857368945028942486512301553415627340036422525317750637849206630164620287580804780053)] 2 194591),(Sparse.frame 126 [(9007199254740992, 9, 26619617242643338585616824812605719796537368198405149379411443875680474166392204418588479617274475695725504879891965385533401907626537088512258379628931399377343344427994795804137121795066308249655231972654343496193056486334960719702997651538041646876320312949216322969722943435063765205420917645867333029984497685)] 1 95),(Sparse.frame 127 [(9007199254740992, 15, 8222333451346467823189046708148009251602792206380196854335230515375662253913575866119465059083350621228599283298263527760198591521017792910214157963357209087794251628794860711579863100424419452884675551294575527630380617805637210097489234846513703095990276879769864851127706443958145083389766502557690609690727421830382379393122520476233945386694559081322331186478534332676840995993050300625484918294529587276558464139462782088237061668053768519168272993621097293242700236574912862635756673896870455223967649849465897247232021)] 4 816173856783)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R01003

namespace NOTTKernel.R01003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01003
