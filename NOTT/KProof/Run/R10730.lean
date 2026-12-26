import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033581541933,[],[[18197274123990000,7,5,6],[30155562436590000,7,6,7],[25143080295830000,7,7,8],[13252041571795000000,32,8,200,1849,9245,3],[37312824370000000,1,0],[37312824370000000,1,1],[37312824370000000,1,2],[37312824370000000,1,3],[37312824370000000,1,4],[37312824370000000,1,5],[37312824370000000,1,6],[37312824370000000,1,7],[37312824370000000,1,8]]⟩
def wire : List Int := (([9,7,-21744356650343,24,0,0,0,2683989856289,0,0,1,1,0,2680258573852,0,1,0,3731282437,2,1,0,2680258573852,0,1,0,3731282437,3,2,1,2676527291415,0,2,2,7462564874,1,7462564874,5,2,1,2676527291415,0,1,1,7462564874,7,3,1,2672796008978] ++ [0,2,5,11193847311,3,11193847311,15,4,1,3293995987294,0,1,7,-2484799913264,31,5,1,4492074457571,0,1,15,-5990392351385,63,6,1,2216322514384,0,1,31,13654511659122,95,6,1,2542997839513,0,1,31,11694459708348,127,7,1,267245896326,0,2,95,15930263602309,63,13643536326406]) ++ ([159,6,1,4364660128458,0,1,31,764485974678,191,7,1,2088908185271,0,2,159,15930263602309,63,891900303791,223,7,1,2415583510400,0,2,159,13643536326406,95,891900303791,255,8,1,139831567213,0,3,223,18206015545496,191,15592612944464,127,1019314632904,271,5,1,3154164420081,0,1,15,699157836065] ++ ([287,6,1,4352242890358,0,2,271,-7188470821662,31,838989403278,319,7,1,2076490947171,0,2,287,15930263602309,63,978820970491,351,7,1,2403166272300,0,2,287,13643536326406,95,978820970491,383,8,1,127414329113,0,3,351,18206015545496,319,15592612944464,127,1118652537704,415,7,1,4224828561245,0,2] ++ [287,891900303791,159,978820970491,447,8,1,1949076618058,0,3,415,18206015545496,319,1019314632904,191,1118652537704,479,8,1,2275751943187,0,3,415,15592612944464,351,1019314632904,223,1118652537704,511,9,1,0,0,4,479,20481767488683,447,17541689562522,383,1146728962017,255,1258484104917])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511],24,511,-21744356650343,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2683989856289,0,21110624915222,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] [⟨1,2680258573852,0,21106893632785,[(0, 3731282437)],[1,3,5,7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2680258573852,0,21106893632785,[(0, 3731282437)],[2,3,7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨3,2676527291415,0,21099431067911,[(2, 7462564874),(1, 7462564874)],[3,7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2676527291415,0,21099431067911,[(1, 7462564874)],[5,7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2672796008978,0,21088237220600,[(5, 11193847311),(3, 11193847311)],[7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3293995987294,0,23573037133864,[(7, -2484799913264)],[15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4492074457571,0,29563429485249,[(15, -5990392351385)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,2216322514384,0,15908917826127,[(31, 13654511659122)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,2542997839513,0,18195645102030,[(31, 11694459708348)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,267245896326,0,2265381499721,[(95, 15930263602309),(63, 13643536326406)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,4364660128458,0,32781360651690,[(31, 764485974678)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2088908185271,0,16851097049381,[(159, 15930263602309),(63, 891900303791)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2415583510400,0,19464499650413,[(159, 13643536326406),(95, 891900303791)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,139831567213,0,1258484104917,[(223, 18206015545496),(191, 15592612944464),(127, 1019314632904)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3154164420081,0,25481134687128,[(15, 699157836065)],[271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4352242890358,0,32669605508790,[(271, -7188470821662),(31, 838989403278)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,2076490947171,0,16739341906481,[(287, 15930263602309),(63, 978820970491)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2403166272300,0,19352744507513,[(287, 13643536326406),(95, 978820970491)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,127414329113,0,1146728962017,[(351, 18206015545496),(319, 15592612944464),(127, 1118652537704)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,4224828561245,0,35747705108018,[(287, 891900303791),(159, 978820970491)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,1949076618058,0,17541689562522,[(415, 18206015545496),(319, 1019314632904),(191, 1118652537704)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,2275751943187,0,20481767488683,[(415, 15592612944464),(351, 1019314632904),(223, 1118652537704)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 20481767488683),(447, 17541689562522),(383, 1146728962017),(255, 1258484104917)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(23, 90, 325718102050776),(22, 24, -355026663659073),(21, 24, -299165183062014),(20, 9, -260172922017879),(19, 24, 12339068347581),(18, 9, -150873184681179),(17, 9, -131272665173439),(16, 6, -180162761015022),(15, 3, -70522833098760),(14, 18, 4833702218448),(13, 6, -100199820382551),(12, 6, -87459482702520),(11, 3, -88298025737076),(10, 6, -16414653433665),(9, 3, -55508104536066),(8, 3, -49627948683744),(7, 3, -90591483661110),(6, 3, -72620306606955),(5, 3, -65165906867163),(4, 1, -21733162803032),(3, 2, -43466325606064),(2, 1, -21740625367906),(1, 1, -21740625367906),(0, 1, -21744356650343)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10730

namespace NOTTKernel.R10730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10730

namespace NOTTKernel.R10730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10730

namespace NOTTKernel.R10730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10730

namespace NOTTKernel.R10730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10730

namespace NOTTKernel.R10730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10730

namespace NOTTKernel.R10730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10730
