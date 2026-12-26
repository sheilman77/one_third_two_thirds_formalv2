import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039956007366,[],[[282690349225800000,4,6,7],[35865482538710000,7,7,8],[179327412693550000000,26,8,20,177],[44395563740000000,1,0],[44395563740000000,1,1],[44395563740000000,1,2],[44395563740000000,1,3],[44395563740000000,1,4],[44395563740000000,1,5],[44395563740000000,1,6],[44395563740000000,1,7],[44395563740000000,1,8]]⟩
def wire : List Int := (([9,1,-28953752943449,28,0,0,0,3626504261235,0,0,1,1,1,3622064704861,0,1,0,4439556374,2,1,1,3622064704861,0,1,0,4439556374,3,2,1,3617625148487,0,2,2,8879112748,1,8879112748,5,2,1,3617625148487,0,1,1,8879112748,7,3,1,3613185592113] ++ ([0,2,5,13318669122,3,13318669122,11,3,1,4504622160613,0,1,3,-2660991036378,15,4,1,4500182604239,0,2,11,17758225496,7,-3547988048504,21,3,1,3613185592113,0,1,5,13318669122,23,4,1,3608746035739,0,2,21,17758225496,7,17758225496,31,5,1,4701541622102,0,2] ++ [23,-5463977931815,15,-1006795089315,47,5,1,4701541622102,0,1,15,-1006795089315,63,6,1,4902900639965,0,2,47,-1208154107178,31,-1208154107178,95,6,1,1664399999234,0,1,31,18222849737208,127,7,1,1865759017097,0,2,95,-1409513125041,63,21259991360076,175,6,1,2840222161379,0,1,47,11167916764338])) ++ ([191,7,1,3041581179242,0,2,175,-1409513125041,63,13029236225061,255,8,1,4439556374,0,2,191,24297132982944,127,14890555685784,267,4,1,4500182604239,0,1,11,17758225496,271,5,1,4495743047865,0,2,267,22197781870,15,22197781870,287,6,1,4697102065728,0,2,271,-1208154107178,31,26637338244] ++ ([303,6,1,4697102065728,0,2,271,-1208154107178,47,26637338244,319,7,1,4898461083591,0,3,303,-1409513125041,287,-1409513125041,63,31076894618,351,7,1,1659960442860,0,2,287,21259991360076,95,31076894618,383,8,1,1861319460723,0,3,351,-1610872142904,319,24297132982944,127,35516450992,431,7,1,2835782605005] ++ [0,2,303,13029236225061,175,31076894618,447,8,1,3037141622868,0,3,431,-1610872142904,319,14890555685784,191,35516450992,511,9,1,0,0,3,447,27334274605812,383,16751875146507,255,39956007366])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511],28,511,-28953752943449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3626504261235,0,26324265937242,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3622064704861,0,26319826380868,[(0, 4439556374)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] [⟨2,3622064704861,0,26319826380868,[(0, 4439556374)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,3617625148487,0,26310947268120,[(2, 8879112748),(1, 8879112748)],[3,7,11,15,23,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3617625148487,0,26310947268120,[(1, 8879112748)],[5,7,15,21,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3613185592113,0,26297628598998,[(5, 13318669122),(3, 13318669122)],[7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4504622160613,0,30754811441498,[(3, -2660991036378)],[11,15,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4500182604239,0,30737053216002,[(11, 17758225496),(7, -3547988048504)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3613185592113,0,26297628598998,[(5, 13318669122)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3608746035739,0,26279870373502,[(21, 17758225496),(7, 17758225496)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4701541622102,0,31743848305317,[(23, -5463977931815),(15, -1006795089315)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4701541622102,0,34095492629607,[(15, -1006795089315)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4902900639965,0,36190503053226,[(47, -1208154107178),(31, -1208154107178)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1664399999234,0,13520998568109,[(31, 18222849737208)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1865759017097,0,14930511693150,[(95, -1409513125041),(63, 21259991360076)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨15,2840222161379,0,22927575865269,[(47, 11167916764338)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,3041581179242,0,24337088990310,[(175, -1409513125041),(63, 13029236225061)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,4439556374,0,39956007366,[(191, 24297132982944),(127, 14890555685784)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,4500182604239,0,35215038038371,[(11, 17758225496)],[267,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4495743047865,0,35192840256501,[(267, 22197781870),(15, 22197781870)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4697102065728,0,36400994363679,[(271, -1208154107178),(31, 26637338244)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4697102065728,0,38752638687969,[(271, -1208154107178),(47, 26637338244)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4898461083591,0,41049008129451,[(303, -1409513125041),(287, -1409513125041),(63, 31076894618)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1659960442860,0,15141003003603,[(287, 21259991360076),(95, 31076894618)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1861319460723,0,16751875146507,[(351, -1610872142904),(319, 24297132982944),(127, 35516450992)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,2835782605005,0,25723402462908,[(303, 13029236225061),(175, 31076894618)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3037141622868,0,27334274605812,[(431, -1610872142904),(319, 14890555685784),(191, 35516450992)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 27334274605812),(383, 16751875146507),(255, 39956007366)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(27, 210, 906622310410110),(26, 78, -1629417672944310),(25, 17, -350835925048627),(24, 90, -1149601830532800),(23, 25, -333616659735705),(22, 42, -1457189037704482),(21, 12, -397555107466019),(20, 16, -534941899359139),(19, 7, -223604594828873),(18, 2, -63167334170418),(17, 42, 44221479138882),(16, 19, -420086035133609),(15, 5, -109787036756430),(14, 23, -339820793176477),(13, 9, -139114314189344),(12, 14, -485660739902828),(11, 5, -165626620578120),(10, 9, -303119961824216),(9, 4, -115637429518836),(8, 1, -28927115605205),(7, 5, -160592645131545),(6, 2, -63202850621410),(5, 3, -86781346815615),(4, 1, -28940434274327),(3, 2, -57880868548654),(2, 1, -28949313387075),(1, 1, -28949313387075),(0, 1, -28953752943449)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07252

namespace NOTTKernel.R07252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07252

namespace NOTTKernel.R07252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07252

namespace NOTTKernel.R07252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07252

namespace NOTTKernel.R07252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07252

namespace NOTTKernel.R07252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07252

namespace NOTTKernel.R07252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07252
