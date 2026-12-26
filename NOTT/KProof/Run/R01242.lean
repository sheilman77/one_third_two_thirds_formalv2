import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014458584902,[],[[168747971522800000,4,1,2],[32102159706990000,7,2,3],[16054804596200000,2,4,5],[1342693870255000000000,5,3,5],[17510346366650000,7,5,6],[168747971522800000,6,6],[20655121290000000,1,0],[20655121290000000,1,1],[20655121290000000,1,2],[20655121290000000,1,3],[20655121290000000,1,4],[20655121290000000,1,5],[20655121290000000,1,6]]⟩
def wire : List Int := (([7,3,-11875118069157,28,0,0,0,1824786823396,0,0,1,1,1,4678318156769,0,1,0,-2853531333373,2,1,1,12393072771,0,1,0,1812393750625,3,2,1,2865924406144,0,2,2,-5707062666746,1,3624787501250,5,2,1,2232768686384,0,1,1,4891098940770,7,3,1,420374935759] ++ ([0,2,5,5437181251875,3,7336648411155,9,2,1,5201080874829,0,1,1,-1045525436120,11,3,1,3388687124204,0,2,9,5437181251875,3,-1568288154180,13,3,1,2755531404444,0,2,9,7336648411155,5,-1568288154180,15,4,1,943137653819,0,3,13,7249575002500,11,9782197881540,7,-2091050872240,23,4] ++ [1,97213331706,0,1,7,1292646416212,31,5,1,619976049766,0,2,23,-2613813590300,15,1615808020265,45,4,1,2231001558886,0,1,13,2098119382232,47,5,1,418607808261,0,2,45,9061968753125,15,2622649227790,63,6,1,95446204208,0,2,47,1938969624318,31,3147179073348,65,2,1,4582871952561])) ++ ([0,1,1,190892408416,67,3,1,2770478201936,0,2,65,5437181251875,3,286338612624,69,3,1,2137322482176,0,2,65,7336648411155,5,286338612624,71,4,1,324928731551,0,3,69,7249575002500,67,9782197881540,7,381784816832,73,3,1,5105634670621,0,2,65,-1568288154180,9,286338612624,75,4] ++ ([1,3293240919996,0,3,73,7249575002500,67,-2091050872240,11,381784816832,77,4,1,2660085200236,0,3,73,9782197881540,69,-2091050872240,13,381784816832,79,5,1,847691449611,0,4,77,9061968753125,75,12227747351925,71,-2613813590300,15,477231021040,87,5,1,1767127498,0,2,71,1615808020265,23,477231021040,95,6] ++ [1,524529845558,0,3,87,-3136576308360,79,1938969624318,31,572677225248,109,5,1,2135555354678,0,2,77,2622649227790,45,477231021040,111,6,1,323161604053,0,3,109,10874362503750,79,3147179073348,47,572677225248,127,7,1,0,0,3,111,2262131228371,95,3671708918906,63,668123429456])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,65,67,69,71,73,75,77,79,87,95,109,111,127],28,127,-11875118069157,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1824786823396,0,5746989542832,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,65,67,69,71,73,75,77,79,87,95,109,111,127]⟩] (HAppend.hAppend [⟨1,4678318156769,0,12633290240443,[(0, -2853531333373)],[1,3,5,7,9,11,13,15,23,31,45,47,63,65,67,69,71,73,75,77,79,87,95,109,111,127]⟩] [⟨2,12393072771,0,3934595792207,[(0, 1812393750625)],[2,3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩])) (HAppend.hAppend [⟨3,2865924406144,0,9641658458953,[(2, -5707062666746),(1, 3624787501250)],[3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2232768686384,0,7742191299673,[(1, 4891098940770)],[5,7,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,420374935759,0,2305010047798,[(5, 5437181251875),(3, 7336648411155)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5201080874829,0,19815965695219,[(1, -1045525436120)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3388687124204,0,15011940163104,[(9, 5437181251875),(3, -1568288154180)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2755531404444,0,12479317284064,[(9, 7336648411155),(5, -1568288154180)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,943137653819,0,5229742281564,[(13, 7249575002500),(11, 9782197881540),(7, -2091050872240)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,97213331706,0,1012363631586,[(7, 1292646416212)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,619976049766,0,3815302502804,[(23, -2613813590300),(15, 1615808020265)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,2231001558886,0,11669061806899,[(13, 2098119382232)],[45,47,63,109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,418607808261,0,2607093053774,[(45, 9061968753125),(15, 2622649227790)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,95446204208,0,668123429456,[(47, 1938969624318),(31, 3147179073348)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,4582871952561,0,16737164044466,[(1, 190892408416)],[65,67,69,71,73,75,77,79,87,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,2770478201936,0,11933138512351,[(65, 5437181251875),(3, 286338612624)],[67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,2137322482176,0,9400515633311,[(65, 7336648411155),(5, 286338612624)],[69,71,77,79,87,95,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,324928731551,0,2150940630811,[(69, 7249575002500),(67, 9782197881540),(7, 381784816832)],[71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5105634670621,0,24253476936384,[(65, -1568288154180),(9, 286338612624)],[73,75,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,3293240919996,0,17637057653644,[(73, 7249575002500),(67, -2091050872240),(11, 381784816832)],[75,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2660085200236,0,14471279054844,[(73, 9782197881540),(69, -2091050872240),(13, 381784816832)],[77,79,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,847691449611,0,5409310301719,[(77, 9061968753125),(75, 12227747351925),(71, -2613813590300),(15, 477231021040)],[79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1767127498,0,535132610546,[(71, 1615808020265),(23, 477231021040)],[87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,524529845558,0,3671708918906,[(87, -3136576308360),(79, 1938969624318),(31, 572677225248)],[95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨25,2135555354678,0,13136493732121,[(77, 2622649227790),(45, 477231021040)],[109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,323161604053,0,2262131228371,[(109, 10874362503750),(79, 3147179073348),(47, 572677225248)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(111, 2262131228371),(95, 3671708918906),(63, 668123429456)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,45,47,63,65,67,69,71,73,75,77,79,87,95,109,111]⟩
def initial : Sparse.Cells := [(27, 121, 230498566370629),(26, 48, 42479790184097),(25, 8, -51000472067737),(24, 52, -116914462909572),(23, 11, -22128115809918),(22, 30, -77896073214324),(21, 6, -52043703197586),(20, 8, -97971295720786),(19, 2, -31593881374320),(18, 8, -23763491009661),(17, 2, -16752320432095),(16, 3, -35401547403549),(15, 1, -14537756994114),(14, 21, -8608515667392),(13, 10, -15760709016762),(12, 2, -15647126278971),(11, 11, -46856472700638),(10, 3, -12722782025497),(9, 8, -39218714066361),(8, 2, -19843365043435),(7, 3, -40347218781693),(6, 1, -15774174838650),(5, 3, -16600721274133),(4, 1, -9837550461760),(3, 2, -26873648886558),(2, 1, -10062724318532),(1, 1, -14728649402530),(0, 1, -11875118069157)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,45,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,24,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,9,[1]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,3,[]⟩,⟨69,3,[]⟩,⟨71,4,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01242

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01242

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01242

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01242

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01242

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01242

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01242

namespace NOTTKernel.R01242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01242
