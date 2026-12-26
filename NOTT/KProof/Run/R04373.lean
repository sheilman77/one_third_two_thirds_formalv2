import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028745751224,[],[[50000000000000000,7,4,5],[41665228836150000000,1,7],[837070335288000000000,5,5,7],[35932189030000000,1,0],[35932189030000000,1,1],[35932189030000000,1,2],[35932189030000000,1,3],[35932189030000000,1,4],[35932189030000000,1,5],[35932189030000000,1,6]]⟩
def wire : List Int := (([8,2,-37467721773906,24,0,0,0,4191675415936,0,0,1,1,0,4188082197033,0,1,0,3593218903,2,1,1,4188082197033,0,1,0,3593218903,3,2,1,6264309313418,0,2,2,-4152454232770,1,-4152454232770,5,2,1,4184488978130,0,1,1,7186437806,7,3,1,6260716094515] ++ [0,2,5,-6228681349155,3,10779656709,9,2,1,4184488978130,0,1,1,7186437806,11,3,1,6260716094515,0,2,9,-6228681349155,3,10779656709,13,3,1,4180895759227,0,2,9,10779656709,5,10779656709,15,4,1,6257122875612,0,3,13,-8304908465540,11,14372875612,7,14372875612,23,4]) ++ ([1,14372875612,0,1,7,24985372875612,31,5,1,10779656709,0,2,23,17966094515,15,31231716094515,35,3,1,9586575423939,0,1,3,-9966798331563,39,4,1,9582982205036,0,2,35,14372875612,7,-13289064442084,43,4,1,9582982205036,0,2,35,14372875612,11,-13289064442084,47,5,1,9579388986133] ++ ([0,3,43,17966094515,39,17966094515,15,-16611330552605,55,5,1,3336638986133,0,2,39,31231716094515,23,-16611330552605,63,6,1,3333045767230,0,3,55,21559313418,47,37478059313418,31,-19933596663126,77,4,1,4177302540324,0,1,13,14372875612,79,5,1,6253529656709,0,2,77,-10381135581925,15,17966094515] ++ [95,6,1,7186437806,0,2,79,37478059313418,31,21559313418,111,6,1,9575795767230,0,2,79,-19933596663126,47,21559313418,127,7,1,3329452548327,0,3,111,43724402532321,95,-23255862773647,63,25152532321,255,8,1,0,0,1,127,26635620386616])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,255],24,255,-37467721773906,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4191675415936,0,22186754204068,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,255]⟩] [⟨1,4188082197033,0,22183160985165,[(0, 3593218903)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,4188082197033,0,24262981320453,[(0, 3593218903)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,6264309313418,0,28415435553223,[(2, -4152454232770),(1, -4152454232770)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4184488978130,0,22175974547359,[(1, 7186437806)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6260716094515,0,28404655896514,[(5, -6228681349155),(3, 10779656709)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4184488978130,0,26338904212071,[(1, 7186437806)],[9,11,13,15,31,43,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6260716094515,0,34647405896514,[(9, -6228681349155),(3, 10779656709)],[11,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4180895759227,0,26328124555362,[(9, 10779656709),(5, 10779656709)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6257122875612,0,34633033020902,[(13, -8304908465540),(11, 14372875612),(7, 14372875612)],[15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,14372875612,0,3419283020902,[(7, 24985372875612)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,10779656709,0,3401316926387,[(23, 17966094515),(15, 31231716094515)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,9586575423939,0,57928421202482,[(3, -9966798331563)],[35,39,43,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,9582982205036,0,57914048326870,[(35, 14372875612),(7, -13289064442084)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,9582982205036,0,64156798326870,[(35, 14372875612),(11, -13289064442084)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,9579388986133,0,64138832232355,[(43, 17966094515),(39, 17966094515),(15, -16611330552605)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3336638986133,0,26682332232355,[(39, 31231716094515),(23, -16611330552605)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3333045767230,0,26660772918937,[(55, 21559313418),(47, 37478059313418),(31, -19933596663126)],[63,127,255]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4177302540324,0,30476681344462,[(13, 14372875612)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,6253529656709,0,40857816926387,[(77, -10381135581925),(15, 17966094515)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,7186437806,0,3379757612969,[(79, 37478059313418),(31, 21559313418)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,9575795767230,0,70360022918937,[(79, -19933596663126),(47, 21559313418)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,3329452548327,0,26635620386616,[(111, 43724402532321),(95, -23255862773647),(63, 25152532321)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 26635620386616)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(23, 86, 232237892489628),(22, 86, -2058425460759348),(21, 28, -1657366611237956),(20, 21, -212918588168371),(19, 10, -440692485632826),(18, 2, -74863579169752),(17, 37, -924981057707299),(16, 8, -215518961829064),(15, 18, -1017726226615394),(14, 5, -269902439542180),(13, 5, -269902439542180),(12, 2, -103166762238672),(11, 11, -147243848117323),(10, 3, -51941111101644),(9, 8, -345210364055344),(8, 2, -74892324920976),(7, 3, -126897229728480),(6, 1, -37456942117197),(5, 3, -126897229728480),(4, 1, -37456942117197),(3, 2, -83233165575546),(2, 1, -37464128555003),(1, 1, -37464128555003),(0, 1, -37467721773906)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,49,[]⟩,⟨3,37,[]⟩]
def batchB002 : List Choice := [⟨5,49,[]⟩,⟨7,30,[]⟩,⟨9,10,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R04373

namespace NOTTKernel.R04373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04373
