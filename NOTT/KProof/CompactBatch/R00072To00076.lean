module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,3,15],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009008142799,[],[[48647994450170000,7,0,1],[2567600277491000000000,5,1,3],[22990007960860000000,1,4],[270401109965000000000,5,3,4],[18016285600000000,1,0],[18016285600000000,1,1],[18016285600000000,1,2],[18016285600000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨5,5404885680,0,2053822485961,[(4,12151493951270),(1,3603257120)],[5,7,15,31]⟩ (.node 2 ⟨2,5810750751350,0,19469860082971,[(0,272202738525)],[2,3,6,7,11,15,31]⟩ (.node 1 ⟨1,7206514240,0,2059227371641,[(0,6075746975635)],[1,3,5,7,11,15,31]⟩ (.node 0 ⟨0,6082953489875,0,14210721322911,[],[0,1,2,3,4,5,6,7,11,15,31]⟩ .empty .empty) .empty) (.node 4 ⟨4,6081151861315,0,20281063412866,[(0,1801628560)],[4,5,6,7,15,31]⟩ (.node 3 ⟨3,5404885680,0,2053822485961,[(2,11610691731340),(1,3603257120)],[3,7,11,15,31]⟩ .empty .empty) .empty)) (.node 11 ⟨8,2030401314681,0,12180606259526,[(3,-6074989287003)],[11,15,31]⟩ (.node 7 ⟨7,3603257120,0,2046615971721,[(6,17416037597010),(5,5404885680),(3,5404885680)],[7,15,31]⟩ (.node 6 ⟨6,5808949122790,0,25267999434401,[(4,544405477050),(2,3603257120)],[6,7,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨10,0,0,0,[(15,10142998430605)],[31]⟩ (.node 15 ⟨9,2028599686121,0,12171598116726,[(11,7206514240),(7,-8099985716004)],[15,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,11,15,31],11,31,-13028754282975,#[],[1,2,3,4,5,6,7,11,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,256),(3,4),(5,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,3,15],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00072

namespace NOTTKernel.R00073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,4],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060642587852,[],[[30611045348790000,7,0,1],[34694477325610000,7,1,2],[17498845132430000000,1,3],[1734723866280000000000,5,2,3],[151606469630000000,1,0],[151606469630000000,1,1],[151606469630000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 6 ⟨6,3852263360949,0,15424214090759,[(4,2571670157146),(2,30321293924)],[6,7,14,15]⟩ (.node 3 ⟨3,30321293925,0,136445822663,[(2,7674205427972),(1,2571670157146)],[3,7,15]⟩ (.node 1 ⟨1,1316156372498,0,3993951058382,[(0,3837102713986)],[1,3,5,7,13,15]⟩ (.node 0 ⟨0,5153259086484,0,11668156486354,[],[0,1,2,3,4,5,6,7,12,13,14,15]⟩ .empty .empty) (.node 2 ⟨2,3867424007911,0,11647753964621,[(0,1285835078573)],[2,3,6,7,14,15]⟩ .empty .empty)) (.node 5 ⟨5,1300995725536,0,5219143549107,[(4,7674205427972),(1,30321293924)],[5,7,13,15]⟩ (.node 4 ⟨4,5138098439522,0,16730451691065,[(0,15160646962)],[4,5,6,7,12,13,14,15]⟩ .empty .empty) .empty)) (.node 13 ⟨9,1285835078573,0,6429175392865,[(12,11511308141958),(5,45481940889)],[13,15]⟩ (.node 12 ⟨8,5122937792559,0,21777586248809,[(4,30321293926)],[12,13,14,15]⟩ (.node 7 ⟨7,15160646963,0,75803234815,[(6,11511308141958),(5,3857505235719),(3,45481940886)],[7,15]⟩ .empty .empty) .empty) (.node 15 ⟨11,0,0,0,[(14,15348410855944),(13,5143340314292),(7,60642587852)],[15]⟩ (.node 14 ⟨10,3837102713986,0,19185513569930,[(12,3857505235719),(6,45481940889)],[14,15]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,12,13,14,15],12,15,-7356546834533,#[],[1,2,3,4,5,6,7,12,13,14],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,4],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00073

namespace NOTTKernel.R00074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,5],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044227794128,[],[[31920682609810000,7,0,1],[34039658695090000,7,1,2],[17130398832870000000,1,3],[1701982934755000000000,5,2,3],[110569485320000000,1,0],[110569485320000000,1,1],[110569485320000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨5,1080067222458,0,4331325838364,[(4,7993027551558),(1,22113897066)],[5,7,13,15]⟩ (.node 2 ⟨2,4018627672844,0,12089053864129,[(0,1069010273926)],[2,3,6,7,15]⟩ (.node 1 ⟨1,1091124170991,0,3306543358570,[(0,3996513775779)],[1,3,5,7,13,15]⟩ (.node 0 ⟨0,5087637946770,0,11299570910128,[],[0,1,2,3,4,5,6,7,13,15]⟩ .empty .empty) .empty) (.node 4 ⟨4,5076580998237,0,16320867165701,[(0,11056948533)],[4,5,6,7,13,15]⟩ (.node 3 ⟨3,22113897065,0,99512536792,[(2,7993027551558),(1,2138020547852)],[3,7,15]⟩ .empty .empty) .empty)) (.node 13 ⟨8,1069010273926,0,5345051369630,[(5,33170845596)],[13,15]⟩ (.node 7 ⟨7,11056948532,0,55284742660,[(6,11989541327337),(5,3207030821778),(3,33170845599)],[7,15]⟩ (.node 6 ⟨6,4007570724311,0,16041339845776,[(4,2138020547852),(2,22113897066)],[6,7,15]⟩ .empty .empty) .empty) (.node 15 ⟨9,0,0,0,[(13,4276041095704),(7,44227794128)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,13,15],10,15,-7095879055093,#[],[1,2,3,4,5,6,7,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,5],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00074

namespace NOTTKernel.R00075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,6],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047954687129,[],[[32197044504170000,7,0,1],[33901477747920000,7,1,2],[17070625591780000000,1,3],[1695073887396000000000,5,2,3],[119886717820000000,1,0],[119886717820000000,1,1],[119886717820000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨5,1037041897363,0,4160156261234,[(4,8063901326700),(1,23977343564)],[5,7,15]⟩ (.node 2 ⟨2,4055928006914,0,12203750036088,[(0,1025053225581)],[2,3,6,7,14,15]⟩ (.node 1 ⟨1,1049030569145,0,3183057722781,[(0,4031950663350)],[1,3,5,7,15]⟩ (.node 0 ⟨0,5080981232495,0,11246959049481,[],[0,1,2,3,4,5,6,7,14,15]⟩ .empty .empty) .empty) (.node 4 ⟨4,5068992560713,0,16256008251284,[(0,11988671782)],[4,5,6,7,14,15]⟩ (.node 3 ⟨3,23977343564,0,107898046038,[(2,8063901326700),(1,2050106451162)],[3,7,15]⟩ .empty .empty) .empty)) (.node 14 ⟨8,4031950663350,0,20159753316750,[(6,35966015346)],[14,15]⟩ (.node 7 ⟨7,11988671782,0,59943358910,[(6,12095851990050),(5,3075159676743),(3,35966015346)],[7,15]⟩ (.node 6 ⟨6,4043939335132,0,16187746012310,[(4,2050106451162),(2,23977343564)],[6,7,14,15]⟩ .empty .empty) .empty) (.node 15 ⟨9,0,0,0,[(14,16127802653400),(7,47954687128)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,14,15],10,15,-7068628869977,#[],[1,2,3,4,5,6,7,14],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,6],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00075

namespace NOTTKernel.R00076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040754979627,[],[[30040763687060000,7,0,1],[34979618156470000,7,1,2],[17591696527300000000,1,3],[1748980907823000000000,5,2,3],[101887449070000000,1,0],[101887449070000000,1,1],[101887449070000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 4 ⟨4,5144609641088,0,16827699014205,[(0,10188744906)],[4,5,6,7,15]⟩ (.node 2 ⟨2,3781305784867,0,11374483589321,[(0,1373492601127)],[2,3,6,7,15]⟩ (.node 1 ⟨1,1393870090940,0,4212176507540,[(0,3760928295054)],[1,3,5,7,15]⟩ (.node 0 ⟨0,5154798385994,0,11734033097648,[],[0,1,2,3,4,5,6,7,15]⟩ .empty .empty) .empty) (.node 3 ⟨3,20377489813,0,91698704159,[(2,7521856590108),(1,2746985202254)],[3,7,15]⟩ .empty .empty)) (.node 7 ⟨7,10188744907,0,50943724535,[(6,11282784885162),(5,4120477803381),(3,30566234718)],[7,15]⟩ (.node 6 ⟨6,3771117039961,0,15094656904751,[(4,2746985202254),(2,20377489812)],[6,7,15]⟩ (.node 5 ⟨5,1383681346034,0,5544914129043,[(4,7521856590108),(1,20377489812)],[5,7,15]⟩ .empty .empty) .empty) (.node 15 ⟨8,0,0,0,[(7,40754979628)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,15],9,15,-7365697876219,#[],[1,2,3,4,5,6,7],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00076
