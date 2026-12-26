import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10097890962481,[],[[9500777840000000,4,4,5],[49524961108000000,7,5,6],[27061945265270000000,1,7],[2258537954584000000000,5,6,7],[122363703100000000,1,0],[122363703100000000,1,1],[122363703100000000,1,2],[122363703100000000,1,3],[122363703100000000,1,4],[122363703100000000,1,5],[122363703100000000,1,6]]⟩
def wire : List Int := (([8,7,-24102216788090,25,0,0,0,2791849118694,0,0,1,1,0,2779612748384,0,1,0,12236370310,2,1,0,2779612748384,0,1,0,12236370310,3,2,1,2767376378074,0,2,2,24472740620,1,24472740620,5,2,1,6263773807266,0,1,1,-6968322117764,7,3,1,6251537436956] ++ ([0,2,5,36709110930,3,-10452483176646,11,3,1,2755140007764,0,1,3,36709110930,15,4,1,6246217632914,0,2,11,-13964310500600,7,21279216168,21,3,1,6149613092289,0,1,5,342482144931,23,4,1,6137376721979,0,2,21,48945481240,7,456642859908,31,5,1,6132056917937,0,2] ++ [23,26599020210,15,570803574885,47,5,1,138633455598,0,1,15,30537920886580,63,6,1,24472740621,0,2,47,684964289862,31,36645505063896,69,3,1,6686957638588,0,1,5,-1269551493966,71,4,1,6674721268278,0,2,69,48945481240,7,-1692735325288,79,5,1,6669401464236,0,2,71,26599020210])) ++ ([15,-2115919156610,85,4,1,6572796923611,0,2,69,456642859908,21,-1692735325288,87,5,1,6560560553301,0,3,85,61181851550,71,570803574885,23,-2115919156610,95,6,1,6555240749259,0,3,87,31918824252,79,684964289862,31,-2539102987932,111,6,1,561817286920,0,2,79,36645505063896,47,-2539102987932,127,7] ++ ([1,447656571943,0,3,111,799125004839,95,42753089241212,63,-2962286819254,207,6,1,6221744892293,0,1,79,2685939431658,223,7,1,6107584177316,0,2,207,799125004839,95,3133596003601,239,7,1,114160714977,0,2,207,42753089241212,111,3133596003601,255,8,1,0,0,3,239,913285719816,223,48860673418528] ++ [127,3581252575544])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255],25,255,-24102216788090,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2791849118694,0,17950958653992,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] [⟨1,2779612748384,0,17938722283682,[(0, 12236370310)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2779612748384,0,17938722283682,[(0, 12236370310)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2767376378074,0,17914249543062,[(2, 24472740620),(1, 24472740620)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6263773807266,0,31899839259830,[(1, -6968322117764)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6251537436956,0,31863130148900,[(5, 36709110930),(3, -10452483176646)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2755140007764,0,17877540432132,[(3, 36709110930)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6246217632914,0,31841850932732,[(11, -13964310500600),(7, 21279216168)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6149613092289,0,37340015321636,[(5, 342482144931)],[21,23,31,63,85,87,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6137376721979,0,37291069840396,[(21, 48945481240),(7, 456642859908)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6132056917937,0,37264470820186,[(23, 26599020210),(15, 570803574885)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,138633455598,0,1303930046152,[(15, 30537920886580)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,24472740621,0,618965756290,[(47, 684964289862),(31, 36645505063896)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6686957638588,0,40767931288763,[(5, -1269551493966)],[69,71,79,85,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,6674721268278,0,40718985807523,[(69, 48945481240),(7, -1692735325288)],[71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6669401464236,0,40692386787313,[(71, 26599020210),(15, -2115919156610)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6572796923611,0,46427442492558,[(69, 456642859908),(21, -1692735325288)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,6560560553301,0,46366260641008,[(85, 61181851550),(71, 570803574885),(23, -2115919156610)],[87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6555240749259,0,46334341816756,[(87, 31918824252),(79, 684964289862),(31, -2539102987932)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,561817286920,0,4046881723417,[(79, 36645505063896),(47, -2539102987932)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,447656571943,0,3581252575544,[(111, 799125004839),(95, 42753089241212),(63, -2962286819254)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,6221744892293,0,43666374961028,[(79, 2685939431658)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6107584177316,0,48860673418528,[(207, 799125004839),(95, 3133596003601)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,114160714977,0,913285719816,[(207, 42753089241212),(111, 3133596003601)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 913285719816),(223, 48860673418528),(127, 3581252575544)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 116, 1108442577938191),(23, 23, 98909591605262),(22, 37, -1184478621714243),(21, 9, -299694390091030),(20, 56, 164610975775404),(19, 14, -30044165525030),(18, 28, -979717044767592),(17, 10, -337107076627538),(16, 2, -64279766885503),(15, 9, -323867844975952),(14, 4, -137414689656360),(13, 1, -32327854029510),(12, 14, 7569952715900),(11, 5, -23290351184482),(10, 9, -302374063123992),(9, 4, -129354521461875),(8, 1, -30715820390613),(7, 5, -175979955617382),(6, 2, -48057597132460),(5, 3, -100057575132226),(4, 1, -31058302535544),(3, 2, -48131015354320),(2, 1, -24089980417780),(1, 1, -24089980417780),(0, 1, -24102216788090)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09129

namespace NOTTKernel.R09129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09129

namespace NOTTKernel.R09129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09129

namespace NOTTKernel.R09129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09129

namespace NOTTKernel.R09129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09129

namespace NOTTKernel.R09129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09129

namespace NOTTKernel.R09129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09129
