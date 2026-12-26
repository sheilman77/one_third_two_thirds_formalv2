import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014544622392,[],[[404324564739700000,0,4,5],[75356509122600000,4,3,4],[125186792210900000,4,4,5],[19756606696340000,7,5,6],[12536859999080000000,1,7],[723792747525000000000,5,6,7],[18180777990000000,1,0],[18180777990000000,1,1],[18180777990000000,1,2],[18180777990000000,1,3],[18180777990000000,1,4],[18180777990000000,1,5],[18180777990000000,1,6]]⟩
def wire : List Int := (([8,2,-11713842069734,28,0,0,0,1266412544498,0,0,1,1,0,1319454005341,0,1,0,-53041460843,2,1,1,1264594466699,0,1,0,1818077799,3,2,1,1463631450913,0,2,2,-398073968428,1,-288354891144,5,2,1,1317635927542,0,1,1,3636155598,7,3,1,2767792564807] ++ ([0,2,5,-4350469911795,3,-3912483341682,9,2,1,509211297675,0,1,1,1620485415332,11,3,1,653388743247,0,2,9,-432532336716,3,2430728122998,13,3,1,507393219876,0,2,9,5454233397,5,2430728122998,15,4,1,1957549857141,0,3,13,-5800626549060,11,-5216644455576,7,3240970830664,19,3] ++ [1,817515018861,0,1,3,1938349296156,23,4,1,2121676132755,0,2,19,-5216644455576,7,2584465728208,27,4,1,7272311195,0,2,19,3240970830664,11,2584465728208,31,5,1,1311433425089,0,3,27,-6520805569470,23,4051213538330,15,3230582160260,39,4,1,1459995295316,0,1,7,9274434725361,47,5])) ++ ([1,649752587650,0,2,39,4051213538330,15,10582231994852,55,5,1,813878863264,0,2,39,3230582160260,23,6538986347455,63,6,1,3636155598,0,3,55,4861456245996,47,3876698592312,31,7846783616946,71,4,1,3294049661592,0,1,7,-2105028387140,79,5,1,2483806953926,0,2,71,4051213538330,15,-2631285483925] ++ ([87,5,1,2647933229540,0,2,71,3230582160260,23,-2631285483925,95,6,1,1837690521874,0,3,87,4861456245996,79,3876698592312,31,-3157542580710,103,5,1,1986252392101,0,2,71,10582231994852,39,-2631285483925,111,6,1,1176009684435,0,3,103,4861456245996,79,11890029264343,47,-3157542580710,119,6,1,1340135960049] ++ [0,3,103,3876698592312,87,7846783616946,55,-3157542580710,127,7,1,529893252383,0,4,119,5671698953662,111,4522815024364,95,9154580886437,63,-3683799677495,239,7,1,646116432052,0,1,111,3709252766681,255,8,1,0,0,2,239,5168931456416,127,4239146019064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255],28,255,-11713842069734,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1266412544498,0,5600701735026,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1319454005341,0,5653743195869,[(0, -53041460843)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨2,1264594466699,0,6498444271823,[(0, 1818077799)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,1463631450913,0,6896518240251,[(2, -398073968428),(1, -288354891144)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1317635927542,0,8262813692713,[(1, 3636155598)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2767792564807,0,14540254663228,[(5, -4350469911795),(3, -3912483341682)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,509211297675,0,4033257780537,[(1, 1620485415332)],[9,11,13,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,653388743247,0,4465790117253,[(9, -432532336716),(3, 2430728122998)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,507393219876,0,5832085569715,[(9, 5454233397),(5, 2430728122998)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1957549857141,0,11632712118775,[(13, -5800626549060),(11, -5216644455576),(7, 3240970830664)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,817515018861,0,5122295219709,[(3, 1938349296156)],[19,23,27,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2121676132755,0,11955788935020,[(19, -5216644455576),(7, 2584465728208)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7272311195,0,1881324389045,[(19, 3240970830664),(11, 2584465728208)],[27,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1311433425089,0,8402129958515,[(27, -6520805569470),(23, 4051213538330),(15, 3230582160260)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1459995295316,0,8483258472211,[(7, 9274434725361)],[39,47,55,63,103,111,119,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,649752587650,0,4432044933881,[(39, 4051213538330),(15, 10582231994852)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,813878863264,0,5416802587565,[(39, 3230582160260),(23, 6538986347455)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3636155598,0,555346341569,[(55, 4861456245996),(47, 3876698592312),(31, 7846783616946)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3294049661592,0,20988210749932,[(7, -2105028387140)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2483806953926,0,17270425497813,[(71, 4051213538330),(15, -2631285483925)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2647933229540,0,17757628589672,[(71, 3230582160260),(23, -2631285483925)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1837690521874,0,13393726905501,[(87, 4861456245996),(79, 3876698592312),(31, -3157542580710)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1986252392101,0,13623417289424,[(71, 10582231994852),(39, -2631285483925)],[103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1176009684435,0,8761961043428,[(103, 4861456245996),(79, 11890029264343),(47, -3157542580710)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1340135960049,0,9910844972726,[(103, 3876698592312),(87, 7846783616946),(55, -3157542580710)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,529893252383,0,4239146019064,[(119, 5671698953662),(111, 4522815024364),(95, 9154580886437),(63, -3683799677495)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,646116432052,0,5168931456416,[(111, 3709252766681)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 5168931456416),(127, 4239146019064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(27, 152, 211107507651893),(26, 28, -38523918160290),(25, 124, -420752761331401),(24, 22, -167995786460855),(23, 28, -142382995627358),(22, 6, -50846982157000),(21, 37, -491061615428364),(20, 8, -128956336321009),(19, 11, -178304316817008),(18, 3, -54419105513642),(17, 37, -73147466208434),(16, 8, -48966587826606),(15, 11, -38457787649289),(14, 3, -20280716176139),(13, 18, -208500530320967),(12, 5, -35936109531869),(11, 5, -71072549868522),(10, 2, -20288637789772),(9, 8, -114988568046956),(8, 2, -19473463133829),(7, 3, -29882810588049),(6, 1, -10146398115245),(5, 3, -48104020352222),(4, 1, -11763247374979),(3, 2, -24165336382084),(2, 1, -11712023991935),(1, 1, -11766883530577),(0, 1, -11713842069734)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,41,[]⟩,⟨3,29,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩]
def batchB004 : List Choice := [⟨9,35,[]⟩,⟨11,15,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨19,17,[]⟩,⟨23,6,[]⟩]
def batchB010 : List Choice := [⟨27,8,[]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB010))
end NOTTKernel.R02613

namespace NOTTKernel.R02613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02613
