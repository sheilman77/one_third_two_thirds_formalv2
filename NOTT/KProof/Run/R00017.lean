import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003572245283,[],[[207886551628100000,0,0,1],[384371822490900000,0,1,2],[379136446429000000,0,2,3],[3580414780800000,4,2,3],[77210000850000000,1,4],[2437173950540000000,1,5],[5953742140000000,1,0],[5953742140000000,1,1],[5953742140000000,1,2],[5953742140000000,1,3]]⟩
def wire : List Int := (([6,3,-5079678459092,28,0,0,0,256426433954,0,0,1,1,1,258437601701,0,1,0,-2011167747,2,1,1,255831059740,0,1,0,2079460890495,3,2,1,257842227487,0,2,2,-4022335494,1,1190748428,4,1,1,217420369972,0,1,0,3882724288891,5,2,1,219431537719] ++ ([0,2,4,-4022335494,1,3921730352873,6,2,1,216824995758,0,2,4,2080056264709,2,78012127964,7,3,1,218836163505,0,3,6,-6033503241,5,1786122642,3,117018191946,9,2,1,291039833335,0,1,1,3726160001022,11,3,1,290444459121,0,2,9,1786122642,3,3693557769388,13,3] ++ [1,252033769353,0,2,9,3960736416855,5,-97806694902,15,4,1,251438395139,0,3,13,2381496856,11,156024255928,7,-130408926536,17,2,1,250716601616,0,1,1,15442000170,19,3,1,250121227402,0,2,17,1786122642,3,23163000255,21,3,1,211710537634,0,2,17,3960736416855,5,23163000255])) ++ (([23,4,1,211115163420,0,3,21,2381496856,19,156024255928,7,30884000340,25,3,1,283318833250,0,2,17,3693557769388,9,23163000255,27,4,1,282723459036,0,3,25,2381496856,19,3660955537754,11,30884000340,29,4,1,244312769268,0,3,25,3999742480837,21,-130408926536,13,30884000340,31,5] ++ [1,243717395054,0,4,29,2976871070,27,195030319910,23,-163011158170,15,38605000425,41,3,1,47322438281,0,1,9,731152185162,43,4,1,46727064067,0,2,41,2381496856,11,974869580216,45,4,1,8316374299,0,2,41,3999742480837,13,974869580216,47,5,1,7721000085,0,3,45,2976871070]) ++ ([43,195030319910,15,1218586975270,57,4,1,39601438196,0,2,41,30884000340,25,974869580216,59,5,1,39006063982,0,3,57,2976871070,43,38605000425,27,1218586975270,61,5,1,595374214,0,3,57,4038748544819,45,38605000425,29,1218586975270,63,6,1,0,0,4,61,3572245284,59,234036383892] ++ [47,46326000510,31,1462304370324])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63],28,63,-5079678459092,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,256426433954,0,1250701821871,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend [⟨1,258437601701,0,1252712989618,[(0, -2011167747)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63]⟩] [⟨2,255831059740,0,1206482673967,[(0, 2079460890495)],[2,3,6,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend [⟨3,257842227487,0,1251522241190,[(2, -4022335494),(1, 1190748428)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩] (HAppend.hAppend [⟨4,217420369972,0,915217795529,[(0, 3882724288891)],[4,5,6,7,13,15,21,23,29,31,45,47,61,63]⟩] [⟨5,219431537719,0,919240131023,[(4, -4022335494),(1, 3921730352873)],[5,7,13,15,21,23,29,31,45,47,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨6,216824995758,0,1128470546003,[(4, 2080056264709),(2, 78012127964)],[6,7,15,23,31,47,63]⟩] (HAppend.hAppend [⟨7,218836163505,0,1134504049244,[(6, -6033503241),(5, 1786122642),(3, 117018191946)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨8,291039833335,0,974890002438,[(1, 3726160001022)],[9,11,13,15,25,27,29,31,41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,290444459121,0,1216225900636,[(9, 1786122642),(3, 3693557769388)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,252033769353,0,1017046825925,[(9, 3960736416855),(5, -97806694902)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,251438395139,0,1264912975780,[(13, 2381496856),(11, 156024255928),(7, -130408926536)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,250716601616,0,1457103590724,[(1, 15442000170)],[17,19,21,23,25,27,29,31,57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,250121227402,0,1455317468082,[(17, 1786122642),(3, 23163000255)],[19,23,27,31,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,211710537634,0,1091750294018,[(17, 3960736416855),(5, 23163000255)],[21,23,29,31,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,211115163420,0,1299293212154,[(21, 2381496856),(19, 156024255928),(7, 30884000340)],[23,31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,283318833250,0,1211882835178,[(17, 3693557769388),(9, 23163000255)],[25,27,29,31,57,59,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,282723459036,0,1452623359162,[(25, 2381496856),(19, 3660955537754),(11, 30884000340)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,244312769268,0,1222159220554,[(25, 3999742480837),(21, -130408926536),(13, 30884000340)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,243717395054,0,1462304370324,[(29, 2976871070),(27, 195030319910),(23, -163011158170),(15, 38605000425)],[31,63]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend [⟨20,47322438281,0,243737817276,[(9, 731152185162)],[41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,46727064067,0,241356320420,[(41, 2381496856),(11, 974869580216)],[43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,8316374299,0,42177245709,[(41, 3999742480837),(13, 974869580216)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,7721000085,0,46326000510,[(45, 2976871070),(43, 195030319910),(15, 1218586975270)],[47,63]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨24,39601438196,0,237013254962,[(41, 30884000340),(25, 974869580216)],[57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,39006063982,0,234036383892,[(57, 2976871070),(43, 38605000425),(27, 1218586975270)],[59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨26,595374214,0,3572245284,[(57, 4038748544819),(45, 38605000425),(29, 1218586975270)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 3572245284),(59, 234036383892),(47, 46326000510),(31, 1462304370324)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61]⟩
def initial : Sparse.Cells := [(27, 90, 53353296723903),(26, 15, 28643572410845),(25, 15, 2035465796523),(24, 3, -1348810762726),(23, 20, 7445768207725),(22, 4, 6348631402403),(21, 4, 251246049948),(20, 1, -624377440655),(19, 40, -47754333951990),(18, 8, 1624390332851),(17, 8, -6779015907769),(16, 2, -2705056482843),(15, 12, -28121710300186),(14, 3, -3420120988965),(13, 3, -13102874286019),(12, 1, -5066247626669),(11, 12, -14569181711786),(10, 3, 48657621573),(9, 3, -2051366746901),(8, 1, -1355529625817),(7, 6, -12259236285594),(6, 2, -2039103346125),(5, 2, -2360935779661),(4, 1, -1196954170201),(3, 2, -8084738782502),(2, 1, -3000217568597),(1, 1, -5081689626839),(0, 1, -5079678459092)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,50,[]⟩,⟨2,25,[13,18]⟩,⟨3,13,[6]⟩]
def batchB003 : List Choice := [⟨4,6,[]⟩,⟨5,4,[]⟩,⟨6,3,[]⟩,⟨7,3,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,12,[]⟩,⟨19,4,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,2,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨41,5,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨57,1,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00017

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00017

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00017

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00017

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00017

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00017

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00017

namespace NOTTKernel.R00017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00017
