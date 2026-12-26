import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,7,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011508852565,[],[[272825159929900000,0,4,5],[15631191248800000,7,0,1],[65768267568100000,4,4,5],[609342999018000000000,5,5,6],[2220801800561000,12,3,5],[111040090028050000000,25,6,20,157],[16441217950000000,1,0],[16441217950000000,1,1],[16441217950000000,1,2],[16441217950000000,1,3],[16441217950000000,1,4],[16441217950000000,1,5],[16441217950000000,1,6]]⟩
def wire : List Int := (([7,1,-14598367086779,18,0,0,0,2620823911612,0,0,1,1,1,667547406449,0,1,0,1953276505163,2,1,1,4182298914697,0,1,0,-1561475003085,3,2,1,2229022409534,0,2,2,3906553010326,1,-3122950006170,5,2,1,713782583444,0,1,1,-92470353990,7,3,1,2932479884337] ++ [0,2,5,-6656091902679,3,-2110372424409,10,2,1,1959852992341,0,1,2,4444891844712,11,3,1,6576487178,0,2,10,5859829515489,3,6667337767068,15,4,1,710033961981,0,2,11,-2813829899212,7,8889783689424,21,3,1,6576487179,0,1,5,2121618288795,23,4,1,2225273788072,0,2]) ++ ([21,-8874789203572,7,2828824385060,31,5,1,2827865716,0,2,23,11112229611780,15,3536030481325,39,4,1,4542754941959,0,1,7,-3712848631189,47,5,1,2320309019603,0,2,39,11112229611780,15,-5323123688811,55,5,1,3835548845694,0,2,39,3536030481325,23,-8051375288110,63,6,1,1613102923338,0,3] ++ [55,13334675534136,47,4243236577590,31,-9661650345732,119,6,1,2222445922356,0,1,55,9678617540028,127,7,1,0,0,2,119,15557121456492,63,11291720463366]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,119,127],18,127,-14598367086779,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2620823911612,0,7849934965808,[],[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨1,667547406449,0,5896658460645,[(0, 1953276505163)],[1,3,5,7,11,15,21,23,31,39,47,55,63,119,127]⟩] [⟨2,4182298914697,0,12656992059948,[(0, -1561475003085)],[2,3,7,10,11,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2229022409534,0,9019608466815,[(2, 3906553010326),(1, -3122950006170)],[3,7,11,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,713782583444,0,5989128814637,[(1, -92470353990)],[5,7,15,21,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2932479884337,0,14055884288383,[(5, -6656091902679),(3, -2110372424409)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨6,1959852992341,0,8212100215236,[(2, 4444891844712)],[10,11,15,31,47,63,127]⟩] [⟨7,6576487178,0,2352270699747,[(10, 5859829515489),(3, 6667337767068)],[11,15,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,710033961981,0,5166100598959,[(11, -2813829899212),(7, 8889783689424)],[15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,6576487179,0,3867510525842,[(5, 2121618288795)],[21,23,31,55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,2225273788072,0,12742299729414,[(21, -8874789203572),(7, 2828824385060)],[23,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2827865716,0,1630070117634,[(23, 11112229611780),(15, 3536030481325)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4542754941959,0,26647186652736,[(7, -3712848631189)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2320309019603,0,15534957040956,[(39, 11112229611780),(15, -5323123688811)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3835548845694,0,24626395997502,[(39, 3536030481325),(23, -8051375288110)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1613102923338,0,11291720463366,[(55, 13334675534136),(47, 4243236577590),(31, -9661650345732)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨16,2222445922356,0,15557121456492,[(55, 9678617540028)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(119, 15557121456492),(63, 11291720463366)],[127]⟩])))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(17, 33, 44876428537556),(16, 7, -79261346225893),(15, 26, -278346807479511),(14, 7, -147011669006089),(13, 9, -115325967392162),(12, 3, -62774273247994),(11, 10, -50924525561202),(10, 4, -62639986049630),(9, 1, -10615942646811),(8, 6, -53949640846642),(7, 3, -20541774862851),(6, 1, -11714950245152),(5, 3, -51635727354427),(4, 1, -12737560935606),(3, 2, -28021329667324),(2, 1, -16159842089864),(1, 1, -12645090581616),(0, 1, -14598367086779)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,53,[]⟩,⟨2,17,[]⟩,⟨3,18,[]⟩]
def batchB003 : List Choice := [⟨5,17,[]⟩,⟨7,6,[]⟩,⟨10,27,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R06645

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06645

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06645

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06645

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06645

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06645

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R06645

namespace NOTTKernel.R06645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,7,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06645
