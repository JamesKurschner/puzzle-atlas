// Expanded crossword word list. Every clue was written for Puzzle Atlas.
// Format: WORD|Clue|Category. Merged with wordBankRaw by WordBank.all.
let wordBankRawExtra = """
PHONE|Device you dial|General
RUST|Corrosion on old iron|General
TUNIS|North African capital near ancient Carthage|Places
ONTO|To a position on|General
AFTERNOON|Time between lunch and dinner|General
MORTAL|Subject to death|General
GROOM|Brush a horse|General
GUISE|Outward appearance|General
ROACH|Scuttling kitchen pest|General
MEDIC|Battlefield helper|General
MORROW|The next day, poetically|General
LASH|Hair on an eyelid|General
ALPACA|Fluffy South American cousin of the llama|Animals
ANTEATER|Long-snouted insect eater|Animals
ARMADILLO|Mammal with a bony, banded shell|Animals
BABOON|Large monkey with a doglike face|Animals
BAT|Flying mammal that hunts at night|Animals
BEAR|Big furry animal that hibernates|Animals
BISON|Shaggy grazer of the plains|Animals
BOAR|Wild pig with tusks|Animals
BUFFALO|Large wild ox|Animals
BUNNY|Young rabbit, informally|Animals
CANARY|Small yellow songbird|Animals
CARIBOU|Reindeer of North America|Animals
CAT|Purring house pet|Animals
CHEETAH|Fastest land animal|Animals
CHICKEN|Farm bird that clucks|Animals
CHIMP|Clever ape, for short|Animals
CICADA|Insect with a loud summer buzz|Animals
CLAM|Shellfish that may hide a pearl|Animals
COBRA|Snake that spreads a hood|Animals
COW|Farm animal that gives milk|Animals
COYOTE|Wild dog that howls at the moon|Animals
CRAB|Sideways-walking shellfish|Animals
CRANE|Tall wading bird, or a construction machine|Animals
CRICKET|Chirping insect, or a bat-and-ball sport|Animals
CROW|Glossy black bird|Animals
DEER|Graceful forest animal with antlers|Animals
DOG|Loyal pet that barks|Animals
DONKEY|Long-eared relative of the horse|Animals
DOVE|Bird that symbolizes peace|Animals
DRAGONFLY|Insect with shimmering double wings|Animals
DUCK|Water bird that quacks|Animals
ELEPHANT|Largest land animal, with a trunk|Animals
FERRET|Slinky pet related to the weasel|Animals
FINCH|Small seed-eating bird|Animals
FLAMINGO|Pink bird that stands on one leg|Animals
FOX|Clever animal with a bushy tail|Animals
FROG|Leaping amphibian that croaks|Animals
GECKO|Lizard that can climb walls|Animals
GERBIL|Small desert rodent kept as a pet|Animals
GOAT|Bearded farm animal that climbs|Animals
GOOSE|Honking water bird|Animals
GORILLA|Largest of the apes|Animals
GOPHER|Burrowing rodent with cheek pouches|Animals
GULL|Seabird that loves the beach|Animals
HAWK|Sharp-eyed bird of prey|Animals
HEDGEHOG|Small spiny mammal that curls into a ball|Animals
HIPPO|River giant, for short|Animals
HYENA|Animal known for its laughing call|Animals
IGUANA|Large tropical lizard|Animals
IMPALA|Leaping African antelope|Animals
JACKAL|Wild dog of Africa and Asia|Animals
JAGUAR|Spotted big cat of the Americas|Animals
JELLYFISH|Stinging sea creature with no bones|Animals
KANGAROO|Hopping animal with a pouch|Animals
KITTEN|Young cat|Animals
KIWI|Flightless bird of New Zealand|Animals
LAMB|Young sheep|Animals
LEMUR|Ringtailed primate of Madagascar|Animals
LEOPARD|Spotted big cat|Animals
LOBSTER|Shellfish with big claws|Animals
LYNX|Wild cat with tufted ears|Animals
MACAW|Colorful long-tailed parrot|Animals
MOLE|Burrowing animal with tiny eyes|Animals
MONKEY|Tree-swinging primate|Animals
MOSQUITO|Biting insect that whines|Animals
MOTH|Night flyer drawn to lamps|Animals
MOUSE|Small squeaking rodent|Animals
MULE|Cross between a horse and a donkey|Animals
NEWT|Small salamander|Animals
OCTOPUS|Sea creature with eight arms|Animals
ORCA|Black-and-white ocean hunter|Animals
OSTRICH|Largest living bird|Animals
OYSTER|Shellfish that can make pearls|Animals
PARROT|Bird that can mimic speech|Animals
PEACOCK|Bird with a showy fanned tail|Animals
PELICAN|Bird with a pouch under its bill|Animals
PIG|Farm animal that oinks|Animals
PIGEON|Common city bird|Animals
PONY|Small horse|Animals
POODLE|Curly-coated dog breed|Animals
PORCUPINE|Rodent covered in quills|Animals
PUFFIN|Seabird with a colorful beak|Animals
PUPPY|Young dog|Animals
PYTHON|Large snake that squeezes its prey|Animals
RACCOON|Masked animal that raids trash cans|Animals
RAM|Male sheep|Animals
RAT|Rodent with a long tail|Animals
RAVEN|Large black bird of legend|Animals
REINDEER|Antlered animal of the far north|Animals
RHINO|Horned giant, for short|Animals
ROBIN|Red-breasted songbird|Animals
SALMON|Fish that swims upstream to spawn|Animals
SCORPION|Arachnid with a stinging tail|Animals
SEAL|Sea mammal that barks|Animals
SHARK|Fish with rows of sharp teeth|Animals
SHEEP|Woolly farm animal|Animals
SHRIMP|Small shellfish|Animals
SKUNK|Striped animal with a smelly spray|Animals
SLOTH|Very slow tree dweller|Animals
SPIDER|Eight-legged web spinner|Animals
SQUID|Sea creature that squirts ink|Animals
SQUIRREL|Bushy-tailed nut collector|Animals
STARFISH|Five-armed sea creature|Animals
STORK|Long-legged bird of folklore|Animals
SWAN|Graceful long-necked water bird|Animals
TOAD|Warty cousin of the frog|Animals
TOUCAN|Bird with a huge colorful bill|Animals
TROUT|Freshwater fish prized by anglers|Animals
TUNA|Large ocean fish often canned|Animals
TURKEY|Large bird with a fan tail|Animals
VULTURE|Bird that feeds on remains|Animals
WASP|Stinging insect with a narrow waist|Animals
WEASEL|Slim, quick little predator|Animals
WHALE|Largest animal in the ocean|Animals
WOLF|Wild relative of the dog that howls|Animals
WOMBAT|Burrowing Australian marsupial|Animals
WORM|Wriggly creature in garden soil|Animals
WREN|Tiny brown songbird|Animals
ALGAE|Simple green growth in ponds|Nature
AVALANCHE|Rushing slide of snow|Nature
BAMBOO|Fast-growing woody grass|Nature
BARK|Outer covering of a tree|Nature
BASIN|Bowl-shaped dip in the land|Nature
BAY|Curved inlet of the sea|Nature
BEACH|Sandy shore|Nature
BERRY|Small juicy fruit|Nature
BIRCH|Tree with peeling white bark|Nature
BLOSSOM|Flower on a fruit tree|Nature
BOG|Spongy wetland|Nature
BOULDER|Very large rock|Nature
BRANCH|Limb of a tree|Nature
BROOK|Small stream|Nature
BUSH|Low woody plant|Nature
CACTUS|Prickly desert plant|Nature
CEDAR|Fragrant evergreen tree|Nature
CLOVER|Plant with three-part leaves|Nature
COAST|Land next to the sea|Nature
CORAL|Reef builder of warm seas|Nature
CRATER|Bowl-shaped hole from an impact|Nature
CREEK|Narrow stream|Nature
DAISY|White flower with a yellow center|Nature
DELTA|Fan of land at a river mouth|Nature
DEW|Morning droplets on grass|Nature
FIELD|Open stretch of land|Nature
FJORD|Narrow sea inlet between cliffs|Nature
FLOWER|Bloom on a plant|Nature
GEYSER|Spring that shoots hot water|Nature
GORGE|Deep narrow valley|Nature
GRASS|Green blades on a lawn|Nature
GROVE|Small group of trees|Nature
GULF|Large bay|Nature
HILL|Small rise in the land|Nature
IVY|Climbing evergreen vine|Nature
JUNGLE|Dense tropical forest|Nature
LAVA|Molten rock from a volcano|Nature
LEAF|Green part of a plant|Nature
LILY|Trumpet-shaped flower|Nature
MAPLE|Tree whose sap makes syrup|Nature
MOUNTAIN|Very high hill|Nature
MUD|Wet, sticky earth|Nature
MUSHROOM|Fungus with a cap and stem|Nature
OASIS|Watering spot in the desert|Nature
ORCHID|Exotic flower prized by growers|Nature
PALM|Tropical tree with fronds|Nature
PEAK|Top of a mountain|Nature
PINE|Evergreen with needles and cones|Nature
POLLEN|Yellow flower dust|Nature
POND|Small still body of water|Nature
POPPY|Red flower of the fields|Nature
REEF|Ridge of rock or coral near the surface|Nature
RIDGE|Long narrow hilltop|Nature
ROCK|Hard piece of stone|Nature
ROOT|Part of a plant underground|Nature
SAPLING|Young tree|Nature
SEED|It grows into a plant|Nature
SHORE|Edge of a lake or sea|Nature
SOIL|Earth for growing plants|Nature
SPRUCE|Evergreen used as a holiday tree|Nature
STEM|Stalk of a flower|Nature
STREAM|Small flowing body of water|Nature
SUNFLOWER|Tall flower that faces the light|Nature
SWAMP|Wet, marshy land|Nature
THORN|Sharp point on a stem|Nature
TULIP|Cup-shaped spring flower|Nature
TUNDRA|Treeless frozen plain|Nature
TWIG|Small thin branch|Nature
VINE|Climbing plant|Nature
WATERFALL|River dropping over a cliff|Nature
WAVE|Rolling ridge of sea water|Nature
WEED|Unwanted garden plant|Nature
WETLAND|Marsh, swamp or bog|Nature
WOODS|Small forest|Nature
ALMOND|Oval nut|Food
APRICOT|Small orange stone fruit|Food
AVOCADO|Creamy green fruit for guacamole|Food
BACON|Crispy breakfast strips|Food
BAGEL|Ring-shaped bread roll|Food
BANANA|Long yellow fruit|Food
BARLEY|Grain used in soup|Food
BASIL|Herb in pesto|Food
BEAN|Seed in a pod, often baked|Food
BEEF|Meat from cattle|Food
BEET|Deep red root vegetable|Food
BISCUIT|Small baked bread or cookie|Food
BROCCOLI|Green vegetable like little trees|Food
BROTH|Clear soup|Food
BROWNIE|Chocolate square treat|Food
BURGER|Patty in a bun|Food
BURRITO|Wrapped tortilla filled with beans and more|Food
CABBAGE|Leafy head vegetable|Food
CAKE|Birthday dessert|Food
CANDY|Sweet treat|Food
CARAMEL|Chewy burnt-sugar sweet|Food
CASHEW|Curved nut|Food
CEREAL|Breakfast grains with milk|Food
CHERRY|Small red stone fruit|Food
CHILI|Spicy pepper or stew|Food
CHIPS|Crunchy fried snacks|Food
CHOCOLATE|Sweet made from cocoa|Food
CINNAMON|Warm spice from bark|Food
COCONUT|Hairy tropical fruit with milk inside|Food
COFFEE|Morning drink from roasted beans|Food
CORN|Yellow kernels on a cob|Food
CRACKER|Thin crisp biscuit|Food
CREAM|Rich top of milk|Food
CREPE|Thin French pancake|Food
CUCUMBER|Cool green salad vegetable|Food
CUPCAKE|Small frosted cake|Food
CURRY|Spiced dish from South Asia|Food
DATE|Sweet fruit of a palm|Food
DONUT|Fried ring of dough|Food
DUMPLING|Dough parcel with a filling|Food
FUDGE|Soft chocolate candy|Food
GINGER|Spicy root|Food
GRAVY|Sauce from meat juices|Food
GUAVA|Tropical fruit with pink flesh|Food
HAM|Cured pork|Food
HAZELNUT|Nut in chocolate spreads|Food
JAM|Fruit spread|Food
JELLY|Wobbly fruit dessert|Food
JUICE|Drink squeezed from fruit|Food
KALE|Leafy green superfood|Food
KETCHUP|Tomato sauce for fries|Food
LASAGNA|Layered pasta bake|Food
LENTIL|Small lens-shaped legume|Food
LETTUCE|Salad leaf|Food
LIME|Small green citrus|Food
LOLLIPOP|Candy on a stick|Food
MACARONI|Small tube pasta|Food
MELON|Big juicy fruit|Food
MILK|White drink from cows|Food
MINT|Cool, fresh herb|Food
MUSTARD|Yellow condiment|Food
NECTAR|Sweet fruit drink|Food
NUTMEG|Spice grated on eggnog|Food
OMELET|Folded egg dish|Food
PANCAKE|Flat breakfast cake|Food
PAPAYA|Orange tropical fruit|Food
PAPRIKA|Red spice from peppers|Food
PARSLEY|Garnish herb|Food
PEANUT|Nut that grows underground|Food
PECAN|Nut in a classic pie|Food
PESTO|Basil sauce|Food
PITA|Pocket flatbread|Food
PIZZA|Cheesy pie from Italy|Food
POPCORN|Movie snack that pops|Food
PORRIDGE|Hot oat breakfast|Food
POTATO|Spud|Food
PRETZEL|Twisted salty snack|Food
PRUNE|Dried plum|Food
PUDDING|Creamy dessert|Food
PUMPKIN|Orange autumn squash|Food
RADISH|Peppery red root|Food
RAMEN|Noodle soup|Food
RHUBARB|Tart red stalk for pies|Food
SALSA|Chunky tomato dip|Food
SANDWICH|Filling between bread slices|Food
SAUSAGE|Seasoned meat in a casing|Food
SCONE|Teatime baked treat|Food
SESAME|Seed on a burger bun|Food
SPINACH|Leafy green vegetable|Food
SQUASH|Gourd vegetable|Food
STEAK|Thick cut of beef|Food
STEW|Slow-cooked dish|Food
SUSHI|Japanese rice dish|Food
SYRUP|Sweet sauce for pancakes|Food
TACO|Folded tortilla with filling|Food
TOFU|Bean curd|Food
TORTILLA|Thin flatbread|Food
TRUFFLE|Chocolate candy or prized fungus|Food
TURNIP|White root vegetable|Food
VANILLA|Flavor from an orchid pod|Food
VINEGAR|Sour liquid for dressings|Food
WALNUT|Wrinkled nut|Food
WATERMELON|Big green fruit with red flesh|Food
YOGURT|Tangy cultured dairy|Food
ZUCCHINI|Green summer squash|Food
APRON|Kitchen cover-up|Home
ATTIC|Room under the roof|Home
BALCONY|Platform outside an upper window|Home
BASKET|Woven container|Home
BATHTUB|Place for a long soak|Home
BENCH|Long seat|Home
BLENDER|Appliance for smoothies|Home
BOWL|Dish for cereal|Home
BUCKET|Pail|Home
CABINET|Cupboard with doors|Home
CEILING|Overhead surface of a room|Home
CELLAR|Underground storage room|Home
CLOSET|Place to hang clothes|Home
COUCH|Living room seat for several|Home
CRADLE|Rocking bed for a baby|Home
CURTAIN|Window drape|Home
CUSHION|Soft pad for a chair|Home
DISH|Plate|Home
DRESSER|Chest of drawers|Home
DUVET|Fluffy bed cover|Home
FAUCET|Tap over a sink|Home
FENCE|Yard boundary|Home
FIREPLACE|Hearth in the living room|Home
FLOOR|Surface you walk on|Home
FORK|Utensil with prongs|Home
FREEZER|Very cold storage appliance|Home
FRIDGE|Kitchen cooler, for short|Home
FURNACE|Heater in the basement|Home
GARAGE|Place to park the car|Home
GATE|Door in a fence|Home
GLASS|Drinking vessel|Home
HALLWAY|Corridor in a house|Home
HAMMOCK|Swinging bed between trees|Home
HANGER|It holds a shirt in the closet|Home
JAR|Glass container with a lid|Home
KITCHEN|Room for cooking|Home
KNIFE|Cutting utensil|Home
LADLE|Big soup spoon|Home
LAUNDRY|Clothes to be washed|Home
LOCK|It needs a key|Home
MAILBOX|Box for letters|Home
MATTRESS|Padding on a bed|Home
MICROWAVE|Quick-heating oven|Home
MOP|Floor-cleaning tool|Home
MUG|Cup for cocoa|Home
NAPKIN|Cloth for wiping your mouth|Home
PANTRY|Food cupboard|Home
PATIO|Paved outdoor area|Home
PITCHER|Jug for pouring|Home
PLATE|Flat dish|Home
PORCH|Covered entrance area|Home
POT|Deep cooking vessel|Home
QUILT|Patchwork blanket|Home
RADIATOR|Heater panel|Home
RUG|Small carpet|Home
SAUCER|Small plate under a cup|Home
SHOWER|Spray of water for washing|Home
SOAP|It makes suds|Home
SPATULA|Flipping tool|Home
SPONGE|Soft absorbent cleaner|Home
SPOON|Utensil for soup|Home
STOOL|Seat without a back|Home
STOVE|Cooktop|Home
TEAPOT|Vessel for brewing tea|Home
TOASTER|It browns bread|Home
TRAY|Flat carrying board|Home
VACUUM|Carpet cleaner that sucks up dust|Home
VASE|Container for flowers|Home
WALL|Side of a room|Home
WARDROBE|Tall cupboard for clothes|Home
WHISK|Tool for beating eggs|Home
YARD|Grass around a house|Home
ACID|Sour chemical|Science
ALLOY|Mixture of metals|Science
ASTEROID|Rocky body orbiting the sun|Science
ASTRONAUT|Space traveler|Science
AXIS|Line a planet spins around|Science
BEAKER|Lab glass with a spout|Science
BIOLOGY|Study of living things|Science
BOTANY|Study of plants|Science
CIRCUIT|Path for electricity|Science
CLONE|Exact genetic copy|Science
CHEMISTRY|Study of substances|Science
COPPER|Reddish metal in wires|Science
CRYSTAL|Solid with regular facets|Science
DENSITY|Mass per volume|Science
ECLIPSE|When one sky body blocks another|Science
ELECTRON|Negative particle|Science
ELEMENT|Substance on the periodic table|Science
ENZYME|Protein that speeds reactions|Science
EROSION|Wearing away of land|Science
FORMULA|Chemical recipe like H2O|Science
FRICTION|Force that resists sliding|Science
GAS|State of matter like air|Science
GEOLOGY|Study of rocks|Science
HELIUM|Gas in party balloons|Science
HYDROGEN|Lightest element|Science
INERTIA|Tendency to keep moving or stay still|Science
IRON|Metal that rusts|Science
LAB|Place for experiments, for short|Science
LIQUID|State of matter like water|Science
MASS|Amount of matter|Science
MATTER|Anything that takes up space|Science
MERCURY|Planet closest to the sun|Science
METAL|Shiny conductive material|Science
MICROBE|Tiny living thing|Science
MOLECULE|Group of bonded atoms|Science
MOTION|Movement|Science
NEBULA|Cloud of gas in space|Science
NEUTRON|Particle with no charge|Science
NICKEL|Metal in coins|Science
NUCLEUS|Center of an atom or cell|Science
OPTICS|Science of light|Science
ORGANISM|Living thing|Science
PHYSICS|Science of matter and energy|Science
PLASMA|Fourth state of matter|Science
PROTON|Positive particle|Science
PULSE|Beat you feel at the wrist|Science
QUARTZ|Common crystal mineral|Science
RADAR|System that uses radio echoes|Science
RADIUS|Distance from center to edge|Science
SATELLITE|Object that orbits a planet|Science
SATURN|Ringed planet|Science
SODIUM|Element in table salt|Science
SOLID|State of matter like ice|Science
SPECIES|Kind of living thing|Science
TELESCOPE|Tool for viewing the stars|Science
THEORY|Tested scientific explanation|Science
TIN|Metal in old cans|Science
URANUS|Seventh planet|Science
VACCINE|Shot that trains the immune system|Science
VENUS|Second planet from the sun|Science
VOLT|Unit of electric force|Science
WATT|Unit of power|Science
ZINC|Metal used to coat steel|Science
JUPITER|Largest planet|Science
MARS|Red planet|Science
NEPTUNE|Eighth planet|Science
ATHLETE|Sports competitor|Sports
BADMINTON|Racket sport with a shuttlecock|Sports
BALL|Round thing to throw or kick|Sports
BASEBALL|Sport with bases and a diamond|Sports
BOWLING|Sport of pins and lanes|Sports
CAPTAIN|Team leader|Sports
CHAMPION|Winner of a title|Sports
CLIMBING|Scaling walls or rocks|Sports
COURT|Where tennis is played|Sports
CURLING|Sport of sliding stones on ice|Sports
DART|Small missile thrown at a board|Sports
DEFENSE|Side trying to stop a score|Sports
DRIBBLE|Bounce a ball while moving|Sports
FENCING|Sport of foils and masks|Sports
FINALS|Last round of a tournament|Sports
FOOTBALL|Game with touchdowns|Sports
FOUL|Rule break in a game|Sports
GOALIE|Player guarding the net|Sports
GYM|Place to work out|Sports
HELMET|Protective headgear|Sports
HURDLE|Barrier to jump in a race|Sports
JOCKEY|Rider in a horse race|Sports
JUDO|Martial art of throws|Sports
JUMP|Leap|Sports
KAYAK|Narrow paddle boat|Sports
KICK|Strike with the foot|Sports
LAP|Once around the track|Sports
LEAGUE|Group of teams|Sports
MARATHON|Long-distance run|Sports
MATCH|Game between rivals|Sports
NET|Mesh in tennis or soccer|Sports
OFFSIDE|Soccer position foul|Sports
OLYMPICS|Global games every four years|Sports
PADDLE|Short oar|Sports
PASS|Throw to a teammate|Sports
PITCH|Throw to a batter|Sports
PLAYER|Team member|Sports
POLO|Sport played on horseback|Sports
PUCK|Hockey disk|Sports
RACKET|Strung frame for tennis|Sports
RELAY|Team race with a baton|Sports
RINK|Ice arena|Sports
SAILING|Sport of boats and wind|Sports
SERVE|Start a tennis point|Sports
SKATE|Glide on ice|Sports
SLED|Snow vehicle for sliding|Sports
SNORKEL|Breathing tube for swimmers|Sports
SPRINT|Short fast race|Sports
STADIUM|Big sports arena|Sports
SWIM|Move through water|Sports
TACKLE|Bring down a ball carrier|Sports
TIMEOUT|Break in play|Sports
TOURNAMENT|Series of games to find a winner|Sports
TRACK|Oval for running|Sports
UMPIRE|Baseball official|Sports
VOLLEYBALL|Sport with spikes over a net|Sports
WHISTLE|Referee's signal|Sports
WIN|Come out on top|Sports
WRESTLING|Grappling sport on a mat|Sports
ACCORDION|Squeezebox instrument|Music
ANTHEM|National song|Music
BALLAD|Slow, story-telling song|Music
BASS|Lowest part in music|Music
BEAT|Steady pulse of music|Music
BUGLE|Simple brass horn|Music
CHOIR|Group of singers in a church|Music
CLARINET|Woodwind with a single reed|Music
CONCERT|Live music performance|Music
CYMBAL|Crashing brass plate|Music
DUET|Piece for two|Music
ENCORE|One more song, please|Music
FIDDLE|Violin, informally|Music
GONG|Large hanging disc you strike|Music
HARMONY|Notes that blend together|Music
HYMN|Religious song|Music
JAZZ|Music with swing and improvisation|Music
LULLABY|Song to help a baby sleep|Music
LUTE|Pear-shaped string instrument|Music
MAESTRO|Great conductor|Music
MARCH|Music for parading|Music
MICROPHONE|Device a singer holds|Music
OBOE|Double-reed woodwind|Music
ORCHESTRA|Large group of musicians|Music
ORGAN|Instrument with pipes|Music
PERCUSSION|Drums and their kin|Music
PICCOLO|Small, high flute|Music
QUARTET|Group of four musicians|Music
RAP|Rhythmic spoken music|Music
RECORDER|Simple wooden flute for beginners|Music
REFRAIN|Repeated part of a song|Music
SAXOPHONE|Curved brass woodwind|Music
SCALE|Do, re, mi and so on|Music
SONATA|Classical piece for a soloist|Music
SOPRANO|Highest singing voice|Music
STAGE|Platform for performers|Music
STRING|Part of a guitar you pluck|Music
SYMPHONY|Long orchestral work|Music
TAMBOURINE|Jingly hand drum|Music
TENOR|High male voice|Music
TROMBONE|Brass instrument with a slide|Music
TUBA|Big low brass instrument|Music
TUNE|Melody|Music
UKULELE|Small four-stringed guitar|Music
VIOLA|Slightly larger violin|Music
VOCAL|Of the voice|Music
XYLOPHONE|Instrument with wooden bars|Music
YODEL|Alpine singing style|Music
ARRIVAL|Coming in at a destination|Travel
AIRPLANE|Jet that flies passengers|Travel
BACKPACK|Bag worn on the shoulders|Travel
BICYCLE|Two-wheeler with pedals|Travel
BOAT|Small vessel on water|Travel
BUS|Big vehicle for many riders|Travel
CANOE|Narrow paddled boat|Travel
CAR|Family vehicle|Travel
CARAVAN|Group traveling together|Travel
CUSTOMS|Border check for goods|Travel
DEPARTURE|Leaving on a trip|Travel
EXPEDITION|Journey of exploration|Travel
EXPLORER|Person who discovers new lands|Travel
FERRY|Boat that carries cars across water|Travel
FLIGHT|Trip by plane|Travel
GLOBE|Round world map|Travel
GUIDE|Person who shows visitors around|Travel
HELICOPTER|Aircraft with spinning blades|Travel
HIGHWAY|Major road|Travel
HOSTEL|Budget lodging|Travel
ITINERARY|Travel plan|Travel
JET|Fast airplane|Travel
LANDMARK|Famous site|Travel
LIGHTHOUSE|Tower that guides ships|Travel
LODGE|Country inn|Travel
METRO|Underground railway|Travel
MOTEL|Roadside hotel|Travel
PILOT|Person who flies a plane|Travel
PLATFORM|Where you wait for a train|Travel
POSTCARD|Picture card sent from a trip|Travel
RAILWAY|Train tracks|Travel
RESORT|Vacation destination|Travel
ROUTE|Way from here to there|Travel
RUNWAY|Strip where planes land|Travel
SCOOTER|Small motorbike or kick toy|Travel
SHIP|Large ocean vessel|Travel
SOUVENIR|Keepsake from a trip|Travel
STATION|Train stop|Travel
SUBWAY|Underground train|Travel
TAXI|Cab|Travel
TERMINAL|Building at an airport|Travel
TOUR|Guided trip|Travel
TRAIL|Path through the woods|Travel
TRAM|Streetcar|Travel
TRAVEL|Go from place to place|Travel
TRIP|Journey|Travel
TRUCK|Large vehicle for cargo|Travel
TUNNEL|Passage under a mountain|Travel
VACATION|Holiday away from work|Travel
VISA|Permit to enter a country|Travel
WAGON|Four-wheeled cart|Travel
YACHT|Luxury boat|Travel
AURORA|Glowing lights in polar skies|Weather
BLIZZARD|Snowstorm with strong winds|Weather
BREEZY|A little windy|Weather
CLOUDY|Overcast|Weather
COLD|Chilly|Weather
CYCLONE|Rotating storm|Weather
DROUGHT|Long dry spell|Weather
FLOOD|Overflow of water|Weather
FORECAST|Weather prediction|Weather
FREEZE|Turn to ice|Weather
GALE|Very strong wind|Weather
GUST|Sudden burst of wind|Weather
HAZE|Light mist in the air|Weather
HUMID|Muggy|Weather
HURRICANE|Giant tropical storm|Weather
ICICLE|Hanging spike of ice|Weather
LIGHTNING|Flash in a storm|Weather
MONSOON|Seasonal heavy rains|Weather
PUDDLE|Small pool after rain|Weather
RAINY|Wet and showery|Weather
SLUSH|Melting snow|Weather
SMOG|Polluted haze|Weather
SNOWFLAKE|Unique ice crystal|Weather
SNOWMAN|Frosty figure in the yard|Weather
SUNSHINE|Bright daylight|Weather
SUNRISE|Start of daylight|Weather
SUNSET|End of daylight|Weather
TEMPEST|Violent storm|Weather
THAW|Melt after winter|Weather
TWISTER|Tornado, informally|Weather
UMBRELLA|Rain shield you carry|Weather
WARM|Pleasantly hot|Weather
WEATHER|Conditions outside|Weather
WIND|Moving air|Weather
COSMOS|The universe|Science
LUNAR|Of the moon|Science
ORBITAL|Circling a planet|Science
PLUTO|Dwarf planet beyond Neptune|Science
QUASAR|Very bright distant object|Science
SHUTTLE|Reusable spacecraft|Science
SPACE|Final frontier|Science
UNIVERSE|Everything that exists|Science
ALIEN|Visitor from another world|Science
CRESCENT|Moon shape like a smile|Science
BACK|Rear of the body|Body
BELLY|Tummy|Body
BLOOD|Red fluid in veins|Body
BONE|Part of the skeleton|Body
BROW|Forehead|Body
CHEEK|Side of the face|Body
CHEST|Front of the upper body|Body
EYEBROW|Hair above the eye|Body
FACE|Front of the head|Body
FINGER|One of ten digits|Body
FIST|Closed hand|Body
FOREHEAD|Space above the eyebrows|Body
HAIR|It grows on your head|Body
HEAD|Top of the body|Body
HEEL|Back of the foot|Body
HIP|Joint at the top of the leg|Body
JAW|Lower part of the face|Body
KIDNEY|Bean-shaped organ|Body
LEG|Limb for walking|Body
LIVER|Large organ that filters blood|Body
MOUTH|Opening for eating|Body
NAIL|Hard tip of a finger|Body
NECK|It holds up the head|Body
RIB|Curved chest bone|Body
SKIN|Body's outer layer|Body
SKULL|Bone around the brain|Body
STOMACH|Organ that digests food|Body
TEETH|Chompers|Body
THROAT|Front of the neck|Body
TONGUE|It tastes your food|Body
TOOTH|Single chomper|Body
VEIN|Blood vessel|Body
WAIST|Middle of the body|Body
DOCTOR|Medical professional|Body
NURSE|Hospital caregiver|Body
FEVER|High temperature when sick|Body
COUGH|Sound from a sore throat|Body
SNEEZE|Achoo|Body
VITAMIN|Nutrient in a daily pill|Body
CLINIC|Small medical center|Body
HOSPITAL|Place for treating the sick|Body
BANDAGE|Wound dressing|Body
SLEEP|Nightly rest|Body
EXERCISE|Physical workout|Body
STRETCH|Loosen up muscles|Body
ABBEY|Monastery or convent|General
ABLE|Having the skill to do something|General
ABOARD|On a ship or plane|General
ABOVE|Higher than|General
ABROAD|In a foreign country|General
ABSENT|Not present|General
ABSORB|Soak up|General
ACCENT|Way of pronouncing words|General
ACCEPT|Agree to take|General
ACCIDENT|Unexpected mishap|General
ACHE|Dull, steady pain|General
ACROSS|From one side to the other|General
ACT|Perform on stage|General
ACTION|Something done|General
ACTIVE|Busy and lively|General
ACTOR|Performer in a play|General
ADD|Find the sum|General
ADDRESS|Where you live|General
ADMIRE|Look up to|General
ADOPT|Take in as your own|General
ADULT|Grown-up|General
ADVENTURE|Exciting journey|General
ADVICE|Helpful suggestion|General
AFRAID|Scared|General
AFTER|Following|General
AGAIN|One more time|General
AGENT|Person who acts for another|General
AGREE|Share an opinion|General
AHEAD|In front|General
AIM|Point at a target|General
AISLE|Walkway between rows|General
ALARM|Warning bell|General
ALBUM|Collection of songs or photos|General
ALERT|Watchful|General
ALIKE|Similar|General
ALIVE|Living|General
ALLEY|Narrow back street|General
ALLOW|Permit|General
ALMOST|Nearly|General
ALONE|By yourself|General
ALOUD|Out loud|General
ALPHABET|A to Z|General
ALTAR|Table in a place of worship|General
AMAZE|Astonish|General
AMOUNT|Quantity|General
AMUSE|Entertain|General
ANCIENT|Very old|General
ANGEL|Heavenly being with wings|General
ANGER|Strong annoyance|General
ANGLE|Corner between two lines|General
ANGRY|Mad|General
ANIMAL|Living creature that is not a plant|General
ANNUAL|Yearly|General
ANSWER|Reply|General
ANTLER|Branching horn of a deer|General
ANVIL|Blacksmith's iron block|General
ANY|Whichever|General
APART|Separated|General
APPEAR|Come into view|General
APPLAUD|Clap|General
APPLY|Put on, or ask formally|General
ARCADE|Room full of games|General
ARCH|Curved structure over an opening|General
ARCTIC|Region around the North Pole|General
ARENA|Stadium|General
ARGUE|Disagree loudly|General
ARMOR|Knight's protective suit|General
ARMY|Large group of soldiers|General
AROMA|Pleasant smell|General
AROUND|On every side|General
ARRANGE|Put in order|General
ARRIVE|Get there|General
ARROW|Pointed shaft shot from a bow|General
ARTIST|Painter or sculptor|General
ASK|Pose a question|General
ASLEEP|Sleeping|General
ATLAS|Book of maps|General
ATTACK|Charge at|General
ATTEMPT|Try|General
ATTEND|Be present at|General
AUNT|Parent's sister|General
AUTHOR|Writer of a book|General
AVENUE|Wide street|General
AVERAGE|Typical|General
AVOID|Stay away from|General
AWAKE|Not sleeping|General
AWARD|Prize|General
AWARE|Knowing|General
AWAY|Not here|General
AWFUL|Very bad|General
AWKWARD|Clumsy|General
AXE|Chopping tool with a heavy head|General
BABY|Infant|General
BADGE|Pin worn to show membership|General
BAG|Sack|General
BAKE|Cook in an oven|General
BAKER|Bread maker|General
BALANCE|Steady position|General
BALD|Without hair|General
BALLET|Graceful dance on tiptoe|General
BALLOON|Inflatable party decoration|General
BANK|Place to keep money|General
BANNER|Long flag|General
BARGAIN|Good deal|General
BARN|Farm building|General
BARREL|Wooden cask|General
BASEMENT|Floor below ground|General
BATCH|Group made at one time|General
BATTERY|Power cell|General
BATTLE|Fight between armies|General
BEACON|Signal light|General
BEAD|Small ball on a string|General
BEAK|Bird's bill|General
BEAM|Ray of light|General
BEARD|Hair on a chin|General
BEAUTY|Loveliness|General
BEDROOM|Room for sleeping|General
BEEHIVE|Home of bees|General
BEG|Plead|General
BEGIN|Start|General
BEHIND|At the back of|General
BELIEVE|Think is true|General
BELL|It rings|General
BELOW|Under|General
BELT|Strap around the waist|General
BETWEEN|In the middle of two|General
BEYOND|Farther than|General
BIG|Large|General
BIKE|Bicycle, for short|General
BILL|Invoice, or a bird's beak|General
BIRD|Feathered flyer|General
BIRTHDAY|Day you were born|General
BITE|Chomp|General
BITTER|Sharp, unpleasant taste|General
BLADE|Cutting edge|General
BLAME|Hold responsible|General
BLANK|Empty|General
BLAST|Explosion|General
BLAZE|Big fire|General
BLEND|Mix together|General
BLESS|Ask for divine favor|General
BLIND|Unable to see|General
BLINK|Quick close of the eyes|General
BLOCK|Solid piece, or a city square|General
BLOOM|Flower|General
BLOW|Puff of air|General
BLUSH|Turn red in the face|General
BOARD|Flat plank|General
BODY|Physical form|General
BOIL|Heat until bubbling|General
BOLD|Brave|General
BOLT|Metal fastener, or lightning flash|General
BOND|Strong connection|General
BONUS|Extra reward|General
BOOK|Bound pages to read|General
BOOT|Tall shoe|General
BORDER|Edge or boundary|General
BORROW|Take and give back|General
BOSS|Person in charge|General
BOTTLE|Glass container with a neck|General
BOTTOM|Lowest part|General
BOUNCE|Spring back|General
BOW|Ribbon knot, or bend at the waist|General
BOX|Square container|General
BRAID|Plait of hair|General
BRAKE|It stops a car|General
BRAVE|Courageous|General
BREAK|Snap in two|General
BREATH|Air drawn in|General
BRICK|Block for building walls|General
BRIDE|Woman on her wedding day|General
BRIEF|Short|General
BRIGHT|Shining|General
BRING|Carry here|General
BRISK|Quick and lively|General
BROAD|Wide|General
BRONZE|Third-place medal metal|General
BROTHER|Male sibling|General
BRUSH|Tool with bristles|General
BUBBLE|Round pocket of air|General
BUILD|Construct|General
BULB|Lamp part, or onion-like root|General
BUNDLE|Bunch tied together|General
BURN|Be on fire|General
BURST|Pop open|General
BUTTON|Small fastener on a shirt|General
BUY|Purchase|General
BUZZ|Humming sound|General
CABLE|Thick wire|General
CAGE|Barred enclosure|General
CALENDAR|Chart of days and months|General
CALF|Young cow|General
CALL|Phone someone|General
CALM|Peaceful|General
CAMP|Outdoor site with tents|General
CANAL|Man-made waterway|General
CANNON|Big old gun on wheels|General
CANVAS|Painter's cloth|General
CAP|Brimmed hat|General
CAPE|Cloak, or headland|General
CAPITAL|Seat of government|General
CARD|Playing piece in a deck|General
CARE|Look after|General
CAREFUL|Cautious|General
CARGO|Freight|General
CARNIVAL|Fair with rides|General
CAROL|Holiday song|General
CARRY|Hold and move|General
CART|Wheeled basket|General
CARTOON|Animated show|General
CARVE|Cut into a shape|General
CASE|Container, or a detective's job|General
CASH|Money in hand|General
CATCH|Grab out of the air|General
CAUSE|Reason|General
CAVERN|Large cave|General
CELEBRATE|Throw a party|General
CENT|Penny|General
CENTER|Middle|General
CENTURY|Hundred years|General
CHAIN|Linked rings|General
CHALLENGE|Test of ability|General
CHANCE|Possibility|General
CHANGE|Make different|General
CHANNEL|TV station|General
CHAPTER|Section of a book|General
CHARM|Appeal, or a lucky trinket|General
CHART|Graph|General
CHASE|Run after|General
CHAT|Friendly talk|General
CHEAP|Low in price|General
CHECK|Look over|General
CHEER|Shout of joy|General
CHEF|Head cook|General
CHEW|Grind with the teeth|General
CHICK|Baby bird|General
CHIEF|Leader|General
CHILD|Kid|General
CHIMNEY|Smoke outlet on a roof|General
CHIP|Small piece broken off|General
CHOICE|Option|General
CHOOSE|Pick|General
CHOP|Cut with a blade|General
CHORE|Household task|General
CHUCKLE|Quiet laugh|General
CHUNK|Thick piece|General
CHURCH|Place of Christian worship|General
CIRCLE|Round shape|General
CIRCUS|Show with acrobats and clowns|General
CITIZEN|Member of a nation|General
CITY|Large town|General
CLAP|Applaud|General
CLASS|Group of students|General
CLAW|Sharp curved nail|General
CLAY|Earth for pottery|General
CLEAN|Free of dirt|General
CLEAR|See-through|General
CLERK|Office worker|General
CLEVER|Smart|General
CLIMB|Go up|General
CLOAK|Loose cape|General
CLOSE|Shut|General
CLOTH|Fabric|General
CLOWN|Circus joker|General
CLUB|Group with a shared interest|General
CLUE|Hint|General
COAL|Black fuel|General
COAT|Outer jacket|General
CODE|Secret system of symbols|General
COIN|Metal money|General
COLLAR|Neckband of a shirt|General
COLLECT|Gather|General
COLOR|Red, blue or green|General
COLUMN|Pillar|General
COMB|Hair tool with teeth|General
COMEDY|Funny show|General
COMFORT|Ease|General
COMIC|Funny|General
COMMON|Ordinary|General
COMPANY|Business|General
COMPARE|Look at side by side|General
CONTEST|Competition|General
COOK|Prepare food|General
COOL|Slightly cold|General
COPY|Duplicate|General
CORD|String or rope|General
CORNER|Where two walls meet|General
COST|Price|General
COSTUME|Outfit for a party or play|General
COTTAGE|Small country house|General
COTTON|Soft plant fiber|General
COUNT|Say numbers in order|General
COUNTRY|Nation|General
COUPLE|Pair|General
COURAGE|Bravery|General
COUSIN|Child of your aunt or uncle|General
COVER|Lid|General
CRACK|Small split|General
CRAFT|Skill with the hands|General
CRASH|Collision|General
CRAWL|Move on hands and knees|General
CRAZY|Wild|General
CREATE|Make|General
CREW|Ship's team|General
CRIB|Baby's bed|General
CROWD|Large group of people|General
CROWN|Royal headwear|General
CRUMB|Tiny bit of bread|General
CRUNCH|Crisp chewing sound|General
CRUST|Outer layer of bread|General
CRY|Shed tears|General
CUBE|Six-sided shape|General
CURIOUS|Eager to know|General
CURL|Ringlet|General
CURVE|Bend|General
CUSTOM|Tradition|General
CUT|Slice|General
CUTE|Adorable|General
DAD|Father|General
DAILY|Every day|General
DAMP|Slightly wet|General
DANCE|Move to music|General
DANGER|Risk|General
DARE|Challenge someone|General
DARK|Without light|General
DASH|Quick run|General
DAWN|First light of day|General
DAY|Twenty-four hours|General
DEAL|Agreement|General
DEAR|Loved|General
DEBATE|Formal argument|General
DECADE|Ten years|General
DECIDE|Make up your mind|General
DECK|Ship's floor, or set of cards|General
DEEP|Far down|General
DELAY|Hold up|General
DELIGHT|Great joy|General
DELIVER|Bring to a door|General
DEMAND|Insist on|General
DENTIST|Tooth doctor|General
DEPTH|How deep|General
DESIGN|Plan or pattern|General
DESIRE|Strong wish|General
DESSERT|Sweet course|General
DETAIL|Small part|General
DETECTIVE|Person who solves mysteries|General
DIAMOND|Precious sparkling gem|General
DIARY|Daily journal|General
DICE|Cubes with dots|General
DIET|What you eat|General
DIG|Use a shovel|General
DIME|Ten-cent coin|General
DINNER|Evening meal|General
DIRECT|Straight|General
DIRT|Soil|General
DISCOVER|Find for the first time|General
DISTANT|Far away|General
DIVE|Plunge into water|General
DIVIDE|Split up|General
DIZZY|Spinning in the head|General
DOCK|Pier|General
DOLL|Toy figure|General
DOLLAR|Hundred cents|General
DOME|Rounded roof|General
DONATE|Give to charity|General
DOT|Small spot|General
DOUBLE|Twice as much|General
DOUGH|Bread mixture before baking|General
DOWN|Toward the bottom|General
DOZEN|Twelve|General
DRAFT|First version|General
DRAG|Pull along|General
DRAIN|Pipe for water to run away|General
DRAMA|Play, or a fuss|General
DRAW|Sketch|General
DRESS|One-piece outfit|General
DRIFT|Float along|General
DRILL|Tool that bores holes|General
DRINK|Swallow liquid|General
DRIP|Fall in drops|General
DRIVE|Steer a car|General
DROP|Let fall|General
DRY|Not wet|General
DULL|Boring|General
DUST|Fine dry powder|General
DUTY|Obligation|General
DWARF|Very small|General
EAGER|Keen|General
EARLY|Before the usual time|General
EARN|Get paid for work|General
EASEL|Artist's stand|General
EAST|Where the sun rises|General
EASY|Not hard|General
EAT|Have a meal|General
EDGE|Border|General
EDIT|Revise a text|General
EIGHT|Number of legs on a spider|General
ELDER|Older person|General
ELECT|Choose by vote|General
ELEVEN|One more than ten|General
ELF|Small magical helper|General
EMBER|Glowing coal|General
EMPIRE|Lands ruled by an emperor|General
EMPTY|Containing nothing|General
ENEMY|Foe|General
ENGINE|Motor|General
ENJOY|Take pleasure in|General
ENORMOUS|Huge|General
ENOUGH|As much as needed|General
ENTER|Go in|General
ENTRY|Way in|General
ENVELOPE|Paper holder for a letter|General
EQUAL|The same amount|General
ERASE|Rub out|General
ERRAND|Short trip to do a task|General
ERROR|Mistake|General
ESCAPE|Get away|General
EVENT|Happening|General
EVER|At any time|General
EVERY|Each|General
EXACT|Precise|General
EXAMPLE|Sample|General
EXCITE|Thrill|General
EXCUSE|Reason given|General
EXHIBIT|Display|General
EXIT|Way out|General
EXPERT|Specialist|General
EXPLAIN|Make clear|General
EXTRA|More than needed|General
FABLE|Story with a moral|General
FABRIC|Cloth|General
FACT|Something true|General
FACTORY|Building where things are made|General
FADE|Lose color|General
FAIL|Not succeed|General
FAINT|Weak, or pass out|General
FAIR|Just, or a carnival|General
FAIRY|Tiny magical being|General
FAITH|Trust|General
FALL|Drop down, or autumn|General
FAME|Being well known|General
FAMILY|Parents and children|General
FAMOUS|Well known|General
FAN|Admirer, or cooling device|General
FANCY|Elaborate|General
FAR|Distant|General
FARM|Place to raise crops|General
FARMER|Person who grows crops|General
FAST|Quick|General
FAVOR|Kind act|General
FEAST|Big meal|General
FEATHER|Bird's plume|General
FEE|Charge|General
FEED|Give food to|General
FEEL|Touch|General
FESTIVAL|Celebration|General
FETCH|Go and get|General
FEW|Not many|General
FIBER|Thread|General
FIERCE|Wild and strong|General
FIFTY|Half a hundred|General
FIGHT|Battle|General
FIGURE|Shape, or number|General
FILE|Folder|General
FILL|Make full|General
FILM|Movie|General
FINAL|Last|General
FIND|Discover|General
FINE|Okay, or a penalty|General
FINISH|End|General
FIRE|Flames|General
FIRM|Solid|General
FIRST|Number one|General
FISH|Swimmer with fins|General
FIT|Healthy|General
FIVE|Number of fingers on a hand|General
FIX|Repair|General
FLAG|National banner|General
FLAME|Tongue of fire|General
FLASH|Sudden light|General
FLAT|Level|General
FLAVOR|Taste|General
FLEET|Group of ships|General
FLIP|Turn over|General
FLOAT|Stay on top of water|General
FLOCK|Group of sheep|General
FLOUR|Ground wheat|General
FLOW|Move like water|General
FLY|Soar|General
FOAM|Froth|General
FOCUS|Concentrate|General
FOLD|Bend over|General
FOLK|People|General
FOLLOW|Go after|General
FOOD|Something to eat|General
FOOL|Silly person|General
FORCE|Push|General
FORGET|Not remember|General
FORM|Shape|General
FORT|Stronghold|General
FORTUNE|Luck, or wealth|General
FORTY|Four tens|General
FORWARD|Ahead|General
FOUNTAIN|Water feature|General
FOUR|Number of seasons|General
FRAME|Border for a picture|General
FREE|Costing nothing|General
FRESH|Newly made|General
FRIEND|Pal|General
FRIGHT|Sudden fear|General
FROWN|Unhappy look|General
FROZEN|Turned to ice|General
FRUIT|Apple or pear|General
FUEL|Gas for a car|General
FULL|Complete|General
FUN|Enjoyment|General
FUNNY|Making you laugh|General
FUR|Animal hair|General
FUTURE|Time to come|General
GADGET|Handy device|General
GAIN|Get more of|General
GALLERY|Art room|General
GAME|Play activity|General
GAP|Opening|General
GATHER|Collect|General
GEAR|Toothed wheel|General
GEM|Jewel|General
GENIE|Lamp spirit who grants wishes|General
GENTLE|Mild and kind|General
GHOST|Spooky spirit|General
GIANT|Huge being|General
GIFT|Present|General
GIGGLE|Silly laugh|General
GLAD|Happy|General
GLANCE|Quick look|General
GLEAM|Shine|General
GLIDE|Move smoothly|General
GLOW|Soft light|General
GLOVE|Hand covering|General
GOLD|Precious yellow metal|General
GOOD|Fine|General
GOWN|Long formal dress|General
GRAB|Snatch|General
GRACE|Elegance|General
GRAIN|Seed of wheat|General
GRAND|Impressive|General
GRANT|Give|General
GRAPH|Chart|General
GRASP|Hold firmly|General
GRATEFUL|Thankful|General
GRAVEL|Small stones|General
GREAT|Excellent|General
GREEDY|Wanting too much|General
GREET|Say hello|General
GRIN|Big smile|General
GRIP|Firm hold|General
GROUND|Earth's surface|General
GROUP|Collection|General
GROW|Get bigger|General
GROWL|Low angry sound|General
GUARD|Protector|General
GUESS|Estimate|General
GUEST|Visitor|General
GUM|Chewy sweet|General
HABIT|Regular practice|General
HALF|One of two equal parts|General
HALL|Corridor|General
HAMMER|Tool for nails|General
HANDLE|Grip|General
HANG|Suspend|General
HAPPEN|Occur|General
HAPPY|Joyful|General
HARD|Solid, or difficult|General
HARVEST|Crop gathering|General
HAT|Head covering|General
HATCH|Break out of an egg|General
HAUNT|Visit as a ghost|General
HAY|Dried grass|General
HAZARD|Danger|General
HEAL|Get better|General
HEAP|Pile|General
HEAR|Listen|General
HEAVY|Weighty|General
HEDGE|Row of bushes|General
HEIGHT|How tall|General
HELLO|Greeting|General
HELP|Assist|General
HERB|Plant used in cooking|General
HERD|Group of cattle|General
HERO|Brave person|General
HIDE|Conceal|General
HIGH|Tall|General
HIKE|Long walk|General
HINT|Clue|General
HISTORY|Study of the past|General
HIVE|Bee home|General
HOBBY|Pastime|General
HOLD|Grip|General
HOLE|Opening|General
HOLIDAY|Day off|General
HOLLOW|Empty inside|General
HOME|Where you live|General
HONEST|Truthful|General
HONOR|Respect|General
HOOK|Curved holder|General
HOPE|Wish|General
HORIZON|Where sky meets land|General
HORN|Animal's spike, or a car's honker|General
HOST|Party giver|General
HOT|Very warm|General
HOUR|Sixty minutes|General
HUG|Embrace|General
HUGE|Enormous|General
HUMAN|Person|General
HUMBLE|Modest|General
HUMOR|Comedy|General
HUNDRED|Ten tens|General
HUNGRY|Wanting food|General
HUNT|Search|General
HURRY|Rush|General
HUSH|Quiet|General
HUT|Small shelter|General
ICY|Very cold|General
IDLE|Not working|General
IGLOO|Snow house|General
ILL|Sick|General
IMAGE|Picture|General
INCH|Small measure of length|General
INDEX|List at the back of a book|General
INN|Small hotel|General
INSECT|Six-legged creature|General
INSIDE|Within|General
INVENT|Create something new|General
INVITE|Ask to come|General
ITEM|Single thing|General
JACKET|Short coat|General
JAIL|Prison|General
JEANS|Denim pants|General
JEWEL|Gem|General
JIGSAW|Puzzle of interlocking pieces|General
JOB|Work|General
JOIN|Connect|General
JOKE|Funny story|General
JOLLY|Cheerful|General
JOURNAL|Diary|General
JOY|Happiness|General
JUDGE|Court official|General
JUG|Pitcher|General
JUGGLE|Keep several balls in the air|General
JUMBO|Very large|General
JUNIOR|Younger|General
JUNK|Trash|General
JURY|Panel in a trial|General
JUST|Fair|General
KEEN|Eager|General
KEEP|Hold on to|General
KERNEL|Seed of corn|General
KID|Child|General
KIND|Nice|General
KING|Male ruler|General
KINGDOM|Land ruled by a king|General
KISS|Peck|General
KIT|Set of tools|General
KNOB|Round handle|General
KNOCK|Rap on a door|General
KNOT|Tied loop|General
KNOW|Understand|General
LABEL|Tag|General
LACE|Delicate fabric, or a shoe string|General
LADY|Woman|General
LAND|Ground|General
LANE|Narrow road|General
LANGUAGE|Words of a people|General
LARGE|Big|General
LAST|Final|General
LATE|Not on time|General
LAUNCH|Send off|General
LAW|Rule|General
LAWN|Grass yard|General
LAYER|Level|General
LAZY|Not wanting to work|General
LEAD|Guide|General
LEADER|Person in charge|General
LEAP|Jump|General
LEARN|Study|General
LEATHER|Animal hide material|General
LEAVE|Go away|General
LEFT|Opposite of right|General
LEGEND|Old story|General
LEND|Loan|General
LETTER|Character, or mail|General
LEVEL|Flat, or stage of a game|General
LID|Cover|General
LIFT|Raise|General
LIMB|Arm or leg|General
LIMIT|Boundary|General
LINE|Long thin mark|General
LINK|Connection|General
LIST|Series of items|General
LISTEN|Hear|General
LITTLE|Small|General
LOAD|Burden|General
LOAF|Bread unit|General
LOCAL|Nearby|General
LOCKER|Storage box at school|General
LOG|Cut tree trunk|General
LONELY|Alone and sad|General
LONG|Lengthy|General
LOOK|See|General
LOOP|Circle of rope|General
LOOSE|Not tight|General
LOSE|Misplace|General
LOUD|Noisy|General
LOVE|Adore|General
LOW|Not high|General
LUCK|Fortune|General
LUCKY|Fortunate|General
LUMP|Bump|General
LUNCH|Midday meal|General
MACHINE|Device with moving parts|General
MAGIC|Wizardry|General
MAIL|Letters and packages|General
MAIN|Most important|General
MAKE|Create|General
MALL|Shopping center|General
MAMMAL|Warm-blooded animal with fur|General
MANNER|Way of doing|General
MANSION|Large fancy house|General
MANY|Lots|General
MARBLE|Glass ball, or polished stone|General
MARK|Spot|General
MARKET|Place to buy food|General
MASK|Face covering|General
MAYOR|Head of a city|General
MAZE|Puzzle of paths|General
MEAL|Breakfast, lunch or dinner|General
MEASURE|Find the size of|General
MEET|Get together|General
MELT|Turn to liquid|General
MEMORY|Something remembered|General
MENU|List of dishes|General
MERRY|Jolly|General
MESS|Untidy state|General
MESSAGE|Note|General
METER|Measure of length|General
MIDDLE|Center|General
MIDNIGHT|Twelve at night|General
MIGHTY|Powerful|General
MILD|Gentle|General
MILE|Distance unit|General
MILL|Grinding building|General
MIND|Brain|General
MINUTE|Sixty seconds|General
MIRACLE|Amazing event|General
MISSION|Important task|General
MITTEN|Glove without fingers|General
MIX|Blend|General
MODEL|Small copy|General
MOMENT|Instant|General
MONEY|Cash|General
MONSTER|Scary creature|General
MONTH|About four weeks|General
MOOD|Feeling|General
MOSAIC|Picture made of tiles|General
MOTOR|Engine|General
MOUNT|Climb onto|General
MOVE|Change place|General
MOVIE|Film|General
MUSEUM|Place for exhibits|General
MYSTERY|Puzzle|General
NAME|What you are called|General
NARROW|Thin|General
NATION|Country|General
NATURE|The natural world|General
NAVY|Sea force, or dark blue|General
NEAR|Close|General
NEAT|Tidy|General
NEED|Require|General
NEEDLE|Sewing tool|General
NEIGHBOR|Person next door|General
NEPHEW|Son of a sibling|General
NERVE|Courage|General
NEW|Fresh|General
NEWS|Latest reports|General
NICE|Pleasant|General
NIECE|Daughter of a sibling|General
NINE|Three times three|General
NOBLE|Of high rank|General
NOISE|Sound|General
NOON|Midday|General
NORTH|Up on a map|General
NOVEL|Long story|General
NUMBER|Digit|General
NUT|Hard-shelled seed|General
OATH|Promise|General
OBEY|Follow orders|General
OBJECT|Thing|General
OFFER|Propose|General
OFFICE|Workplace|General
OFTEN|Many times|General
OIL|Slippery liquid|General
OLD|Not new|General
ONLY|Just|General
ORCHARD|Fruit tree farm|General
ORDER|Command|General
OTHER|Different|General
OUNCE|Small weight|General
OUTDOOR|Outside|General
OVAL|Egg shape|General
OVER|Above|General
OWE|Need to pay back|General
OWN|Possess|General
PACE|Speed|General
PACK|Fill a bag|General
PAGE|Leaf of a book|General
PAIR|Two of a kind|General
PALACE|Royal home|General
PANEL|Flat section|General
PANIC|Sudden fear|General
PARADE|Street procession|General
PARCEL|Package|General
PARENT|Mother or father|General
PARK|Green public space|General
PART|Piece|General
PARTY|Celebration|General
PAST|Before now|General
PASTE|Glue|General
PATCH|Fabric fix|General
PATH|Walkway|General
PATIENT|Calm and waiting|General
PATTERN|Design|General
PAUSE|Brief stop|General
PAW|Animal's foot|General
PAY|Give money|General
PEACE|Calm|General
PEARL|Gem from an oyster|General
PEDAL|Bike foot lever|General
PEEL|Skin of fruit|General
PEN|Ink writer|General
PENNY|One cent|General
PEOPLE|Persons|General
PERFECT|Flawless|General
PERFUME|Pleasant scent|General
PERIOD|Full stop|General
PERSON|Human|General
PET|Animal companion|General
PHOTO|Picture|General
PICK|Choose|General
PICNIC|Meal outdoors|General
PICTURE|Image|General
PIECE|Part|General
PILE|Heap|General
PIN|Sharp fastener|General
PINT|Half a quart|General
PIPE|Tube|General
PLACE|Spot|General
PLAIN|Simple|General
PLAN|Scheme|General
PLANE|Aircraft|General
PLANT|Green growing thing|General
PLAY|Have fun|General
PLEASE|Polite word|General
PLENTY|A lot|General
PLOT|Story line|General
POCKET|Pouch in clothing|General
POEM|Verse|General
POET|Verse writer|General
POINT|Sharp end|General
POLE|Long rod|General
POLICE|Law officers|General
POLITE|Well-mannered|General
POOL|Swimming spot|General
POOR|Without money|General
PORT|Harbor|General
POSE|Position for a photo|General
POSTER|Wall picture|General
POUCH|Small bag|General
POUND|Unit of weight|General
POWDER|Fine dust|General
POWER|Strength|General
PRACTICE|Repeat to improve|General
PRAISE|Compliment|General
PRESENT|Gift|General
PRESS|Push down|General
PRETTY|Lovely|General
PRICE|Cost|General
PRIDE|Self-respect|General
PRINCE|King's son|General
PRINCESS|King's daughter|General
PRINT|Type on paper|General
PRIZE|Award|General
PROBLEM|Trouble|General
PROMISE|Pledge|General
PROOF|Evidence|General
PROUD|Pleased with yourself|General
PUBLIC|Open to all|General
PULL|Tug|General
PUMP|Device that moves fluid|General
PUNCH|Hit with a fist|General
PUPIL|Student|General
PUPPET|Toy moved by strings|General
PURE|Clean|General
PURSE|Handbag|General
PUSH|Shove|General
QUACK|Duck's sound|General
QUART|Two pints|General
QUARTER|One fourth|General
QUEEN|Female ruler|General
QUEST|Search|General
QUESTION|Something asked|General
QUICK|Fast|General
QUIET|Silent|General
RACK|Shelf frame|General
RADIO|Device for broadcasts|General
RAFT|Flat boat|General
RAG|Old cloth|General
RAIL|Bar on a fence|General
RAISE|Lift|General
RANCH|Cattle farm|General
RANGE|Variety|General
RAPID|Fast|General
RARE|Uncommon|General
RATE|Speed|General
RAW|Uncooked|General
RAY|Beam|General
REACH|Stretch out|General
READ|Look at words|General
READY|Prepared|General
REAL|Genuine|General
REASON|Cause|General
RECIPE|Cooking instructions|General
RECORD|Best ever|General
REMEMBER|Recall|General
RENT|Pay to use|General
REPAIR|Fix|General
REPEAT|Do again|General
REPLY|Answer|General
REPORT|Account|General
REST|Relax|General
RESULT|Outcome|General
RETURN|Come back|General
REWARD|Prize for effort|General
RHYME|Words that sound alike|General
RIBBON|Decorative strip|General
RICH|Wealthy|General
RIDE|Travel on|General
RIGHT|Correct|General
RING|Circle, or jewelry|General
RINSE|Wash lightly|General
RIPE|Ready to eat|General
RISE|Go up|General
RISK|Danger|General
RIVAL|Competitor|General
ROAR|Lion's sound|General
ROAST|Cook in an oven|General
ROBE|Long loose garment|General
ROLL|Turn over and over|General
ROOM|Space in a house|General
ROPE|Thick cord|General
ROUGH|Not smooth|General
ROUND|Circular|General
ROW|Line|General
ROYAL|Of a king or queen|General
RUB|Massage|General
RUBY|Red gem|General
RULE|Law|General
RUN|Move fast|General
RUSH|Hurry|General
SACK|Bag|General
SAD|Unhappy|General
SADDLE|Seat on a horse|General
SAFE|Secure|General
SAIL|Boat's cloth|General
SALE|Discount event|General
SAME|Identical|General
SAMPLE|Small portion|General
SATIN|Smooth shiny fabric|General
SAUCE|Liquid topping|General
SAVE|Rescue|General
SAW|Cutting tool with teeth|General
SCARF|Neck warmer|General
SCARY|Frightening|General
SCENE|View|General
SCENT|Smell|General
SCHOOL|Place of learning|General
SCOUT|Explorer|General
SCREEN|Display|General
SCROLL|Rolled paper|General
SEARCH|Look for|General
SEASON|Spring or fall|General
SEAT|Chair|General
SECOND|After first|General
SECRET|Hidden thing|General
SELL|Trade for money|General
SEND|Mail|General
SENSE|Feeling like touch or smell|General
SEVEN|Days in a week|General
SHADE|Shadow|General
SHAKE|Move back and forth|General
SHAPE|Form|General
SHARE|Divide with others|General
SHARP|Pointed|General
SHELL|Hard outer case|General
SHELTER|Protection|General
SHIELD|Protective plate|General
SHINE|Glow|General
SHIRT|Top with buttons|General
SHOE|Foot covering|General
SHOP|Store|General
SHORT|Not tall|General
SHOUT|Yell|General
SHOVEL|Digging tool|General
SHOW|Display|General
SHY|Timid|General
SIGN|Notice|General
SILENT|Quiet|General
SILK|Smooth fabric from worms|General
SILLY|Foolish|General
SIMPLE|Easy|General
SING|Make music with your voice|General
SINGLE|One|General
SISTER|Female sibling|General
SIT|Take a seat|General
SIX|Half a dozen|General
SIZE|How big|General
SKI|Glide on snow|General
SKILL|Ability|General
SKIP|Hop along|General
SKIRT|Lower garment|General
SLEEVE|Arm of a shirt|General
SLICE|Thin piece|General
SLIDE|Playground chute|General
SLIM|Thin|General
SLOW|Not fast|General
SMALL|Little|General
SMART|Clever|General
SMELL|Scent|General
SMOKE|Fire's cloud|General
SMOOTH|Not rough|General
SNACK|Light bite|General
SNAKE|Legless reptile|General
SNAP|Break with a crack|General
SOCK|Foot warmer|General
SOFT|Not hard|General
SOLDIER|Army member|General
SOLVE|Figure out|General
SOUND|Noise|General
SOUR|Tart|General
SOUTH|Down on a map|General
SPARK|Tiny flash|General
SPEAK|Talk|General
SPEED|Velocity|General
SPELL|Magic words|General
SPICE|Seasoning|General
SPIN|Twirl|General
SPLASH|Scatter water|General
SPORT|Game|General
SPOT|Dot|General
SPRAY|Mist|General
SQUARE|Four equal sides|General
STACK|Pile|General
STAFF|Workers|General
STAIR|Step|General
STAMP|Postage sticker|General
STAND|Be upright|General
START|Begin|General
STATE|Condition|General
STEAM|Water vapor|General
STEEL|Strong metal|General
STEP|Stair|General
STICK|Twig|General
STOP|Halt|General
STORE|Shop|General
STORY|Tale|General
STRAW|Drinking tube|General
STREET|Road|General
STRONG|Powerful|General
STUDY|Learn|General
STYLE|Fashion|General
SUIT|Formal outfit|General
SUPPER|Evening meal|General
SURE|Certain|General
SURPRISE|Unexpected event|General
SWEET|Sugary|General
SWIFT|Fast|General
SWING|Playground seat|General
SWITCH|On-off control|General
SWORD|Long blade|General
SYMBOL|Sign|General
TABLET|Flat touchscreen device|General
TAILOR|Person who alters suits|General
TALENT|Natural gift or skill|General
TANGLE|Knot of string or hair|General
TARGET|Bullseye aim|General
TASSEL|Hanging fringe on a cap|General
TEACUP|Small cup for a hot brew|General
TEMPLE|Place of worship|General
TENANT|Renter of a flat|General
TENDER|Soft and gentle|General
TERROR|Extreme fear|General
THANKS|Words of gratitude|General
THIRST|Need for a drink|General
THREAD|Fine strand for sewing|General
THRONE|Royal seat|General
TIMBER|Wood for building|General
TINSEL|Sparkly holiday garland|General
TISSUE|Soft paper for a sneeze|General
TOFFEE|Chewy brown candy|General
TOWARD|In the direction of|General
TREATY|Agreement between nations|General
TRICKY|Hard to handle|General
TWELVE|A dozen|General
TWENTY|Score, numerically|General
TABLA|Pair of Indian hand drums|General
TACIT|Implied without words|General
TAFFY|Pulled seaside sweet|General
TALON|Raptor's claw|General
TANGO|Dramatic Argentine dance|General
TAPIR|Snouted forest mammal|General
TARDY|Late to class|General
TASTE|Sense of flavour|General
TAUNT|Mocking jab|General
TEACH|Instruct a class|General
TEASE|Playfully mock|General
TENTH|One part of ten|General
THEFT|Act of stealing|General
THEME|Central idea|General
THICK|Not thin|General
THIEF|One who steals|General
THING|Object of any kind|General
THINK|Use your mind|General
THREE|Number of a trio|General
THROW|Toss|General
TIARA|Jeweled headband|General
TIDAL|Of the sea's rise and fall|General
TIMID|Shy and easily scared|General
TIPSY|Slightly unsteady|General
TITLE|Name of a book|General
TODAY|This very day|General
TOKEN|Small symbolic coin|General
TONIC|Fizzy mixer|General
TOPAZ|Golden gemstone|General
TORCH|Handheld flame or flashlight|General
TOTAL|Sum of everything|General
TOUCH|Feel with fingers|General
TOUGH|Hard to break|General
TOWER|Tall narrow building|General
TOXIC|Poisonous|General
TRACE|Faint sign left behind|General
TRADE|Swap goods|General
TRAIT|Personal quality|General
TRAMP|Walk heavily|General
TRASH|Rubbish|General
TREAT|Special snack|General
TREND|Popular direction|General
TRIAL|Court case or test|General
TRIBE|Group sharing ancestry|General
TRICK|Clever stunt|General
TRULY|Sincerely|General
TRUNK|Elephant's nose or tree base|General
TRUST|Firm belief in someone|General
TRUTH|What is really so|General
TUTOR|Private teacher|General
TWEED|Rough woolen fabric|General
TWICE|Two times|General
TWIST|Turn around|General
TABS|Browser page markers|General
TACK|Small pin|General
TAIL|Wagging rear part|General
TALE|Story|General
TALK|Speak|General
TALL|High in stature|General
TAME|Not wild|General
TANK|Water container or armored vehicle|General
TAPE|Sticky strip|General
TASK|Job to do|General
TEAR|Drop from the eye|General
TELL|Say to someone|General
TERM|School period|General
TEST|Exam|General
TEXT|Written words|General
TICK|Clock sound|General
TIDY|Neat|General
TILE|Floor square|General
TIME|What a clock shows|General
TINY|Very small|General
TIRE|Become weary|General
TOLD|Said, past tense|General
TOMB|Burial chamber|General
TONE|Quality of a sound|General
TOOL|Hammer or wrench|General
TORN|Ripped|General
TOSS|Flip a coin|General
TOWN|Small city|General
TRIM|Cut a little|General
TRIO|Group of three|General
TRUE|Not false|General
TUBE|Hollow cylinder|General
TURN|Rotate|General
TWIN|One of a matching pair|General
TYPE|Kind or sort|General
TAB|Bill at a bar|General
TAN|Sun-browned color|General
TAP|Faucet|General
TAR|Black road goo|General
TIE|Neckwear|General
TIP|Pointy end|General
TON|Very heavy weight|General
TOY|Plaything|General
TUB|Bath|General
TUG|Pull hard|General
TWO|Pair count|General
UNCLE|Parent's brother|General
UNDER|Below|General
UNION|Joining together|General
UNITY|Oneness|General
UNTIL|Up to the time of|General
UPPER|Higher|General
UPSET|Unhappy and bothered|General
URBAN|Of the city|General
USAGE|Way something is used|General
USUAL|Normal|General
UTTER|Say aloud|General
UNIT|Single measure|General
UPON|On top of|General
URGE|Strong desire|General
USED|Secondhand|General
UGLY|Not pretty|General
UNDO|Reverse an action|General
UNLOCK|Open with a key|General
UNPACK|Empty a suitcase|General
UNREST|Disturbance|General
UNTIE|Loosen a knot|General
UPDATE|Bring up to date|General
UPHILL|Rising slope|General
UPKEEP|Maintenance|General
UPROAR|Noisy outcry|General
UPWARD|Toward the sky|General
USEFUL|Handy|General
UNIQUE|One of a kind|General
URN|Large vase|General
VACANT|Empty|General
VALUE|Worth|General
VALVE|Flow controller|General
VAPOR|Mist or steam|General
VAULT|Bank safe room|General
VELVET|Soft plush fabric|General
VENDOR|Seller at a stall|General
VERSE|Lines of a poem|General
VESSEL|Ship or container|General
VIDEO|Recorded moving images|General
VIEW|Scene from a window|General
VIGOR|Energy|General
VILLA|Country house|General
VINYL|Record material|General
VIRTUE|Good moral quality|General
VISION|Sight|General
VISIT|Go to see|General
VISOR|Cap brim|General
VITAL|Essential|General
VIVID|Bright and clear|General
VOICE|Sound you speak with|General
VOLUME|Loudness or a book|General
VOTE|Cast a ballot|General
VOWEL|A, E, I, O or U|General
VAST|Huge|General
VEIL|Thin face covering|General
VERB|Action word|General
VERY|Extremely|General
VEST|Sleeveless top|General
VETO|Reject officially|General
VOID|Empty space|General
VAN|Delivery vehicle|General
VAT|Big tank|General
VET|Animal doctor|General
VIA|By way of|General
VOW|Solemn promise|General
WAITER|Restaurant server|General
WALLET|Holder for cash|General
WANDER|Roam|General
WARMTH|Gentle heat|General
WARNING|Caution notice|General
WEALTH|Riches|General
WEAPON|Arm for fighting|General
WEEKEND|Saturday and Sunday|General
WEIGHT|Heaviness|General
WHEEL|Round part of a car|General
WIDOW|Woman whose husband died|General
WIDTH|Side-to-side measure|General
WINNER|Champion|General
WISDOM|Deep knowledge|General
WONDER|Feel amazed|General
WOODEN|Made of timber|General
WORKER|Laborer|General
WORTHY|Deserving|General
WRITER|Author|General
WAGE|Pay for work|General
WAIT|Stay until later|General
WAKE|Stop sleeping|General
WALK|Go on foot|General
WAND|Magic stick|General
WANT|Desire|General
WARN|Caution|General
WASH|Clean with water|General
WATCH|Wrist timepiece|General
WEAK|Not strong|General
WEAR|Have on as clothing|General
WEEK|Seven days|General
WELL|Water source or healthy|General
WEST|Sunset direction|General
WHEAT|Bread grain|General
WHIP|Cracking lash|General
WHITE|Color of snow|General
WHOLE|Entire|General
WIDE|Broad|General
WIFE|Married woman|General
WILD|Untamed|General
WILL|Determination|General
WING|Bird's flapper|General
WINK|Close one eye|General
WIPE|Clean with a cloth|General
WIRE|Metal thread|General
WISE|Very smart|General
WISH|Hope for|General
WITCH|Broom-riding spell caster|General
WOMAN|Adult female|General
WOOD|Tree material|General
WOOL|Sheep fleece|General
WORD|Unit of language|General
WORK|Job|General
WORLD|The Earth|General
WORRY|Feel anxious|General
WORTH|Value|General
WRAP|Cover with paper|General
WRITE|Put words on paper|General
WRONG|Not right|General
WAG|Shake a tail|General
WAR|Armed conflict|General
WAX|Candle material|General
WAY|Route|General
WEB|Spider's net|General
WET|Damp|General
WIG|Fake hair|General
WIT|Cleverness|General
WOK|Stir-fry pan|General
WON|Came first|General
YARN|Knitting thread|General
YAWN|Sleepy mouth stretch|General
YEAR|Twelve months|General
YELL|Shout|General
YOLK|Yellow of an egg|General
YOUNG|Not old|General
YOUTH|Early life|General
YEARN|Long for|General
YEAST|Bread riser|General
YIELD|Give way|General
YAP|Small dog bark|General
YES|Opposite of no|General
YET|So far|General
YEW|Evergreen tree|General
ZERO|Nothing at all|General
ZEST|Citrus peel or enthusiasm|General
ZONE|Area|General
ZOOM|Move fast|General
ZIPPER|Fastener with teeth|General
ZIGZAG|Sharp back-and-forth line|General
ZEAL|Eager devotion|General
ZOO|Animal park|General
ZAP|Quick jolt|General
ZIP|Close a jacket|General
FRANCE|Country of the Eiffel Tower|Places
SPAIN|Country of flamenco|Places
ITALY|Boot-shaped country|Places
GREECE|Birthplace of the Olympics|Places
EGYPT|Land of the pyramids|Places
INDIA|Country of the Taj Mahal|Places
CHINA|Home of the Great Wall|Places
JAPAN|Island nation of sushi|Places
KENYA|East African safari country|Places
PERU|Home of Machu Picchu|Places
CHILE|Long thin South American country|Places
CUBA|Caribbean island nation|Places
IRAN|Persia today|Places
IRAQ|Land of the Tigris and Euphrates|Places
OMAN|Sultanate on the Arabian Sea|Places
FIJI|South Pacific island nation|Places
MALI|Country of Timbuktu|Places
LAOS|Landlocked Southeast Asian nation|Places
TOGO|Narrow West African country|Places
CHAD|Country named for a lake|Places
NEPAL|Home of Everest's south side|Places
YEMEN|Country at the tip of Arabia|Places
SUDAN|Country on the Nile|Places
GHANA|Formerly the Gold Coast|Places
QATAR|Gulf peninsula nation|Places
SAMOA|Polynesian island nation|Places
TONGA|Pacific kingdom of islands|Places
WALES|Land of dragons on a flag|Places
MALTA|Mediterranean island nation|Places
NIGER|West African nation and river|Places
CANADA|Land of the maple leaf|Places
MEXICO|Country of tacos and mariachi|Places
BRAZIL|Largest South American country|Places
NORWAY|Land of fjords|Places
SWEDEN|Scandinavian home of meatballs|Places
FINLAND|Land of a thousand lakes|Places
POLAND|Country of Warsaw|Places
RUSSIA|Largest country by area|Places
ISRAEL|Country on the Dead Sea|Places
JORDAN|Kingdom of Petra|Places
ZAMBIA|Home of Victoria Falls, in part|Places
ANGOLA|Country of Luanda|Places
RWANDA|Land of a thousand hills|Places
UGANDA|Source of the White Nile|Places
GREENLAND|World's largest island|Places
ICELAND|Land of fire and ice|Places
IRELAND|The Emerald Isle|Places
SCOTLAND|Land of kilts and lochs|Places
ENGLAND|Land of Big Ben|Places
GERMANY|Country of Berlin|Places
AUSTRIA|Country of Vienna|Places
BELGIUM|Country famous for waffles|Places
DENMARK|Country of Copenhagen|Places
PORTUGAL|Country of Lisbon|Places
VIETNAM|Country of pho|Places
THAILAND|Kingdom of Bangkok|Places
MOROCCO|Country of Marrakesh|Places
ARGENTINA|Land of tango|Places
COLOMBIA|Coffee country of Bogota|Places
PANAMA|Country with a famous canal|Places
JAMAICA|Island of reggae|Places
MONGOLIA|Land of the steppe|Places
AUSTRALIA|Island continent|Places
ZEALAND|New ___ (Kiwi nation)|Places
PARIS|City of Light|Places
ROME|The Eternal City|Places
LONDON|City on the Thames|Places
BERLIN|German capital|Places
MADRID|Spanish capital|Places
OSLO|Norwegian capital|Places
LIMA|Peruvian capital|Places
CAIRO|Egyptian capital|Places
DELHI|Indian capital region|Places
TOKYO|Japanese capital|Places
SEOUL|South Korean capital|Places
DUBLIN|Irish capital|Places
VIENNA|City of waltzes|Places
PRAGUE|City of a hundred spires|Places
ATHENS|City of the Parthenon|Places
MOSCOW|City of the Kremlin|Places
SYDNEY|City of a famous opera house|Places
TORONTO|Canada's largest city|Places
CHICAGO|Windy City|Places
BOSTON|City of a famous tea party|Places
DENVER|Mile High City|Places
DALLAS|Big Texas city|Places
MIAMI|Florida beach city|Places
SEATTLE|City of the Space Needle|Places
VENICE|City of canals|Places
MILAN|Italian fashion capital|Places
NAPLES|Birthplace of pizza|Places
FLORENCE|Renaissance city on the Arno|Places
LISBON|City of trams and tiles|Places
PORTO|City famous for port wine|Places
SEVILLE|City of orange trees|Places
MUNICH|Bavarian beer city|Places
ZURICH|Swiss banking city|Places
GENEVA|Swiss lakeside city|Places
BRUGES|Belgian canal town|Places
HAVANA|Cuban capital|Places
QUITO|Ecuadorian capital|Places
LAGOS|Nigerian megacity|Places
DAKAR|Senegalese capital|Places
RABAT|Moroccan capital|Places
DOHA|Qatari capital|Places
BAKU|Azerbaijani capital|Places
KYIV|Ukrainian capital|Places
RIGA|Latvian capital|Places
BERN|Swiss capital|Places
MINSK|Belarusian capital|Places
SOFIA|Bulgarian capital|Places
HANOI|Vietnamese capital|Places
MANILA|Philippine capital|Places
JAKARTA|Indonesian capital|Places
NAIROBI|Kenyan capital|Places
OTTAWA|Canadian capital|Places
KYOTO|Japanese city of temples|Places
OSAKA|Japanese street-food city|Places
DUBAI|City of the tallest tower|Places
MUMBAI|Indian city of Bollywood|Places
SHANGHAI|Chinese city on the Bund|Places
BANGKOK|Thai capital|Places
SINGAPORE|Lion City|Places
NILE|Longest African river|Places
AMAZON|Great South American river|Places
DANUBE|River through Vienna|Places
THAMES|River through London|Places
SEINE|River through Paris|Places
RHINE|River of castles in Germany|Places
VOLGA|Longest river in Europe|Places
GANGES|Sacred Indian river|Places
CONGO|Great African river|Places
YUKON|Northern Canadian territory|Places
TEXAS|Lone Star State|Places
OHIO|Buckeye State|Places
IOWA|Hawkeye State|Places
UTAH|Beehive State|Places
IDAHO|Potato State|Places
MAINE|Lobster State|Places
HAWAII|Aloha State|Places
ALASKA|Largest US state|Places
OREGON|State of Crater Lake|Places
NEVADA|Silver State|Places
FLORIDA|Sunshine State|Places
GEORGIA|Peach State|Places
VERMONT|Green Mountain State|Places
ALPS|European mountain range|Places
ANDES|South American mountains|Places
URALS|Range between Europe and Asia|Places
SAHARA|Huge African desert|Places
GOBI|Mongolian desert|Places
EVEREST|Tallest mountain|Places
ETNA|Sicilian volcano|Places
FUJI|Japan's sacred peak|Places
ASIA|Largest continent|Places
EUROPE|Continent of Paris and Rome|Places
AFRICA|Continent of the Sahara|Places
ANTARCTICA|Icy southern continent|Places
PACIFIC|Largest ocean|Places
ATLANTIC|Ocean between Europe and America|Places
INDIAN|Ocean south of Asia|Places
BALTIC|Sea near Sweden|Places
ARAL|Shrinking Central Asian sea|Places
CASPIAN|Largest inland sea|Places
BARBER|Haircutter for men|Jobs
BUTLER|Head servant of a mansion|Jobs
DANCER|Ballet performer|Jobs
DRIVER|One at the wheel|Jobs
EDITOR|Fixer of manuscripts|Jobs
LAWYER|Legal adviser|Jobs
MINER|Underground digger|Jobs
PAINTER|Artist with brushes|Jobs
PLUMBER|Pipe fixer|Jobs
SINGER|Vocalist|Jobs
SURGEON|Operating doctor|Jobs
WELDER|Metal joiner|Jobs
BANKER|Money manager|Jobs
BUILDER|Construction worker|Jobs
CARPENTER|Woodworker|Jobs
CASHIER|Checkout worker|Jobs
CHEMIST|Lab scientist|Jobs
COURIER|Package deliverer|Jobs
CURATOR|Museum keeper|Jobs
DIVER|Underwater explorer|Jobs
FLORIST|Flower arranger|Jobs
GARDENER|Plant tender|Jobs
HUNTER|Tracker of game|Jobs
JESTER|Royal joker|Jobs
MASON|Stone worker|Jobs
MAGICIAN|Trick performer|Jobs
MECHANIC|Car fixer|Jobs
MUSICIAN|Player of instruments|Jobs
NANNY|Child minder|Jobs
PORTER|Luggage carrier|Jobs
PRIEST|Church leader|Jobs
RANGER|Park keeper|Jobs
SHERIFF|Western lawman|Jobs
USHER|Theater seat guide|Jobs
WAITRESS|Restaurant server|Jobs
BERET|Flat French cap|Clothing
BLAZER|Sporty jacket|Clothing
BLOUSE|Woman's shirt|Clothing
CARDIGAN|Button-up sweater|Clothing
CORSET|Tight bodice|Clothing
FLEECE|Fuzzy jacket|Clothing
HOOD|Head cover on a jacket|Clothing
JERSEY|Team shirt|Clothing
KILT|Scottish skirt|Clothing
KIMONO|Japanese robe|Clothing
PAJAMAS|Sleepwear|Clothing
PARKA|Warm hooded coat|Clothing
PONCHO|Rain cape|Clothing
SANDAL|Open summer shoe|Clothing
SARI|Draped Indian garment|Clothing
SHORTS|Short pants|Clothing
SLIPPER|Indoor shoe|Clothing
SNEAKER|Running shoe|Clothing
SWEATER|Knit pullover|Clothing
TOGA|Ancient Roman wrap|Clothing
TUNIC|Long loose top|Clothing
TUXEDO|Formal suit|Clothing
TURBAN|Wrapped headwear|Clothing
UNIFORM|Matching outfit|Clothing
AWL|Pointed hole maker|Tools
CHISEL|Wood carving tool|Tools
CLAMP|Holding vise|Tools
HOE|Garden weeding tool|Tools
MALLET|Wooden hammer|Tools
PLIERS|Gripping tool|Tools
PULLEY|Wheel for lifting|Tools
RAKE|Leaf gatherer|Tools
SCREW|Twisted fastener|Tools
SICKLE|Curved harvest blade|Tools
SPADE|Flat digging tool|Tools
SPANNER|British wrench|Tools
TONGS|Gripping pincers|Tools
TROWEL|Small garden scoop|Tools
VISE|Bench clamp|Tools
WRENCH|Bolt turner|Tools
WEDGE|Splitting tool|Tools
HINGE|Door pivot|Tools
LEVER|Prying bar|Tools
JEEP|Rugged off-road car|Vehicles
LIMO|Stretch car|Vehicles
MOPED|Small motor scooter|Vehicles
SEDAN|Four-door car|Vehicles
TRACTOR|Farm vehicle|Vehicles
TUGBOAT|Harbor pusher|Vehicles
BLIMP|Floating airship|Vehicles
GLIDER|Engineless plane|Vehicles
GONDOLA|Venetian boat|Vehicles
CARRIAGE|Horse-drawn coach|Vehicles
CHARIOT|Ancient racing cart|Vehicles
AIRSHIP|Dirigible|Vehicles
MOTORBIKE|Two-wheeled motor vehicle|Vehicles
SUBMARINE|Underwater vessel|Vehicles
AMBULANCE|Emergency vehicle|Vehicles
THE|Most common English word|General
AND|Plus|General
FOR|In favor of|General
THAT|Not this|General
WITH|Accompanied by|General
HAVE|Own|General
NOT|Negative word|General
BUT|However|General
FROM|Starting at|General
ALL|Every bit|General
THEY|Those people|General
CAN|Is able to|General
LIKE|Be fond of|General
ABOUT|Concerning|General
OUT|Not in|General
WHAT|Question word for things|General
WHEN|Question word for time|General
MORE|Additional|General
WHO|Question word for people|General
THERE|In that place|General
WHICH|Choose-one question word|General
GET|Obtain|General
HOW|Question word for method|General
SOME|A few|General
ALSO|Too|General
NOW|At this moment|General
OUR|Belonging to us|General
THAN|Comparison word|General
INTO|Toward the inside|General
SEE|Look at|General
THEN|After that|General
MUCH|A lot|General
WHERE|Question word for place|General
MAY|Late spring month|General
HERE|In this place|General
TOO|Also|General
BEFORE|Earlier than|General
OFF|Not on|General
WHY|Question word for reason|General
MADE|Created|General
STILL|Motionless|General
TAKE|Grab|General
LIFE|Existence|General
SAY|Speak|General
THROUGH|In one side and out the other|General
WHILE|During the time that|General
SUCH|Of that kind|General
MAN|Adult male|General
BOTH|The two together|General
COME|Arrive|General
SINCE|From then until now|General
GIVE|Hand over|General
NEXT|Following|General
EACH|Every one|General
WITHOUT|Lacking|General
AGAINST|Opposed to|General
FOUND|Discovered|General
MUST|Have to|General
PUT|Place|General
SOMEONE|A person|General
LOT|Parking area|General
LET|Allow|General
SET|Group of matching things|General
THOUGHT|Idea|General
DONE|Finished|General
SYSTEM|Organized method|General
ALREADY|By now|General
BAD|Not good|General
MEAN|Unkind|General
ONCE|One time|General
SUPPORT|Hold up|General
SEEN|Spotted|General
TOOK|Grabbed|General
CAME|Arrived|General
SIDE|Edge or flank|General
TRY|Attempt|General
WENT|Left|General
SERVICE|Help given|General
THANK|Show gratitude|General
EVERYONE|All people|General
GENERAL|Army officer|General
BLACK|Darkest color|General
MAYBE|Perhaps|General
COURSE|Route or class|General
HEALTH|Well-being|General
LEAST|Smallest amount|General
WITHIN|Inside|General
POST|Mail|General
AGO|In the past|General
SOCIAL|Friendly and outgoing|General
GIVEN|Granted|General
BECOME|Turn into|General
CONTROL|Command|General
KNOWN|Famous|General
LOST|Unable to find the way|General
SEVERAL|More than two|General
ALONG|Beside the length of|General
ANYONE|Any person|General
ELSE|Otherwise|General
GIRL|Young woman|General
BIT|Small piece|General
HIT|Strike|General
POSSIBLE|Can be done|General
DUE|Owed|General
DATA|Facts and figures|General
SPECIAL|Out of the ordinary|General
MILLION|Thousand thousands|General
STAY|Remain|General
SOON|Before long|General
THIRD|After second|General
AMONG|In the midst of|General
MAJOR|Big and important|General
MEDIA|News outlets|General
QUITE|Fairly|General
FRONT|Forward part|General
SON|Male child|General
COLLEGE|Place of higher learning|General
CURRENT|Flow of a river|General
HEARD|Listened to|General
PROGRAM|TV show|General
OUTSIDE|Outdoors|General
SELF|One's own being|General
INSTEAD|In place of|General
ISSUE|Magazine edition|General
BEAUTIFUL|Very pretty|General
PROJECT|Planned task|General
SHOT|Attempt at goal|General
SITE|Location|General
ACCOUNT|Bank record|General
INCLUDE|Contain|General
JUNE|Month of weddings|General
POSITION|Place|General
SIMILAR|Alike|General
KNEW|Was aware|General
MILITARY|Armed forces|General
PERSONAL|Private|General
APRIL|Month of showers|General
COUNTY|Region of a state|General
DEAD|Not alive|General
ENGLISH|Language of London|General
INDUSTRY|Manufacturing|General
ONLINE|On the web|General
PRIVATE|Not public|General
SORRY|Apologetic|General
BOY|Young man|General
GONE|Departed|General
JULY|Midsummer month|General
POLICY|Plan of action|General
SOCIETY|Community of people|General
CERTAIN|Sure|General
MEDICAL|Of medicine|General
ORIGINAL|First version|General
ROLE|Part in a play|General
SENT|Mailed|General
DIRECTOR|Film boss|General
PROVIDE|Supply|General
SOURCE|Origin|General
EVIDENCE|Proof|General
OFFICIAL|Authorized|General
STUFF|Things|General
TAX|Government charge|General
FELT|Soft fabric|General
CENTRAL|In the middle|General
PAID|Settled a bill|General
REVIEW|Critique|General
SCIENCE|Study of the natural world|General
ATTENTION|Focus|General
HATE|Loathe|General
NATURAL|Not artificial|General
PROPERTY|Real estate|General
QUALITY|Grade|General
AUGUST|Late summer month|General
COMPLETE|Whole|General
LORD|Noble|General
ARTICLE|Newspaper piece|General
BORN|Brought into the world|General
DECISION|Choice|General
ENTIRE|Whole|General
FRENCH|Language of Paris|General
JANUARY|First month|General
MET|Encountered|General
RELEASE|Let go|General
SITUATION|Circumstance|General
WEBSITE|Internet page|General
WRITTEN|Penned|General
CONTINUE|Keep going|General
COUNCIL|Town board|General
ELECTION|Vote for leaders|General
FOREIGN|From abroad|General
INCREASE|Grow|General
LEGAL|Lawful|General
SEEM|Appear|General
BEGAN|Started|General
BUILT|Constructed|General
DIE|Cube with dots|General
DIFFICULT|Hard|General
MODERN|Up to date|General
POPULAR|Well liked|General
VERSION|Edition|General
INTERNET|Global network|General
SIR|Knight's title|General
BASE|Foundation|General
DISTRICT|Area|General
MINE|Belonging to me|General
PERCENT|Out of a hundred|General
RECENT|New|General
STRAIGHT|Not bent|General
WROTE|Penned|General
CULTURE|Arts and customs|General
FEBRUARY|Shortest month|General
GROWTH|Increase|General
PAIN|Ache|General
RESPECT|Esteem|General
RESPONSE|Reply|General
SHALL|Will|General
SPECIFIC|Particular|General
STANDARD|Normal level|General
TONIGHT|This evening|General
CHARGE|Fee|General
EFFECT|Result|General
EXCEPT|But for|General
NETWORK|Web of connections|General
SPENT|Used up|General
TOMORROW|The day after today|General
ADDITION|Sum|General
BROWN|Chocolate color|General
COMMITTEE|Group with a task|General
EXPECT|Anticipate|General
NORMAL|Regular|General
POTENTIAL|Possible|General
PRESSURE|Force|General
TREATMENT|Medical care|General
WESTERN|Cowboy film|General
CAMPAIGN|Organized effort|General
CONTENT|Satisfied|General
CREDIT|Recognition|General
DESPITE|In spite of|General
FEMALE|Woman|General
HUSBAND|Married man|General
KEPT|Held on to|General
NEARLY|Almost|General
REGION|Area|General
SECTION|Part|General
SORT|Arrange|General
CONTACT|Touch|General
FEET|Body parts with toes|General
POSITIVE|Optimistic|General
WELCOME|Greet|General
EPISODE|TV installment|General
FAVORITE|Preferred|General
INCOME|Earnings|General
JUSTICE|Fairness|General
MOVEMENT|Motion|General
SAFETY|Security|General
SOLD|Traded for money|General
SPEND|Pay out|General
STATEMENT|Declaration|General
ABILITY|Skill|General
FRIDAY|End of the work week|General
KNOWLEDGE|Learning|General
SUBJECT|Topic|General
CENTRE|British middle|General
CLAIM|Assert|General
FEAR|Dread|General
GERMAN|Language of Berlin|General
GLOBAL|Worldwide|General
MATERIAL|Substance|General
NOBODY|No one|General
PRODUCT|Item for sale|General
REGULAR|Usual|General
SECRETARY|Office assistant|General
ANYMORE|Any longer|General
BAR|Counter for drinks|General
CONTRACT|Signed agreement|General
DEGREE|Unit of temperature|General
HURT|Injured|General
INSURANCE|Coverage against loss|General
MAJORITY|More than half|General
MEANT|Intended|General
OPINION|View|General
PHYSICAL|Of the body|General
STUPID|Silly|General
APPROACH|Come near|General
CIVIL|Polite|General
DIRECTION|Way|General
NONE|Not one|General
STOCK|Supply|General
WORST|Least good|General
AWESOME|Amazing|General
EFFORT|Exertion|General
IMAGINE|Picture in the mind|General
IMPACT|Collision|General
LACK|Shortage|General
MULTIPLE|Many|General
OPERATION|Surgery|General
PROTECT|Guard|General
SENIOR|Older|General
SUNDAY|Weekend day|General
ANYWAY|Regardless|General
BOUGHT|Purchased|General
EASILY|Without trouble|General
MARRIAGE|Wedlock|General
NECESSARY|Needed|General
YESTERDAY|The day before today|General
CAUGHT|Snagged|General
DAMAGE|Harm|General
DISEASE|Illness|General
DOUBT|Uncertainty|General
NOTICE|Sign or warning|General
OVERALL|In total|General
PROFESSOR|University teacher|General
SHOWN|Displayed|General
BASIC|Simple|General
CRIME|Illegal act|General
FULLY|Completely|General
MALE|Man|General
REALITY|What actually exists|General
WORSE|Less good|General
AGREEMENT|Deal|General
BROKEN|Not working|General
COMMENT|Remark|General
EQUIPMENT|Gear|General
HOLY|Sacred|General
PRIMARY|First|General
PURPOSE|Aim|General
SICK|Ill|General
AGENCY|Bureau|General
ECONOMY|Money system|General
EXECUTIVE|Company boss|General
POP|Burst|General
SATURDAY|Weekend day|General
ACTIVITY|Pastime|General
APP|Phone program|General
COMPLEX|Complicated|General
CONDITION|State|General
DIVISION|Splitting into parts|General
FREEDOM|Liberty|General
INTERVIEW|Job meeting|General
LOCATION|Place|General
ACTUAL|Real|General
BROKE|Out of money|General
DISTANCE|Length between two points|General
EXCHANGE|Swap|General
FAT|Plump|General
FELL|Dropped|General
MOBILE|Cell phone|General
NORTHERN|Of the north|General
POWERFUL|Strong|General
PRIOR|Earlier|General
RECEIVE|Get|General
SPEECH|Formal talk|General
TRAFFIC|Cars on the road|General
WHOM|Object form of who|General
WONDERFUL|Marvelous|General
EVERYBODY|All people|General
LIE|Untruth|General
SOLUTION|Answer|General
SOUTHERN|Of the south|General
STRUCTURE|Framework|General
BRAND|Trademark|General
CRITICAL|Crucial|General
DIGITAL|Of computers|General
FOURTH|After third|General
MENTAL|Of the mind|General
REALIZE|Understand|General
REMAIN|Stay|General
SEPARATE|Apart|General
SURFACE|Outside layer|General
AFRICAN|From Africa|General
BENEFIT|Advantage|General
BUDGET|Spending plan|General
CLICK|Mouse press|General
ESTATE|Large property|General
FASHION|Style|General
FEATURE|Characteristic|General
FUND|Money pool|General
PROFILE|Side view|General
VILLAGE|Small town|General
AUTHORITY|Power|General
PRIME|Best|General
SOUL|Spirit|General
SPREAD|Extend|General
SUPPLY|Provide|General
WASTE|Garbage|General
WEIRD|Strange|General
EDITION|Version|General
HEALTHY|Fit and well|General
METHOD|Way of doing|General
MONDAY|Start of the work week|General
OPTION|Choice|General
PRISON|Jail|General
SOMEBODY|A person|General
STRENGTH|Power|General
BET|Wager|General
CAST|Actors in a play|General
CORRECT|Right|General
IMPROVE|Get better|General
NEGATIVE|Pessimistic|General
PREVENT|Stop|General
SPIRIT|Ghost|General
TILL|Cash register|General
TROUBLE|Problem|General
ADVANTAGE|Benefit|General
EASTERN|Of the east|General
FIFTH|After fourth|General
FUNCTION|Purpose|General
INFLUENCE|Sway|General
NOR|Neither's partner|General
PRODUCE|Fresh fruit and vegetables|General
REQUIRE|Need|General
SHUT|Close|General
BIRTH|Beginning of life|General
CONCEPT|Idea|General
LABOR|Work|General
LENGTH|Measurement|General
PROVE|Show to be true|General
SOFTWARE|Computer programs|General
FELLOW|Companion|General
VEHICLE|Car or truck|General
AID|Help|General
BILLION|Thousand millions|General
BUSY|Occupied|General
CULTURAL|Of the arts|General
DEVELOP|Grow|General
FRANK|Honest|General
TECHNICAL|Specialized|General
VARIETY|Assortment|General
EVIL|Wicked|General
INJURY|Wound|General
LOVELY|Delightful|General
MAD|Angry|General
MAGAZINE|Glossy periodical|General
REFERENCE|Source of information|General
RELIGION|Faith|General
SOMEWHERE|Some place|General
STRATEGY|Plan|General
WINE|Grape drink|General
AUDIENCE|Spectators|General
BLOG|Online diary|General
CORE|Center of an apple|General
EXCELLENT|Superb|General
EXIST|Be|General
MEDICINE|Remedy|General
MENTION|Refer to|General
NUCLEAR|Atomic|General
PRESENCE|Being there|General
REACTION|Response|General
REDUCE|Lessen|General
SHOOT|Take a photo|General
SPANISH|Language of Madrid|General
VICTORY|Win|General
ASSISTANT|Helper|General
CLASSIC|Timeless|General
ELECTRIC|Powered by current|General
EMERGENCY|Crisis|General
FAILURE|Flop|General
INITIAL|First letter|General
MASSIVE|Enormous|General
SESSION|Meeting|General
ANYWHERE|Any place|General
CAPACITY|Max volume|General
FANTASTIC|Wonderful|General
GOVERNOR|State leader|General
JOINT|Elbow or knee|General
PURCHASE|Buy|General
REMOVE|Take away|General
TERRIBLE|Awful|General
VICE|Deputy|General
COMMAND|Order|General
ENSURE|Make certain|General
PROFIT|Gain|General
BEHAVIOR|Conduct|General
DEBT|Money owed|General
DOMESTIC|Of the home|General
EXPENSIVE|Costly|General
GREW|Got bigger|General
MINIMUM|Least amount|General
NATIVE|Local|General
SUDDENLY|All at once|General
SUPREME|Highest|General
SURVEY|Poll|General
DOWNLOAD|Copy from the web|General
EMAIL|Electronic letter|General
LOAN|Borrowed money|General
STUCK|Jammed|General
TAUGHT|Instructed|General
TRANSPORT|Carry|General
APPEAL|Charm|General
DEVICE|Gadget|General
FACTOR|Element|General
GROWN|Adult|General
MISTAKE|Error|General
SCHEDULE|Timetable|General
SQUAD|Team|General
CONCERN|Worry|General
INTERNAL|Inside|General
ITALIAN|Language of Rome|General
PAYMENT|Sum paid|General
PERFORM|Act on stage|General
STRIKE|Hit|General
STUDIO|Artist's workroom|General
ADVANCE|Move forward|General
APARTMENT|Flat|General
FAKE|Phony|General
FINANCE|Money matters|General
IDENTITY|Who you are|General
MAINTAIN|Keep up|General
SPLIT|Divide|General
AIRCRAFT|Plane|General
ARGUMENT|Quarrel|General
CONFLICT|Clash|General
FAULT|Flaw|General
FRIENDLY|Kind|General
LAY|Put down|General
PHASE|Stage|General
SECURE|Safe|General
STRANGE|Odd|General
THOUSAND|Ten hundred|General
CONTEXT|Setting|General
DISPLAY|Show|General
FALSE|Untrue|General
FORGOT|Didn't remember|General
MEAT|Beef or pork|General
MODE|Setting|General
SURGERY|Operation|General
TUESDAY|Day after Monday|General
MINOR|Small|General
OPPOSITE|Reverse|General
SELECTION|Choice|General
SIGNAL|Sign|General
STRUGGLE|Fight|General
THURSDAY|Day before Friday|General
TYPICAL|Normal|General
ALCOHOL|Spirit|General
ASSEMBLY|Gathering|General
BREAKFAST|Morning meal|General
CAPABLE|Able|General
CHOSEN|Picked|General
ESSENTIAL|Vital|General
FAMILIAR|Well known|General
GUILTY|To blame|General
MEDIUM|Middle size|General
RECOMMEND|Suggest|General
RELEVANT|Pertinent|General
SEEK|Look for|General
SPOKE|Wheel rod|General
UNABLE|Cannot|General
CREATIVE|Imaginative|General
CYCLE|Ride a bike|General
EXTREME|Utmost|General
FACILITY|Building for a purpose|General
MAINLY|Mostly|General
MAXIMUM|Most|General
REPUBLIC|State without a monarch|General
RESERVE|Book ahead|General
TERRITORY|Land|General
THREAT|Menace|General
AFFECT|Influence|General
ASIDE|To one side|General
DELIVERY|Drop-off|General
DESERVE|Merit|General
INSTANCE|Example|General
RURAL|Of the countryside|General
WEDNESDAY|Midweek day|General
ADMIT|Confess|General
ATTITUDE|Outlook|General
HEAVEN|Paradise|General
RANDOM|By chance|General
RECOVERY|Return to health|General
REPLACE|Substitute|General
REPRESENT|Stand for|General
SENTENCE|Group of words|General
ACADEMIC|Scholarly|General
ACADEMY|School|General
ACCURATE|Precise|General
ACHIEVE|Accomplish|General
AFFORD|Have money for|General
ASSUME|Suppose|General
BUNCH|Cluster|General
CATEGORY|Class|General
CHEMICAL|Substance|General
PERMANENT|Lasting|General
PLEASURE|Joy|General
SCHEME|Plan|General
SHIFT|Work period|General
STOOD|Was upright|General
STORAGE|Space for keeping things|General
TEND|Look after|General
TIGHT|Snug|General
UNLIKE|Different from|General
WEEKLY|Every seven days|General
COMBAT|Fighting|General
CREATION|Something made|General
DESCRIBE|Portray in words|General
EXCLUSIVE|Limited|General
IDENTIFY|Recognize|General
LAID|Put down|General
PROMOTE|Advertise|General
SEVERE|Harsh|General
SUPPOSE|Guess|General
VICTIM|Sufferer|General
BAN|Prohibit|General
BRILLIANT|Very clever|General
DEPUTY|Second in command|General
DIRTY|Unclean|General
EXISTENCE|Being|General
INTERIOR|Inside|General
MATE|Friend|General
NEARBY|Close|General
ORIGIN|Beginning|General
PREPARE|Get ready|General
RELIEF|Ease|General
RETAIL|Selling to the public|General
SHAME|Embarrassment|General
ABSOLUTE|Total|General
BATHROOM|Room with a tub|General
CLIENT|Customer|General
CONSTANT|Unchanging|General
DRIVEN|Motivated|General
INCIDENT|Event|General
MANAGE|Run|General
QUIT|Stop|General
SIGHT|Vision|General
DRAWN|Sketched|General
HARDLY|Barely|General
HIDDEN|Concealed|General
MARINE|Of the sea|General
PORTION|Share|General
PROTEIN|Muscle-building nutrient|General
REFORM|Improve|General
RESPOND|Answer|General
ULTIMATE|Final|General
UNKNOWN|Not known|General
CONDUCT|Lead an orchestra|General
DEBUT|First appearance|General
DESTROY|Ruin|General
EXTERNAL|Outside|General
FANTASY|Imagination|General
IMMEDIATE|Instant|General
LICENSE|Permit|General
PINK|Light red|General
PRINCIPAL|School head|General
RECOGNIZE|Know again|General
SURVIVE|Live through|General
THEATRE|Playhouse|General
THERAPY|Treatment|General
CHILDHOOD|Early years|General
DEFEAT|Beat|General
DEMOCRACY|Rule by the people|General
MUSICAL|Show with songs|General
PLASTIC|Moldable material|General
QUOTE|Cite|General
SUSPECT|Possible culprit|General
SWEAR|Promise|General
VALUABLE|Precious|General
APPROVAL|OK|General
CONTAIN|Hold|General
DOCUMENT|Paper|General
EMPLOYEE|Worker|General
FAIRLY|Somewhat|General
GANG|Group|General
GRADUATE|Finish school|General
GREEK|Language of Athens|General
MONTHLY|Every month|General
OPERATE|Run a machine|General
RID|Free of|General
ROMAN|Of ancient Rome|General
TRADITION|Custom|General
YOU|Person being addressed|General
YOUR|Belonging to you|General
WERE|Existed, plural|General
HAD|Owned|General
THEIR|Belonging to them|General
BEEN|Existed|General
WOULD|Polite request word|General
SHE|That woman|General
THEM|Those people|General
HIM|That man|General
COULD|Was able to|General
THESE|Those nearby|General
BECAUSE|For the reason that|General
SAID|Spoke|General
MOST|Majority|General
SHOULD|Ought to|General
REALLY|Truly|General
DID|Performed|General
GOT|Received|General
THOSE|Ones over there|General
MIGHT|Strength|General
DIFFERENT|Not the same|General
WOMEN|Adult females|General
MEN|Adult males|General
NATIONAL|Countrywide|General
THOUGH|Even so|General
CHILDREN|Kids|General
PRESIDENT|Head of state|General
IMPORTANT|Significant|General
DEATH|End of life|General
GUY|Fellow|General
RESEARCH|Study|General
TAKEN|Grabbed|General
MYSELF|Me personally|General
ALTHOUGH|Even though|General
AVAILABLE|Free to use|General
EDUCATION|Schooling|General
GAVE|Donated|General
HELD|Gripped|General
LIKELY|Probable|General
SECURITY|Safety|General
BROUGHT|Carried along|General
BECAME|Turned into|General
FEDERAL|National government|General
CANNOT|Is unable to|General
ITSELF|Its own self|General
WHOSE|Belonging to whom|General
QUICKLY|Fast|General
EFFECTIVE|Works well|General
MOSTLY|Largely|General
CHAIRMAN|Board head|General
INSTITUTE|Organization|General
SENATE|Upper chamber|General
CRIMINAL|Lawbreaker|General
REGIONAL|Local|General
ATTORNEY|Lawyer|General
ILLEGAL|Against the law|General
CANDIDATE|Contender|General
EMOTIONAL|Full of feeling|General
SECTOR|Area|General
REVENUE|Income|General
DETERMINE|Decide|General
SLOWLY|Not quickly|General
CHOSE|Picked|General
SURELY|Certainly|General
SOMEHOW|In some way|General
VISUAL|Seen|General
BARELY|Only just|General
COLOUR|Hue, in Britain|General
FOUGHT|Battled|General
HISTORIC|Famous in history|General
OLYMPIC|Of the Games|General
SOUGHT|Looked for|General
TOPIC|Subject|General
UNIVERSAL|Worldwide|General
AUTO|Car|General
GREY|Ash color, British style|General
IGNORE|Disregard|General
LATIN|Language of Rome|General
PRACTICAL|Useful|General
RELATIVE|Family member|General
RESCUE|Save|General
STABLE|Horse barn|General
TEMPORARY|Short term|General
AUDIO|Sound|General
DEFEND|Protect|General
EVERYDAY|Ordinary|General
EXTENT|Range|General
FORMAT|Layout|General
HARM|Hurt|General
HOUSEHOLD|Family home|General
OCCUR|Happen|General
PROPOSAL|Suggestion|General
PROVINCE|Region of Canada|General
SHORTLY|Soon|General
TECHNIQUE|Skill|General
THIN|Slim|General
BELIEF|Faith|General
BOUND|Leap|General
CONTRAST|Difference|General
DREW|Sketched|General
MORAL|Lesson of a fable|General
PACKAGE|Parcel|General
POVERTY|Lack of money|General
SENSITIVE|Touchy|General
SHOCK|Surprise|General
SILENCE|Quiet|General
SUPERIOR|Better|General
THREW|Tossed|General
ANXIETY|Worry|General
CHARITY|Giving to the needy|General
DISCOVERY|Find|General
DUKE|Noble title|General
ENCOURAGE|Cheer on|General
FORMAL|Dressy|General
GRAY|Ash color|General
INNOCENT|Not guilty|General
PENALTY|Punishment|General
SELECT|Choose|General
SPOKEN|Said aloud|General
UNUSUAL|Rare|General
BADLY|Poorly|General
BATH|Tub soak|General
CONCRETE|Pavement material|General
DEEPLY|Profoundly|General
FICTION|Made-up stories|General
GUARANTEE|Promise|General
HORRIBLE|Awful|General
IDEAL|Perfect|General
MINI|Small version|General
PASSION|Strong feeling|General
PROCEDURE|Process|General
RANK|Position|General
TAG|Label|General
CONFIDENT|Sure of yourself|General
HELPFUL|Useful|General
HORROR|Terror|General
OUTPUT|Production|General
REAR|Back|General
REVEAL|Uncover|General
ROMANTIC|Loving|General
WELFARE|Well-being|General
ASSIST|Help|General
CAPTURE|Catch|General
CEREMONY|Ritual|General
EFFICIENT|Productive|General
ORDINARY|Normal|General
RARELY|Seldom|General
STRUCK|Hit|General
ASPECT|Feature|General
BOOST|Lift|General
BUREAU|Office or chest of drawers|General
COLONEL|Army officer|General
DRAMATIC|Theatrical|General
DUTCH|Language of Amsterdam|General
EVOLUTION|Gradual change|General
MEMORIAL|Monument|General
PRIORITY|Top concern|General
REMOTE|TV controller|General
SAINT|Holy person|General
STEAL|Take without asking|General
STOLEN|Taken illegally|General
TELEPHONE|Phone|General
ALLIANCE|Partnership|General
BID|Offer at auction|General
BUDDY|Pal|General
CONFIRM|Verify|General
DECENT|Respectable|General
DECLINE|Refuse politely|General
DOWNTOWN|City center|General
ELITE|Best of the best|General
FORTH|Forward|General
HIRE|Employ|General
HOP|Jump on one foot|General
MARRY|Wed|General
NOWHERE|No place|General
OBTAIN|Get|General
ORGANIC|Grown naturally|General
PRAY|Make a request to a deity|General
RECALL|Remember|General
SAKE|Benefit|General
SHEET|Bed linen|General
SUDDEN|Abrupt|General
THROWN|Tossed|General
BROADCAST|Air on TV|General
BYE|Farewell|General
COMPETE|Contend|General
ENTRANCE|Way in|General
FALLEN|Dropped|General
INTENSE|Extreme|General
LIFETIME|Span of life|General
MAKEUP|Cosmetics|General
REFLECT|Mirror|General
REFUSE|Say no|General
VISIBLE|Seen|General
BELONG|Be part of|General
BISHOP|Chess piece that moves diagonally|General
CONNECT|Link|General
FORUM|Discussion board|General
HENCE|Therefore|General
OCCASION|Event|General
RESIDENT|Inhabitant|General
SIXTH|After fifth|General
SUITABLE|Fitting|General
THIRTY|Three tens|General
VALID|Legitimate|General
COMMERCE|Trade|General
CURRENCY|Money|General
FRAUD|Deception|General
GENUINE|Real|General
HONOUR|Respect, British style|General
INTRODUCE|Present|General
LEGACY|Inheritance|General
MERELY|Only|General
MONITOR|Computer screen|General
RATIO|Proportion|General
REGRET|Remorse|General
REMIND|Prompt|General
REVERSE|Backward|General
ROUTINE|Habit|General
SETTLE|Resolve|General
SIN|Wrongdoing|General
SUMMARY|Recap|General
SURVIVAL|Staying alive|General
WARD|Hospital room|General
AUTOMATIC|Self-operating|General
BEGUN|Started|General
CONSENT|Permission|General
DOC|Physician, informally|General
DROVE|Steered a car|General
ENGAGE|Involve|General
FATE|Destiny|General
FREQUENCY|Rate|General
GLORY|Fame|General
HERITAGE|Legacy|General
LANDSCAPE|Scenery|General
LOGIC|Reasoning|General
OBJECTIVE|Goal|General
PRIVACY|Seclusion|General
REGARD|Esteem|General
RESIDENCE|Home|General
SALARY|Pay|General
SCRIPT|Screenplay|General
STRIP|Long narrow piece|General
DISCOUNT|Price cut|General
EPIC|Heroic tale|General
EXCEPTION|Special case|General
EXPAND|Grow|General
INDICATE|Point out|General
INPUT|Contribution|General
LUXURY|Lavishness|General
OUGHT|Should|General
OUTCOME|Result|General
POLL|Survey|General
REMOVAL|Taking away|General
ROB|Steal from|General
SEQUENCE|Order|General
ABSENCE|Not being there|General
ATE|Dined|General
BULL|Male cow|General
DENY|Reject|General
EASE|Comfort|General
EXTEND|Stretch|General
GENETIC|Of genes|General
INSTANT|Moment|General
LIBERTY|Freedom|General
PRINCIPLE|Rule|General
RALLY|Gathering|General
SUM|Total|General
BOOM|Loud bang|General
COMMIT|Pledge|General
GUIDANCE|Advice|General
INFECTION|Illness from germs|General
INTENTION|Aim|General
PREMIUM|Top quality|General
PRETEND|Make believe|General
PROMINENT|Well known|General
PROVEN|Shown true|General
RADICAL|Extreme|General
TEEN|Adolescent|General
TRAP|Snare|General
WILDLIFE|Animals in nature|General
APPARENT|Obvious|General
BANG|Loud noise|General
COMPLAINT|Grievance|General
COMPONENT|Part|General
CURE|Remedy|General
DESPERATE|Hopeless|General
EVE|Night before|General
FEEDBACK|Response|General
HUMANITY|Mankind|General
MANUAL|Handbook|General
OPERATOR|Phone worker|General
PAINFUL|Sore|General
RAILROAD|Train line|General
ROMANCE|Love affair|General
VIRTUAL|Simulated|General
DATABASE|Data store|General
DEFINE|Explain the meaning|General
DOMAIN|Realm|General
DYNAMIC|Energetic|General
EXPLORE|Investigate|General
FOOTAGE|Video clips|General
GRAVE|Burial place|General
LITERARY|Of books|General
RELATION|Connection|General
RUIN|Wreck|General
STEADY|Firm|General
TOILET|Lavatory|General
TRIPLE|Three times|General
UNLIKELY|Improbable|General
AFFAIR|Matter|General
AGENDA|Meeting plan|General
DEVIL|Demon|General
ENABLE|Allow|General
GOODBYE|Farewell|General
HARDWARE|Computer parts|General
PARTLY|In part|General
PETITION|Signed request|General
PHRASE|Group of words|General
BEAST|Animal|General
CELEBRITY|Star|General
DEFAULT|Standard setting|General
DIALOGUE|Conversation|General
DISTINCT|Clear|General
ELIGIBLE|Qualified|General
ESTIMATE|Guess|General
FRAMEWORK|Structure|General
FURNITURE|Chairs and tables|General
LIFESTYLE|Way of living|General
POLISH|Shine|General
RELAX|Unwind|General
RELIABLE|Dependable|General
RELY|Depend|General
SACRIFICE|Give up|General
SOLE|Bottom of a foot|General
WORE|Had on|General
WORSHIP|Adore|General
CON|Swindle|General
CRUCIAL|Vital|General
DUAL|Double|General
INTENT|Purpose|General
INVOLVE|Include|General
JUDGMENT|Decision|General
LOGO|Brand symbol|General
MATURE|Grown up|General
PEACEFUL|Calm|General
REVENGE|Payback|General
SLIP|Slide|General
SPARE|Extra|General
SUBMIT|Hand in|General
TOURISM|Travel industry|General
AUCTION|Sale by bidding|General
DISPUTE|Argument|General
FREQUENT|Often|General
MARGIN|Edge of a page|General
MODERATE|Middle|General
OVERCOME|Conquer|General
PARALLEL|Side by side|General
PASSAGE|Corridor|General
PIT|Fruit stone|General
RADIATION|Energy emitted|General
STROKE|Swimming move|General
UTILITY|Usefulness|General
ANIME|Japanese cartoons|General
ANNOUNCE|Declare|General
BREATHE|Inhale and exhale|General
CLASSICAL|Of Mozart's style|General
CLIP|Fastener|General
CONVINCE|Persuade|General
EQUALITY|Fairness|General
GUARDIAN|Protector|General
MUTUAL|Shared|General
OFFENSE|Crime|General
ORAL|Spoken|General
PURSUE|Chase|General
RIP|Tear|General
SCOPE|Range|General
SEGMENT|Section|General
SPECTRUM|Range of colors|General
VENTURE|Undertaking|General
WORN|Used|General
ALPHA|First Greek letter|General
EMPEROR|Ruler of an empire|General
FORGIVE|Pardon|General
INQUIRY|Question|General
INSPECTOR|Examiner|General
MERCY|Compassion|General
RUDE|Impolite|General
SEVENTH|After sixth|General
SIGNATURE|Autograph|General
TRIBUTE|Homage|General
VARY|Change|General
VENUE|Location|General
ACCURACY|Precision|General
BENEATH|Under|General
BULLET|Gun pellet|General
DEPOSIT|Put in the bank|General
DIVERSE|Varied|General
DIVINE|Godly|General
EXPORT|Sell abroad|General
NAVAL|Of the navy|General
NEUTRAL|Impartial|General
RELATE|Connect|General
SPY|Secret agent|General
UPGRADE|Improve|General
WOUND|Injury|General
ASSET|Valuable thing|General
BURDEN|Load|General
CASUAL|Relaxed|General
CIVILIAN|Non-soldier|General
COMPLAIN|Grumble|General
DOMINANT|Ruling|General
EXPENSE|Cost|General
GRAPHIC|Image|General
INVASION|Attack|General
LAPTOP|Portable computer|General
LEGENDARY|Famous|General
PUB|Tavern|General
RECEPTION|Party|General
SERIAL|In a series|General
STRICT|Firm|General
SUBSTANCE|Material|General
AMATEUR|Non-pro|General
BIN|Container|General
CUSTODY|Care|General
DELETE|Erase|General
EXPLOSION|Blast|General
FLUID|Liquid|General
GENERATE|Produce|General
HANDSOME|Good-looking|General
INTEGRITY|Honesty|General
MAGICAL|Enchanting|General
NASTY|Mean|General
OUTFIT|Clothes|General
PENSION|Retirement pay|General
PERMIT|Allow|General
PLEASANT|Nice|General
PORTRAIT|Picture of a person|General
SAFELY|Without harm|General
SLIGHT|Small|General
TENSION|Strain|General
WOKE|Stopped sleeping|General
ADVOCATE|Supporter|General
ARC|Curve|General
BACKUP|Copy|General
BEATEN|Defeated|General
BLOWN|Puffed|General
CREATOR|Maker|General
HIGHLIGHT|Best part|General
HUNG|Suspended|General
IDENTICAL|Same|General
IMPERIAL|Royal|General
NONSENSE|Rubbish|General
SCIENTIST|Researcher|General
STOLE|Took illegally|General
VETERAN|Old hand|General
WEALTHY|Rich|General
ATTRACT|Draw in|General
BETA|Second Greek letter|General
BUG|Insect|General
DEALT|Distributed cards|General
DEPEND|Rely|General
DOSE|Amount of medicine|General
EIGHTH|After seventh|General
FLESH|Skin|General
LOYAL|Faithful|General
OPPONENT|Rival|General
PATIENCE|Tolerance|General
POLLUTION|Contamination|General
PRIVILEGE|Advantage|General
PUNK|Rock style|General
RESIST|Oppose|General
TRANSIT|Travel|General
ANYTIME|Whenever|General
BACTERIA|Germs|General
BESIDE|Next to|General
BULK|Mass|General
COASTAL|By the sea|General
CONFUSION|Bewilderment|General
DESTINY|Fate|General
EMOTION|Feeling|General
INSIGHT|Understanding|General
LIT|Illuminated|General
NIGHTMARE|Bad dream|General
OVERNIGHT|During the night|General
PRESERVE|Jam|General
QUALIFY|Be eligible|General
RAID|Attack|General
SCENARIO|Situation|General
ANIMATION|Cartoon making|General
BARE|Naked|General
CANCEL|Call off|General
COLLAPSE|Fall down|General
COMPOUND|Mixture|General
EXAMINE|Inspect|General
GARBAGE|Trash|General
GOSPEL|Religious music|General
GRID|Network of squares|General
MIXTURE|Blend|General
PATENT|Invention right|General
PHYSICIAN|Doctor|General
RESTORE|Repair|General
SADLY|Unfortunately|General
SLEPT|Dozed|General
SUITE|Hotel rooms|General
TROPICAL|Hot and humid|General
VINTAGE|Old style|General
ADOPTION|Taking in|General
ARTISTIC|Creative|General
AVIATION|Flying|General
CINEMA|Movie theater|General
CONTRARY|Opposite|General
CRUSH|Squash|General
DAM|River barrier|General
DECREASE|Lessen|General
GENRE|Category of art|General
GRAMMAR|Language rules|General
LEASE|Rental agreement|General
LOYALTY|Faithfulness|General
MAGNETIC|Attracting iron|General
NOTION|Idea|General
PARTIAL|Incomplete|General
RESOLVE|Determination|General
SCANDAL|Disgrace|General
UNFAIR|Unjust|General
APOLOGIZE|Say sorry|General
CASINO|Gambling house|General
CREATURE|Being|General
DEADLY|Lethal|General
EMBRACE|Hug|General
FLEW|Soared|General
GENTLEMAN|Polite man|General
HALLOWEEN|October festival|General
ICON|Symbol|General
INFINITE|Endless|General
MARVEL|Wonder|General
PARADISE|Heaven|General
PREMIERE|First showing|General
REACT|Respond|General
REALISTIC|True to life|General
RETAIN|Keep|General
SCRATCH|Scrape|General
SOMETIME|At some point|General
WARRIOR|Fighter|General
ADMISSION|Entry|General
CATTLE|Cows|General
CLASSROOM|School room|General
CROP|Harvest|General
ELDERLY|Old|General
ELIMINATE|Remove|General
INFORM|Tell|General
PAR|Golf standard|General
PODCAST|Audio show|General
QUIETLY|Silently|General
STAKE|Post|General
STRAIN|Stress|General
TIMELINE|Chronology|General
URGENT|Pressing|General
VERTICAL|Upright|General
SQUEEZE|Press tightly|General
SWAP|Trade places|General
SWEPT|Brushed with a broom|General
TERRAIN|Lay of the land|General
VIBE|Atmosphere, informally|General
ZOMBIE|Shuffling movie monster|General
ACRE|Unit of farmland|General
AMEN|Prayer ending|General
ARISE|Get up|General
BORE|Tiresome person|General
COSTLY|Expensive|General
DESCENT|Way down|General
DESKTOP|Computer on a desk|General
DIAL|Clock face|General
DODGE|Duck out of the way|General
GUILD|Craft association|General
HALT|Stop|General
MENTOR|Wise guide|General
MONK|Monastery dweller|General
NORM|Standard|General
OCCUPY|Take up space|General
PIERCE|Puncture|General
PISTOL|Handgun|General
PRONE|Lying face down|General
REUNION|Gathering of old friends|General
REVIVAL|Comeback|General
SIEGE|Long blockade|General
SIXTY|Minutes in an hour|General
SONIC|Of sound|General
SUSTAIN|Keep going|General
TEXTURE|Feel of a surface|General
UNCLEAR|Vague|General
DONOR|Giver|General
EDUCATE|Teach|General
LEISURE|Free time|General
LOUNGE|Relax lazily|General
LUCKILY|Fortunately|General
NOVA|Exploding star|General
OUTLINE|Rough sketch|General
RECEIPT|Proof of purchase|General
SENSOR|Detector|General
YAY|Hooray|General
AERIAL|From the air|General
CATALOG|Shopping booklet|General
DANISH|Flaky pastry|General
EXOTIC|From far away|General
FURY|Rage|General
LONE|Solitary|General
MEME|Viral image joke|General
PAPA|Dad|General
PLAZA|Town square|General
REFUGE|Shelter|General
RODE|Traveled on horseback|General
SPHERE|Ball shape|General
STARE|Gaze fixedly|General
SUNG|Performed a song|General
VERBAL|Spoken|General
BLUNT|Not sharp|General
BRIGADE|Army unit|General
CHAMP|Winner, informally|General
CHROME|Shiny metal finish|General
CLARITY|Clearness|General
DITCH|Roadside trench|General
ESTEEM|High regard|General
GESTURE|Hand signal|General
GOSH|Mild exclamation|General
HOSTAGE|Captive|General
LAD|Young boy|General
OPT|Choose|General
REBUILD|Construct again|General
SCRAP|Leftover bit|General
SHAFT|Mine tunnel|General
SLOPE|Incline|General
STERN|Back of a ship|General
STIFF|Rigid|General
SWORN|Under oath|General
UNITE|Join together|General
ALUMNI|Graduates|General
AWHILE|For a time|General
AYE|Sailor's yes|General
BURY|Put underground|General
COD|White fish for chips|General
DISLIKE|Aversion|General
EMERGE|Come out|General
FOND|Affectionate|General
FOOLISH|Silly|General
FRY|Cook in oil|General
HEIR|Inheritor|General
MIDST|Middle|General
MISERY|Great unhappiness|General
MODULE|Unit|General
NURSERY|Baby's room|General
PLAGUE|Epidemic|General
RECRUIT|New member|General
ROGUE|Scoundrel|General
SHARPLY|Abruptly|General
BARON|Noble|General
CLUTCH|Grip|General
CONSUME|Eat up|General
GOSSIP|Idle talk|General
HAUL|Drag|General
HOLLY|Spiky festive shrub|General
IMMENSE|Huge|General
KARMA|What goes around|General
MANKIND|Humanity|General
METRIC|Measurement system|General
SHINY|Glossy|General
TEDDY|Stuffed bear|General
TERRACE|Patio|General
VERIFY|Check|General
VILLAIN|Bad guy|General
YEARLY|Annual|General
BULLY|Tormentor|General
CONSULT|Ask advice|General
DYNASTY|Ruling family|General
MARSHAL|Lawman|General
MESSY|Untidy|General
NINJA|Stealthy warrior|General
SAGA|Long story|General
SALON|Hair studio|General
SWALLOW|Gulp down|General
UNAWARE|Oblivious|General
VAGUE|Unclear|General
WEE|Tiny|General
ANTIQUE|Old collectible|General
COUPON|Discount slip|General
DUG|Excavated|General
FATIGUE|Tiredness|General
FRAGILE|Easily broken|General
FRINGE|Edge|General
FULFILL|Carry out|General
GRANITE|Hard rock|General
HARDY|Tough|General
IRONY|Unexpected twist|General
LEGION|Large army|General
LETHAL|Deadly|General
LIVELY|Energetic|General
MAID|Housekeeper|General
MINDSET|Attitude|General
PICKUP|Truck with an open bed|General
PROMPT|On time|General
RIG|Oil platform|General
RISEN|Gone up|General
STUNT|Daring feat|General
SURF|Ride waves|General
SYNC|Match up|General
THRUST|Push|General
TRILOGY|Three-part story|General
BAIT|Lure|General
CLARIFY|Explain|General
COWBOY|Ranch hand|General
DIAGRAM|Chart|General
LENGTHY|Long|General
LEVY|Tax|General
MOCK|Make fun of|General
NICHE|Wall nook|General
OBSCURE|Little known|General
RIM|Edge of a cup|General
SPINAL|Of the backbone|General
SPIRAL|Coil|General
SPIT|Roasting rod|General
TIMELY|Well timed|General
ANALYZE|Study closely|General
BRACKET|Shelf support|General
CREEP|Crawl slowly|General
DOE|Female deer|General
ENVY|Jealousy|General
EXILE|Banishment|General
GEL|Hair goo|General
GRILL|Barbecue|General
HEROIC|Brave|General
MARINA|Boat harbor|General
OUTRAGE|Anger|General
RENEWAL|Rebirth|General
SINCERE|Genuine|General
SPILL|Knock over|General
TASTY|Delicious|General
TESTIFY|Give evidence|General
TREASON|Betrayal of country|General
BOROUGH|Town district|General
CONE|Ice cream holder|General
CONVEY|Communicate|General
DECAY|Rot|General
EXPLOIT|Take advantage of|General
FLOWN|Traveled by air|General
GATEWAY|Entrance|General
IMAGERY|Pictures|General
IMPLY|Suggest|General
INLAND|Away from the coast|General
ISLE|Small island|General
NAUGHTY|Misbehaving|General
PERSIAN|Long-haired cat|General
RAMP|Slope|General
REACTOR|Nuclear plant core|General
REFUSAL|No|General
RESET|Restart|General
SAGE|Wise person|General
SHAVE|Remove whiskers|General
STARTUP|New company|General
STATUTE|Law|General
WHOLLY|Entirely|General
BROADLY|Generally|General
CALCIUM|Bone mineral|General
DECREE|Order|General
DESPAIR|Hopelessness|General
DYE|Color fabric|General
EDEN|Garden paradise|General
ENDURE|Last|General
GURU|Expert|General
HINDI|Language of India|General
HORMONE|Body messenger chemical|General
MAIDEN|Young woman|General
NAP|Short sleep|General
PARDON|Excuse|General
PREMISE|Assumption|General
REMEDY|Cure|General
REPLAY|Play again|General
SLATE|Roofing stone|General
SURGE|Sudden rush|General
TEE|Golf ball peg|General
WHOA|Stop, horse|General
ACCORD|Agreement|General
BASH|Party|General
BOYCOTT|Refuse to buy|General
CUISINE|Style of cooking|General
DOOM|Ruin|General
EXHAUST|Tire out|General
FLEE|Run away|General
GLIMPSE|Quick look|General
INTRO|Opening|General
KINDLE|Light a fire|General
MANOR|Country estate|General
MEMO|Office note|General
ROTTEN|Decayed|General
SHOTGUN|Front passenger seat call|General
SPOIL|Go bad|General
SUBURB|Outskirts of a city|General
UNDERGO|Experience|General
AMP|Guitar speaker|General
AWE|Wonder|General
CAVALRY|Horse soldiers|General
COFFIN|Burial box|General
COMBO|Combination|General
EVOLVE|Develop|General
EXPLODE|Blow up|General
FILTHY|Very dirty|General
FLUSH|Even|General
FONT|Typeface|General
GRANDPA|Grandfather|General
HAIRY|Furry|General
IRONIC|Sarcastic|General
PSYCHIC|Mind reader|General
RIVALRY|Competition|General
ROYALTY|Kings and queens|General
SEIZE|Grab|General
SPICY|Hot and peppery|General
STICKY|Gummy|General
VENT|Air opening|General
CURB|Edge of a sidewalk|General
FACTION|Group within a group|General
GAMBLE|Bet|General
HID|Concealed|General
HOPEFUL|Optimistic|General
HYGIENE|Cleanliness|General
LOUDLY|Noisily|General
MODIFY|Change|General
NEGLECT|Ignore|General
REHAB|Recovery program|General
REMAKE|New version|General
STALL|Market booth|General
STRAP|Band|General
BODILY|Physical|General
COSMIC|Of the universe|General
DISCO|Dance music|General
EXCLUDE|Leave out|General
EXEMPT|Free from|General
FORGE|Blacksmith's furnace|General
INVALID|Not valid|General
JADE|Green gemstone|General
NEWBORN|Baby|General
NOTCH|Small cut|General
OMEGA|Last Greek letter|General
PARODY|Spoof|General
PHANTOM|Ghost|General
PROM|School dance|General
QUEUE|Line of people|General
SEVENTY|Seven tens|General
SPECIFY|State exactly|General
STAB|Jab|General
VARIANT|Version|General
WHISKEY|Distilled spirit|General
ALGEBRA|Math with letters|General
ANTENNA|Signal receiver|General
BRAVO|Well done|General
DIGIT|Number from zero to nine|General
FELONY|Serious crime|General
FLINT|Spark stone|General
FLORAL|Flowery|General
LICK|Taste with the tongue|General
LITERAL|Exact|General
MEMOIR|Life story|General
MOLD|Fungus|General
PACKET|Small pack|General
PATHWAY|Trail|General
PROP|Stage object|General
RELIEVE|Ease|General
SCAR|Healed wound mark|General
SEMINAR|Class discussion|General
SOFTLY|Gently|General
STEREO|Sound system|General
CANE|Walking stick|General
CORPSE|Dead body|General
CRUELTY|Meanness|General
DIPLOMA|Graduation certificate|General
FOIL|Thin metal sheet|General
GRAM|Small weight unit|General
METRE|British meter|General
PINCH|Squeeze|General
RECKON|Suppose|General
STELLAR|Of the stars|General
TIGHTLY|Firmly|General
TURF|Grass|General
TWITCH|Jerk|General
ARK|Noah's boat|General
ATTACH|Fasten|General
BIND|Tie up|General
CUE|Signal|General
EIGHTY|Eight tens|General
FINITE|Limited|General
GALLON|Four quarts|General
GLUCOSE|Blood sugar|General
HALO|Angel's ring|General
IDEALLY|In a perfect world|General
LATERAL|Sideways|General
LENT|Loaned|General
MERGE|Combine|General
MESH|Net|General
MORTAR|Brick glue|General
NAIVE|Innocent|General
PYRAMID|Egyptian tomb|General
RIGID|Stiff|General
SELFIE|Self-portrait photo|General
TEMP|Short-term worker|General
TEXTILE|Fabric|General
UNSURE|Uncertain|General
VIOLATE|Break a rule|General
BAGGAGE|Luggage|General
BOUNTY|Reward|General
CERAMIC|Pottery|General
CLERGY|Priests|General
COLA|Fizzy drink|General
COMA|Deep unconsciousness|General
ECOLOGY|Study of environments|General
GROOVE|Rhythm|General
NOD|Head bob|General
OFFLINE|Not connected|General
PALETTE|Painter's board|General
POTENT|Powerful|General
SALTY|Briny|General
SERUM|Medicinal fluid|General
STRAY|Wandering animal|General
SUNK|Below water|General
THIRSTY|Needing a drink|General
TURBO|Engine booster|General
UPRIGHT|Vertical|General
VAIN|Conceited|General
VANITY|Pride|General
ANALOG|Not digital|General
AROSE|Came up|General
ASTHMA|Breathing condition|General
COIL|Spiral|General
DILEMMA|Tough choice|General
EXCEL|Do very well|General
FLEX|Bend|General
HOSE|Garden tube|General
NOTIFY|Tell|General
NULL|Void|General
PACT|Agreement|General
PATRIOT|Lover of country|General
PATRON|Customer|General
PROXY|Stand-in|General
REGAIN|Get back|General
RENEW|Restore|General
RETRO|Old-fashioned|General
REVOLT|Uprising|General
RUMOR|Gossip|General
SHRINE|Holy place|General
SHRINK|Get smaller|General
SORROW|Grief|General
THIGH|Upper leg|General
THRIVE|Flourish|General
TROLL|Bridge-dwelling monster|General
UNPAID|Owed|General
YEN|Japanese money|General
AMINO|___ acid|General
APPAREL|Clothing|General
BRACE|Support|General
CAPTION|Picture label|General
CHOKE|Gag|General
CLASSY|Elegant|General
CONDEMN|Denounce|General
DELUXE|Luxurious|General
EMPATHY|Understanding|General
GREASE|Oil|General
IMPULSE|Urge|General
MOTTO|Slogan|General
ONSET|Start|General
PETROL|Gasoline, in Britain|General
PIXEL|Screen dot|General
PROSE|Ordinary writing|General
RANG|Called on the phone|General
RAZOR|Shaving blade|General
SLOGAN|Catchphrase|General
STRIVE|Try hard|General
THRILL|Excitement|General
TOW|Pull a car|General
ACCUSE|Blame|General
AMPLE|Plenty|General
ANALOGY|Comparison|General
APEX|Peak|General
BINGO|Number-calling game|General
CORK|Bottle stopper|General
CUBIC|Three-dimensional|General
FUNK|Groovy music|General
HOURLY|Every hour|General
MACRO|Large scale|General
NINETY|Nine tens|General
POD|Pea case|General
SALUTE|Military greeting|General
SHADY|Not sunny|General
SLACK|Loose|General
SLICK|Slippery|General
TACTIC|Strategy|General
THEOREM|Proven math idea|General
TORE|Ripped|General
TRACT|Area of land|General
VISTA|View|General
VOGUE|Fashion|General
WILDLY|Uncontrollably|General
ADORE|Love|General
AKIN|Related|General
APPOINT|Name to a post|General
BEWARE|Watch out|General
CAPSULE|Pill|General
CAPTIVE|Prisoner|General
CRISP|Crunchy|General
DEPLOY|Spread out|General
FIN|Fish part|General
FLORA|Plants|General
GAMMA|Third Greek letter|General
GAZE|Look steadily|General
GENOME|Full set of genes|General
HAIRCUT|Trim|General
HUSTLE|Hurry|General
JUICY|Succulent|General
MOODY|Temperamental|General
ORACLE|Prophet|General
OVERLAP|Cover partly|General
PEEK|Quick look|General
PRANK|Practical joke|General
ROT|Decay|General
SANK|Went under|General
SPEAR|Lance|General
STAIN|Mark|General
STYLISH|Fashionable|General
TRENCH|Ditch|General
WRATH|Anger|General
ZEN|Calm|General
AIDE|Assistant|General
APT|Fitting|General
AVATAR|Online persona|General
FALLOUT|Aftermath|General
GRIM|Bleak|General
LASTLY|Finally|General
MART|Market|General
MIDWAY|Halfway|General
MOIST|Damp|General
MONARCH|King or queen|General
PERSONA|Image|General
PLAQUE|Wall plate|General
POETIC|Lyrical|General
PREACH|Sermonize|General
PURITY|Cleanness|General
REALISM|Truthfulness|General
SCOOP|Ice cream ball|General
SCRUB|Clean hard|General
SHIN|Front of the leg|General
TITAN|Giant|General
TRAITOR|Betrayer|General
TROOP|Group of soldiers|General
DEFECT|Flaw|General
DROWN|Sink|General
DURABLE|Long-lasting|General
GIN|Juniper spirit|General
PULP|Mash|General
RANSOM|Payment for release|General
REEL|Fishing spool|General
RESTART|Begin again|General
REVIVE|Bring back|General
SCENERY|Landscape|General
SLEEPY|Drowsy|General
STAPLE|Paper fastener|General
STRAND|Thread|General
SUSPEND|Hang|General
BAKERY|Bread shop|General
BORNE|Carried|General
CHAOTIC|Wild|General
CITE|Quote|General
CONFUSE|Puzzle|General
COWARD|Chicken|General
DENT|Small hollow|General
DEPART|Leave|General
DUSTY|Covered in dust|General
FIXTURE|Permanent fitting|General
GALA|Celebration|General
GLADLY|Happily|General
GOVERN|Rule|General
GRADUAL|Slow|General
INTERN|Trainee|General
LAG|Fall behind|General
LURE|Bait|General
NOISY|Loud|General
RANT|Rave|General
RASH|Hasty|General
REPLICA|Copy|General
RESIDE|Live|General
SANE|Rational|General
SAVIOR|Rescuer|General
SCENIC|Picturesque|General
SIP|Small drink|General
SPUN|Twirled|General
UNSAFE|Dangerous|General
VERGE|Edge|General
VIBRANT|Lively|General
ACNE|Skin breakouts|General
ASSIGN|Allocate|General
BREWERY|Beer factory|General
DAYTIME|Hours of light|General
DEMISE|Death|General
DIRE|Terrible|General
EXTINCT|Died out|General
FORBID|Ban|General
HARE|Long-eared runner|General
MANLY|Masculine|General
MORALE|Team spirit|General
MUTE|Silent|General
NERD|Bookish type|General
NOVELTY|Newness|General
OXIDE|Rust compound|General
REMARK|Comment|General
REPAY|Pay back|General
ROUGE|Blush|General
SHOVE|Push|General
SPUR|Cowboy's heel prod|General
TILT|Lean|General
TRIVIAL|Unimportant|General
ARTERY|Blood vessel|General
DECOR|Interior design|General
DUEL|Fight between two|General
EVENLY|Equally|General
FUZZY|Blurry|General
GOTHIC|Dark and dramatic|General
GRENADE|Hand bomb|General
HAMLET|Small village|General
HELM|Ship's wheel|General
KIN|Relatives|General
OPTIC|Of the eye|General
POSTURE|Stance|General
REFRESH|Renew|General
SALVAGE|Rescue|General
SAMURAI|Japanese warrior|General
SATIRE|Mockery|General
SEAFOOD|Fish and shellfish|General
SLASH|Cut|General
SPEEDY|Fast|General
SWAY|Rock|General
TORQUE|Twisting force|General
VACANCY|Opening|General
BATON|Relay stick|General
BREAKUP|Split|General
BREW|Make tea|General
COCOA|Hot chocolate|General
COVE|Small bay|General
COZY|Snug|General
DREAD|Fear|General
DUB|Add voices|General
DUMMY|Mannequin|General
EXPO|Exhibition|General
FLANK|Side|General
FLARE|Signal flame|General
MILEAGE|Distance traveled|General
MUTANT|Changed creature|General
NEON|Glowing gas|General
NUN|Convent sister|General
PILLAR|Column|General
PUP|Young dog|General
QUERY|Question|General
RIFT|Split|General
SMACK|Slap|General
STITCH|Sewing loop|General
SULTAN|Muslim ruler|General
SWELL|Grow larger|General
SYMPTOM|Sign of illness|General
ALIGN|Line up|General
AMNESTY|Pardon|General
ATOP|On top of|General
AWAIT|Wait for|General
CACHE|Hidden store|General
COMFY|Comfortable|General
CONDO|Apartment unit|General
DRASTIC|Extreme|General
EDIBLE|Safe to eat|General
ENDORSE|Approve|General
FAX|Old document sender|General
FLICK|Snap|General
FUNKY|Groovy|General
GAG|Joke|General
GILL|Fish breathing organ|General
HASH|Chopped meat dish|General
HYDRO|Water power|General
INSPECT|Examine|General
LAUREL|Victory wreath|General
LYRIC|Song words|General
PARADOX|Contradiction|General
PLEAD|Beg|General
PODIUM|Speaker's stand|General
PORTRAY|Depict|General
RITE|Ritual|General
RUM|Pirate's drink|General
SAFARI|Wildlife trip|General
SELDOM|Rarely|General
SOY|Bean sauce|General
TURBINE|Spinning engine|General
UNLUCKY|Unfortunate|General
WARDEN|Prison boss|General
WARP|Twist|General
WOMB|Uterus|General
ALPINE|Mountainous|General
AMBIENT|Surrounding|General
AQUATIC|Of water|General
ASSERT|Declare|General
DEBIT|Bank card|General
DIM|Faint|General
FAULTY|Defective|General
FERTILE|Fruitful|General
FEUD|Long quarrel|General
FUSE|Melt together|General
HUMANE|Kind|General
LAWFUL|Legal|General
LOOSELY|Not tightly|General
LUNA|Moon goddess|General
MANTLE|Cloak|General
MASCOT|Team symbol|General
PEASANT|Farm laborer|General
PRESUME|Assume|General
REBUILT|Constructed again|General
RIDDEN|Traveled on|General
SARCASM|Biting irony|General
TALLY|Count|General
VALE|Valley|General
VASTLY|Greatly|General
VILE|Disgusting|General
WISELY|Sensibly|General
BALE|Hay bundle|General
CAVITY|Tooth hole|General
CHAP|Fellow|General
CRANK|Handle to turn|General
DARN|Mend socks|General
DISGUST|Revulsion|General
FACTUAL|True|General
FAMINE|Food shortage|General
FREEWAY|Highway|General
FRESHLY|Newly|General
GAZETTE|Newspaper|General
GEEK|Tech enthusiast|General
GRANNY|Grandma|General
HOMAGE|Tribute|General
INVADE|Attack|General
LINEN|Bed sheets|General
LOOKOUT|Watchman|General
NOUN|Person, place or thing|General
PAYDAY|When wages arrive|General
PLATEAU|High flat land|General
RESIN|Tree sap|General
ROTARY|Rotating|General
RUSTY|Corroded|General
SCARCE|Rare|General
SOAK|Drench|General
STINT|Period of work|General
STOREY|Floor of a building|General
UNSEEN|Invisible|General
UTMOST|Greatest|General
WEARY|Tired|General
AGONY|Pain|General
ALLERGY|Sneezy reaction|General
ATTAIN|Achieve|General
BINGE|Overindulge|General
OVERDUE|Past the deadline|General
PAYABLE|Owed|General
PIVOT|Turn on a point|General
PIVOTAL|Crucial|General
PROVOKE|Stir up|General
SURNAME|Family name|General
ARBOR|Shady garden bower|General
ATTIRE|Clothing|General
AXLE|Wheel rod|General
BITTEN|Nipped|General
BRAG|Boast|General
CATCHY|Easy to remember|General
CHEQUE|British check|General
DINE|Eat dinner|General
EAGERLY|Keenly|General
FLAP|Wave up and down|General
GLEE|Delight|General
LAPSE|Slip|General
LOGIN|Sign-in|General
LOOT|Plunder|General
MIMIC|Copy|General
MINDFUL|Aware|General
MURAL|Wall painting|General
MYRIAD|Countless|General
NASAL|Of the nose|General
NEATLY|Tidily|General
ODOR|Smell|General
PLUNGE|Dive|General
RADIANT|Glowing|General
REMORSE|Regret|General
SANITY|Soundness of mind|General
SHUFFLE|Mix cards|General
SKYLINE|City silhouette|General
SLAB|Thick slice|General
TARIFF|Import tax|General
TECHNO|Electronic dance music|General
TRANCE|Daze|General
WEAKEN|Make feeble|General
WEBCAM|Computer camera|General
ABOLISH|Do away with|General
AMMO|Bullets|General
ANYHOW|In any case|General
AUDITOR|Account checker|General
CAMEO|Brief appearance|General
CONCEDE|Admit defeat|General
CONVENT|Nuns' home|General
DEARLY|Very much|General
ENVOY|Diplomat|General
FUNGI|Mushrooms and molds|General
IMPLANT|Insert|General
INNATE|Inborn|General
KEYNOTE|Main speech|General
NIGHTLY|Every night|General
NOIR|Dark film genre|General
PIANIST|Piano player|General
PLACEBO|Sugar pill|General
REVISE|Edit|General
SCALP|Skin of the head|General
SQUAT|Crouch|General
SUBLIME|Glorious|General
UPFRONT|In advance|General
WHARF|Pier|General
WRESTLE|Grapple|General
ANOMALY|Oddity|General
ASPIRE|Aim high|General
BREADTH|Width|General
CASCADE|Waterfall|General
CHAR|Scorch|General
CLEANSE|Purify|General
CRATE|Wooden box|General
CRAVE|Long for|General
EDDY|Swirl of water|General
ELUSIVE|Hard to catch|General
FUNNEL|Cone for pouring|General
GRAFT|Join plant parts|General
GRUMPY|Cranky|General
LEASH|Dog lead|General
MERMAID|Sea maiden|General
NANO|Very small|General
ONSTAGE|In front of the audience|General
ORDEAL|Trial|General
PISTON|Engine plunger|General
REGGAE|Jamaican music|General
RETHINK|Reconsider|General
REWRITE|Redo a text|General
RODEO|Cowboy contest|General
SHIRE|County|General
SLIT|Narrow cut|General
SWUNG|Moved back and forth|General
TABOO|Forbidden|General
TRENDY|Fashionable|General
TRIVIA|Quiz facts|General
VORTEX|Whirlpool|General
ADVERT|Ad|General
ANNOY|Irritate|General
BOREDOM|Dullness|General
BRUNCH|Late breakfast|General
CLEANUP|Tidying|General
COMPOSE|Write music|General
CONCISE|Brief|General
GARLAND|Wreath|General
GRAIL|Sought-after cup|General
IMMORAL|Wrong|General
LINEAGE|Ancestry|General
MARTYR|Sufferer for a cause|General
ONWARD|Forward|General
PECK|Bird's tap|General
PLANK|Board|General
PLIGHT|Predicament|General
REJOICE|Celebrate|General
ROAM|Wander|General
SERPENT|Snake|General
SIREN|Alarm|General
SMEAR|Smudge|General
SNOWY|Covered in snow|General
STALK|Plant stem|General
STINK|Bad smell|General
STORMY|Tempestuous|General
SUFFICE|Be enough|General
SWAT|Slap at a fly|General
SWINE|Pigs|General
WRONGLY|Incorrectly|General
AUDIBLE|Can be heard|General
BEEP|Short electronic tone|General
BLATANT|Obvious|General
BOON|Blessing|General
BRAT|Spoiled child|General
BUNK|Bed in a stack|General
CANDID|Frank|General
DISCORD|Disagreement|General
DORSAL|Of the back, like a shark's fin|General
ENROLL|Sign up|General
GASP|Sharp breath|General
GLITCH|Small malfunction|General
GREASY|Oily|General
INLET|Small bay|General
LIEU|In ___ of (instead of)|General
LOCH|Scottish lake|General
LOTION|Skin cream|General
MAYHEM|Chaos|General
QUAKE|Tremble|General
RADIAL|Spreading from the center|General
RECAP|Summary|General
REGENT|Acting ruler|General
SHAKY|Wobbly|General
SHAM|Fake|General
STATURE|Height|General
STEWARD|Manager|General
STOUT|Dark beer, or sturdy|General
STUMP|Tree base|General
TOPICAL|Current|General
UNEASY|Nervous|General
UNFOLD|Open out|General
BERTH|Ship's bed|General
CARDIO|Heart workout|General
CLUMSY|Awkward|General
DAFT|Silly|General
DULY|Properly|General
DUSK|Twilight|General
FRENZY|Wild excitement|General
INJECT|Give a shot|General
JUBILEE|Anniversary celebration|General
KINETIC|Of motion|General
MANIA|Craze|General
ORDERLY|Neat|General
ORIENT|Find your bearings|General
OUTSET|Beginning|General
PARRY|Block a blow|General
RECLAIM|Take back|General
REFLEX|Automatic reaction|General
REMATCH|Second contest|General
RUBBLE|Broken stone|General
SEAM|Stitched line|General
SNIFF|Smell|General
SOLUBLE|Dissolvable|General
SOLVENT|Dissolving liquid|General
STURDY|Strong|General
SWARM|Crowd of bees|General
TERRA|Earth, in Latin|General
TORPEDO|Underwater missile|General
TROLLEY|Shopping cart|General
WROUGHT|Shaped, like iron|General
ABBOT|Monastery head|General
AQUA|Blue-green|General
ASPEN|Quaking tree|General
BLEAK|Dreary|General
CHOW|Food, informally|General
CHUBBY|Plump|General
CREAMY|Smooth and rich|General
ENACT|Pass into law|General
GLOSSY|Shiny|General
GRIT|Courage|General
HOUND|Hunting dog|General
ILLICIT|Unlawful|General
KARAOKE|Sing-along entertainment|General
LIMP|Floppy|General
LUNATIC|Madman|General
LYRICAL|Songlike|General
MEAD|Honey wine|General
MIGRATE|Move seasonally|General
MILDLY|Slightly|General
MOURN|Grieve|General
MUNDANE|Ordinary|General
PENDANT|Necklace charm|General
PETITE|Small|General
RUMBLE|Low rolling sound|General
SALOON|Wild West bar|General
SHACK|Hut|General
STALE|Not fresh|General
STERILE|Germ-free|General
STRIDE|Long step|General
SULFUR|Yellow element|General
TORRENT|Rush of water|General
TRAINEE|Learner|General
TROUGH|Feeding box|General
TUMMY|Belly|General
UNJUST|Unfair|General
WHACK|Hit|General
ACRYLIC|Paint type|General
ASCENT|Climb|General
BETRAY|Double-cross|General
BRUTE|Beast|General
CHIEFLY|Mainly|General
CORONA|Sun's halo|General
COSPLAY|Costume play|General
DEFY|Disobey|General
DEVOID|Lacking|General
DIVA|Opera star|General
DIVERT|Redirect|General
FACADE|Front of a building|General
FLEA|Jumping pest|General
FROZE|Turned to ice|General
HANDBAG|Purse|General
HEMP|Rope fiber|General
HITCH|Snag|General
INVERSE|Opposite|General
LAVISH|Extravagant|General
MIDLAND|Interior region|General
NYLON|Synthetic fabric|General
OZONE|Protective layer gas|General
PSYCHE|Mind|General
REOPEN|Open again|General
ROTOR|Spinning blade|General
STANDBY|Backup|General
STUMBLE|Trip|General
THEREIN|In that|General
TURRET|Small tower|General
VOODOO|Folk magic|General
AGILE|Nimble|General
AWFULLY|Very|General
BOUQUET|Bunch of flowers|General
COARSE|Rough|General
COMPUTE|Calculate|General
COOP|Chicken house|General
CROOK|Thief|General
DEPICT|Show|General
DORMANT|Inactive|General
EMULATE|Imitate|General
EVASION|Avoidance|General
FILTH|Dirt|General
FOLIAGE|Leaves|General
HOOP|Basketball ring|General
HUBBY|Husband, informally|General
LEDGE|Shelf|General
MALT|Grain for brewing|General
NOVICE|Beginner|General
PARITY|Equality|General
PRUDENT|Wise|General
RELIANT|Dependent|General
RIPPLE|Small wave|General
SOLEMN|Serious|General
SPRUNG|Leapt|General
TORSO|Trunk of the body|General
TUMBLE|Fall|General
UNLEASH|Release|General
UNTRUE|False|General
ZODIAC|Star sign circle|General
ARSON|Setting fires|General
BARREN|Bare and lifeless|General
BRIBERY|Paying off|General
COHORT|Group|General
CUDDLE|Snuggle|General
CULPRIT|Wrongdoer|General
EMBARK|Set out|General
FIANCE|Bride-to-be's partner|General
HOODIE|Hooded sweatshirt|General
INSURE|Cover against loss|General
JOYFUL|Happy|General
KICKOFF|Start of a match|General
LATEX|Rubber|General
MAMMOTH|Huge|General
MATCHUP|Pairing|General
MODEM|Internet box|General
MOTIF|Pattern|General
PAPAL|Of the pope|General
PERIL|Danger|General
POSH|Fancy|General
RAMPAGE|Wild run|General
REBIRTH|Renewal|General
RETINA|Back of the eye|General
RIFF|Guitar phrase|General
SCRAPE|Scratch|General
SHEAR|Clip a sheep|General
SHERRY|Fortified wine|General
SMILEY|Happy face|General
STRIFE|Conflict|General
STYLIST|Hairdresser|General
THRIFT|Frugality|General
ARIA|Opera solo|General
BARRAGE|Bombardment|General
COCKY|Arrogant|General
DEACON|Church officer|General
EDGY|Nervous|General
EVADE|Escape|General
FREAKY|Weird|General
FUTILE|Useless|General
GLACIAL|Icy|General
GLOOMY|Dark|General
GRITTY|Sandy|General
HEIST|Robbery|General
HOBBIT|Small fantasy hero|General
HOTLINE|Help phone line|General
MAGNUM|Large wine bottle|General
MARTIAN|From Mars|General
MAXIM|Saying|General
MISTY|Foggy|General
OCEANIC|Of the ocean|General
OUTPOST|Remote base|General
PEEP|Look quickly|General
PINKY|Little finger|General
PREFACE|Introduction|General
REBORN|Born again|General
REDDISH|Slightly red|General
REPRINT|Print again|General
SOAR|Fly high|General
STAMINA|Endurance|General
UTOPIA|Perfect society|General
VANISH|Disappear|General
VISIBLY|Noticeably|General
ABRUPT|Sudden|General
ACRONYM|Initial-letter word|General
BULLDOG|Stocky dog breed|General
CLERIC|Religious leader|General
COMEDIC|Funny|General
COMPILE|Gather|General
COUGAR|Mountain lion|General
DECEIVE|Mislead|General
DITTO|Same again|General
ELEVATE|Raise|General
GLAND|Body organ that secretes|General
GOTCHA|Caught you|General
HEARTY|Warm and filling|General
IMPRINT|Mark|General
INFANCY|Babyhood|General
INQUIRE|Ask|General
PILGRIM|Pious traveler|General
PLAINLY|Clearly|General
RESENT|Begrudge|General
SHORTEN|Make shorter|General
SLIME|Goo|General
SPARKLE|Glitter|General
SPAWN|Fish eggs|General
WALTZ|Ballroom dance|General
ANGUISH|Agony|General
ARID|Dry|General
BANDIT|Outlaw|General
BAZAAR|Market|General
BUILDUP|Accumulation|General
CONTOUR|Outline|General
CRISPY|Crunchy|General
CURFEW|Time to be home|General
DISCARD|Throw away|General
ENLIST|Join up|General
HASTE|Hurry|General
INWARD|Toward the inside|General
LESSEN|Reduce|General
LOOSEN|Untighten|General
MIDDAY|Noon|General
MOAN|Groan|General
NONSTOP|Continuous|General
OATMEAL|Porridge|General
OPAQUE|Not see-through|General
PIGMENT|Coloring|General
REIN|Horse strap|General
RELIC|Ancient object|General
REUNITE|Bring together again|General
REUSE|Use again|General
ROADWAY|Street|General
RUSTIC|Countrified|General
SETBACK|Obstacle|General
SIZABLE|Large|General
SPARTAN|Austere|General
STUN|Daze|General
TART|Fruit pastry|General
UNDONE|Untied|General
UNHEARD|Not heard|General
VICAR|Parish priest|General
WEEP|Cry|General
WOKEN|Awakened|General
AMMONIA|Pungent cleaner|General
ARCHAIC|Ancient|General
CENSOR|Remove objectionable parts|General
EXERT|Apply force|General
FEUDAL|Medieval land system|General
FUMBLE|Drop the ball|General
GLARE|Harsh light|General
GOURMET|Food connoisseur|General
HEFTY|Heavy|General
HERBAL|Of herbs|General
HIPPIE|Flower child|General
HUMP|Camel's bump|General
ITCH|Need to scratch|General
LATTICE|Crisscross frame|General
OVERRUN|Swarm over|General
PASTURE|Grazing field|General
PAYLOAD|Cargo|General
PAYOUT|Payment|General
RARITY|Unusual thing|General
REVISIT|Return to|General
SLUMP|Decline|General
SOFTEN|Make softer|General
SPARSE|Thin|General
SUCTION|Vacuum pull|General
TORMENT|Suffering|General
TYRANT|Cruel ruler|General
WREATH|Door garland|General
AFAR|From a distance|General
AWAKEN|Rouse|General
AZURE|Sky blue|General
BEDSIDE|Next to the bed|General
BONNET|Old-fashioned hat|General
CADET|Trainee officer|General
CATFISH|Whiskered fish|General
COLLAGE|Cut-and-paste art|General
CRAZE|Fad|General
DELI|Sandwich shop|General
ENAMEL|Tooth coating|General
GEESE|Honking birds|General
HERESY|Unorthodox belief|General
ICEBERG|Floating ice mass|General
IGNITE|Set alight|General
LIGHTEN|Make brighter|General
MASONRY|Stonework|General
MOOR|Heath|General
OILY|Greasy|General
PALATE|Sense of taste|General
PARKWAY|Scenic road|General
PHONY|Fake|General
RATTLE|Baby's toy|General
RECYCLE|Reuse waste|General
REPENT|Feel sorry|General
REVERT|Go back|General
SALIVA|Spit|General
SLAY|Defeat a dragon|General
SYNTH|Keyboard instrument|General
TAKEOFF|Plane's departure|General
TAXABLE|Subject to tax|General
ACIDIC|Sour|General
AMNESIA|Memory loss|General
ANGRILY|In a rage|General
ASPIRIN|Pain pill|General
BARD|Poet|General
BURGLAR|Housebreaker|General
COUPE|Two-door car|General
DEEM|Consider|General
DEVOUT|Pious|General
EBONY|Black wood|General
EMBRYO|Early organism|General
ERRATIC|Unpredictable|General
FANG|Snake's tooth|General
FIESTA|Party|General
FOLLY|Foolishness|General
INFLICT|Impose|General
INHIBIT|Hold back|General
"""
