// Original word list and clues written for this app.
// Format: WORD|Clue|Category  (one entry per line, WORD is A–Z only)
// Add entries freely: the generator and word search pick them up automatically.

let wordBankRaw = """
OCEAN|Vast body of salt water|Nature
RIVER|Flowing freshwater path to the sea|Nature
FOREST|Large area thick with trees|Nature
DESERT|Dry, sandy region with little rain|Nature
VALLEY|Low land between hills|Nature
ISLAND|Land surrounded by water|Nature
CANYON|Deep gorge carved by a river|Nature
MEADOW|Grassy field full of wildflowers|Nature
GLACIER|Slow-moving river of ice|Nature
VOLCANO|Mountain that may erupt|Nature
PEBBLE|Small smooth stone|Nature
BREEZE|Gentle wind|Nature
LAGOON|Shallow pool cut off from the sea|Nature
CLIFF|Steep rock face|Nature
MOSS|Soft green growth on shady rocks|Nature
FERN|Leafy plant that grows from spores|Nature
CAVE|Hollow in a hillside|Nature
DUNE|Hill of wind-blown sand|Nature
MARSH|Soggy wetland|Nature
PRAIRIE|Wide grassland|Nature
SPRING|Season of blossoms, or a water source|Nature
ACORN|Seed of an oak|Nature
PETAL|Colorful part of a flower|Nature
SUMMIT|Highest point of a mountain|Nature
TIDE|Daily rise and fall of the sea|Nature
WILLOW|Tree with drooping branches|Nature
OTTER|Playful river swimmer that floats on its back|Animals
BADGER|Striped burrowing mammal|Animals
FALCON|Swift hunting bird|Animals
PENGUIN|Flightless bird that waddles on ice|Animals
GIRAFFE|Tallest land animal|Animals
DOLPHIN|Clever, clicking sea mammal|Animals
TURTLE|Reptile that carries its home|Animals
RABBIT|Long-eared hopper|Animals
SPARROW|Small brown songbird|Animals
WALRUS|Tusked Arctic sea mammal|Animals
BEAVER|Dam-building rodent|Animals
LIZARD|Scaly sunbather|Animals
KOALA|Eucalyptus-munching tree dweller|Animals
CAMEL|Desert animal with a hump|Animals
HERON|Long-legged wading bird|Animals
MOOSE|Antlered giant of northern woods|Animals
PANDA|Black-and-white bamboo eater|Animals
ZEBRA|Striped grazer of the savanna|Animals
EAGLE|Large bird of prey|Animals
LLAMA|Woolly pack animal of the Andes|Animals
HORSE|Animal with a mane and hooves|Animals
SNAIL|Slow mover with a spiral shell|Animals
OWL|Night bird that hoots|Animals
EEL|Snakelike fish|Animals
ELK|Large deer|Animals
YAK|Shaggy ox of the mountains|Animals
EMU|Big flightless bird|Animals
ANT|Tiny worker in a colony|Animals
BEE|Buzzing honey maker|Animals
HAMSTER|Pet with cheek pouches|Animals
BREAD|Baked loaf|Food
CHEESE|Dairy food that may be aged|Food
PASTA|Noodles from Italy|Food
TOMATO|Red fruit used in sauces|Food
ONION|Layered bulb that can bring tears|Food
GARLIC|Pungent bulb with cloves|Food
LEMON|Sour yellow citrus|Food
MANGO|Sweet tropical stone fruit|Food
CARROT|Orange root vegetable|Food
PEPPER|Spicy seasoning or bell-shaped vegetable|Food
HONEY|Sweet syrup from hives|Food
WAFFLE|Grid-patterned breakfast treat|Food
COOKIE|Small sweet baked snack|Food
OLIVE|Small fruit pressed for oil|Food
SALAD|Bowl of mixed greens|Food
BUTTER|Spread churned from cream|Food
MUFFIN|Cup-shaped baked good|Food
PICKLE|Cucumber kept in brine|Food
CELERY|Crunchy stalk vegetable|Food
RAISIN|Dried grape|Food
PEACH|Fuzzy summer fruit|Food
OATS|Grain for porridge|Food
RICE|Staple grain served steamed|Food
SOUP|Hot dish eaten with a spoon|Food
PEA|Small green pod seed|Food
FIG|Soft fruit with tiny seeds|Food
EGG|Breakfast item laid by a hen|Food
TEA|Drink brewed from leaves|Food
PIE|Dessert with a crust|Food
YAM|Starchy root vegetable|Food
KETTLE|Pot for boiling water|Home
PILLOW|Soft headrest for sleeping|Home
CARPET|Floor covering|Home
WINDOW|Glass pane in a wall|Home
LADDER|Climbing tool with rungs|Home
MIRROR|Reflective glass|Home
CANDLE|Wax light with a wick|Home
BLANKET|Warm bed covering|Home
DRAWER|Sliding storage box in a dresser|Home
SHELF|Flat board for books|Home
TOWEL|Cloth for drying off|Home
SOFA|Comfy couch|Home
LAMP|Light on a table|Home
DOOR|Way into a room|Home
ROOF|Top of a house|Home
OVEN|Kitchen appliance for baking|Home
SINK|Basin with a faucet|Home
BROOM|Sweeping tool|Home
CLOCK|Device that tells time|Home
CHAIR|Seat with a back|Home
TABLE|Furniture for meals|Home
STAIRS|Steps between floors|Home
GARDEN|Yard area for plants|Home
KEY|It unlocks a door|Home
MAT|Rug at the entrance|Home
CUP|Mug for a drink|Home
PAN|Flat cooking vessel|Home
BED|Furniture for sleep|Home
ATOM|Tiny building block of matter|Science
MAGNET|Object that attracts iron|Science
ORBIT|Path around a planet or star|Science
PLANET|World circling a star|Science
COMET|Icy visitor with a glowing tail|Science
GRAVITY|Force that keeps us grounded|Science
ENERGY|Capacity to do work|Science
FOSSIL|Ancient remains preserved in rock|Science
PRISM|Glass that splits light into colors|Science
OXYGEN|Gas we need to breathe|Science
CARBON|Element in all living things|Science
LASER|Focused beam of light|Science
ROBOT|Programmable machine helper|Science
GALAXY|Huge system of stars|Science
METEOR|Shooting star|Science
LENS|Curved glass that focuses light|Science
CELL|Basic unit of life|Science
GENE|Unit of heredity|Science
ION|Charged particle|Science
SOLAR|Relating to the sun|Science
ROCKET|Vehicle launched into space|Science
VECTOR|Quantity with size and direction|Science
SOCCER|Game played with feet and a round ball|Sports
TENNIS|Racket sport played over a net|Sports
HOCKEY|Game with sticks and a puck|Sports
GOLF|Sport of clubs and holes|Sports
RUGBY|Contact sport with an oval ball|Sports
SKIING|Gliding down snowy slopes|Sports
ROWING|Sport with oars and a boat|Sports
KARATE|Martial art of strikes and kicks|Sports
ARCHERY|Sport with a bow and arrows|Sports
CYCLING|Racing on two wheels|Sports
SURFING|Riding ocean waves on a board|Sports
BOXING|Sport fought with padded gloves|Sports
DIVING|Plunging gracefully into a pool|Sports
TEAM|Group playing together|Sports
GOAL|Point scored in many sports|Sports
COACH|Person who trains athletes|Sports
MEDAL|Prize for placing in a race|Sports
RACE|Contest of speed|Sports
SCORE|Tally of points|Sports
REFEREE|Official who enforces the rules|Sports
TROPHY|Cup awarded to winners|Sports
PIANO|Instrument with black and white keys|Music
GUITAR|Six-stringed instrument|Music
VIOLIN|Bowed string instrument held under the chin|Music
DRUM|Percussion instrument you strike|Music
FLUTE|Woodwind played sideways|Music
TRUMPET|Brass instrument with valves|Music
CHORUS|Group of singers|Music
MELODY|Tune you can hum|Music
RHYTHM|Musical beat pattern|Music
TEMPO|Speed of a piece of music|Music
OPERA|Drama set to music|Music
BANJO|Twangy string instrument|Music
CELLO|Large bowed string instrument|Music
HARP|Instrument with many plucked strings|Music
NOTE|Single musical sound|Music
SONG|Words set to music|Music
BAND|Group of musicians|Music
LYRICS|Words of a song|Music
CHORD|Several notes played together|Music
ALTO|Low female singing voice|Music
SOLO|Performance by one person|Music
TICKET|Pass for a train or show|Travel
PASSPORT|Document for crossing borders|Travel
LUGGAGE|Bags packed for a trip|Travel
AIRPORT|Place where planes take off|Travel
HOTEL|Place to stay overnight|Travel
VOYAGE|Long journey by sea|Travel
COMPASS|Tool that points north|Travel
MAP|Chart for finding your way|Travel
TRAIN|Vehicle that runs on rails|Travel
CRUISE|Vacation on a big ship|Travel
TOURIST|Sightseeing visitor|Travel
CABIN|Small wooden lodge|Travel
JOURNEY|Trip from one place to another|Travel
SUITCASE|Case for clothes on a trip|Travel
BRIDGE|Structure that crosses a river|Travel
HARBOR|Sheltered place for boats|Travel
CAMERA|Device for vacation photos|Travel
TENT|Shelter for camping|Travel
ROAD|Paved route for cars|Travel
SKY|Blue expanse overhead|Weather
RAIN|Water falling from clouds|Weather
SNOW|Frozen flakes from the sky|Weather
CLOUD|White puff in the sky|Weather
STORM|Wild weather with wind and rain|Weather
THUNDER|Boom after lightning|Weather
RAINBOW|Arc of colors after rain|Weather
FROST|Icy coating on a cold morning|Weather
SUNNY|Bright and clear|Weather
WINDY|Breezy enough to fly a kite|Weather
FOG|Low cloud that hides the view|Weather
HAIL|Balls of ice from a storm|Weather
SLEET|Mix of rain and ice|Weather
DRIZZLE|Light rain|Weather
TORNADO|Twisting funnel of wind|Weather
CLIMATE|Long-term weather pattern|Weather
HEAT|Warmth, sometimes in waves|Weather
MIST|Fine spray in the air|Weather
CHILL|Sudden cold feeling|Weather
HAND|It has five fingers|Body
FOOT|It wears a shoe|Body
KNEE|Joint in the middle of the leg|Body
ELBOW|Joint in the middle of the arm|Body
SHOULDER|Joint at the top of the arm|Body
HEART|Organ that pumps blood|Body
LUNG|Organ for breathing|Body
BRAIN|Organ for thinking|Body
THUMB|Short, wide finger|Body
ANKLE|Joint above the foot|Body
WRIST|Joint where a watch goes|Body
NOSE|Organ for smelling|Body
EAR|Organ for hearing|Body
EYE|Organ for seeing|Body
CHIN|Bottom of the face|Body
LIP|Edge of the mouth|Body
TOE|Digit on a foot|Body
SPINE|Backbone|Body
MUSCLE|Tissue that flexes|Body
RED|Color of a ripe strawberry|Colors
BLUE|Color of a clear sky|Colors
GREEN|Color of grass|Colors
YELLOW|Color of a banana|Colors
ORANGE|Color of a pumpkin|Colors
PURPLE|Mix of red and blue|Colors
VIOLET|Bluish purple|Colors
SILVER|Shiny gray metal color|Colors
GOLDEN|Color of a sunset glow|Colors
INDIGO|Deep blue dye|Colors
CRIMSON|Deep red|Colors
SCARLET|Bright red|Colors
TEAL|Blue-green shade|Colors
BEIGE|Light sandy brown|Colors
IVORY|Creamy white|Colors
AMBER|Warm orange-yellow|Colors
MAROON|Dark brownish red|Colors
COBALT|Rich deep blue|Colors
PENCIL|Writing tool with an eraser|School
ERASER|It removes pencil marks|School
LESSON|What a teacher gives|School
TEACHER|Person who leads a class|School
LIBRARY|Building full of books to borrow|School
RULER|Tool for measuring lines|School
CRAYON|Waxy coloring stick|School
ESSAY|Written assignment|School
EXAM|Big test|School
GRADE|Mark on a report card|School
DESK|Student's workspace|School
CHALK|It writes on a blackboard|School
RECESS|Break for play at school|School
NOTEBOOK|Book of blank pages|School
SCISSORS|Tool for cutting paper|School
MATH|Subject of numbers|School
ART|Painting and drawing class|School
QUIZ|Short test|School
GLUE|Sticky paste|School
STUDENT|Person who studies|School
PAINT|Colorful liquid for art|Hobbies
KNIT|Make a scarf with needles|Hobbies
PUZZLE|Brain teaser|Hobbies
CHESS|Game of kings and pawns|Hobbies
BAKING|Making cakes in the oven|Hobbies
HIKING|Walking on trails|Hobbies
FISHING|Waiting for a bite at the lake|Hobbies
READING|Enjoying a good book|Hobbies
DANCING|Moving to music|Hobbies
POTTERY|Shaping clay on a wheel|Hobbies
SEWING|Stitching fabric|Hobbies
CAMPING|Sleeping outdoors in a tent|Hobbies
KITE|Toy that flies on a string|Hobbies
YOGA|Practice of poses and breathing|Hobbies
POETRY|Verses and rhymes|Hobbies
CARDS|Deck used for many games|Hobbies
SKETCH|Quick drawing|Hobbies
DOMINO|Tile with dots, one of a falling row|Hobbies
ALE|Kind of beer|Extra
ARE|Form of "be"|Extra
AREA|Length times width|Extra
ERA|Period of history|Extra
IDEA|Bright thought|Extra
ECHO|Sound bouncing back|Extra
OPEN|Not closed|Extra
EVEN|Divisible by two|Extra
ODD|Not divisible by two|Extra
ONE|Single unit|Extra
TEN|Number of fingers|Extra
ACE|Top card, or an expert|Extra
AGE|Number of years lived|Extra
AIR|What we breathe|Extra
ARM|Limb with an elbow|Extra
ART|Creative work|Extra
ASH|What remains after a fire|Extra
END|Finish|Extra
ICE|Frozen water|Extra
INK|Pen liquid|Extra
OAK|Tree that drops acorns|Extra
OAR|Paddle for rowing|Extra
ORE|Rock containing metal|Extra
RAN|Moved quickly, past tense|Extra
SEA|Large body of salt water|Extra
SUN|Our closest star|Extra
TOP|Highest part|Extra
USE|Put to work|Extra
NEST|Bird's home|Extra
TREE|Tall plant with a trunk|Extra
STAR|Twinkler in the night sky|Extra
MOON|Earth's natural satellite|Extra
ROSE|Flower with thorns|Extra
LAKE|Inland body of water|Extra
SAND|Beach grains|Extra
STONE|Small rock|Extra
TIGER|Striped big cat|Extra
LION|Big cat with a mane|Extra
APPLE|Crunchy orchard fruit|Extra
GRAPE|Vine fruit in bunches|Extra
PEAR|Fruit with a narrow top|Extra
PLUM|Purple stone fruit|Extra
EARTH|Our home planet|Extra
LIGHT|Opposite of dark|Extra
NIGHT|Time for sleeping|Extra
SMILE|Happy expression|Extra
LAUGH|Sound of amusement|Extra
DREAM|Story in your sleep|Extra
HOUSE|Place to live|Extra
MUSIC|Organized sound|Extra
WATER|Clear drinkable liquid|Extra
PAPER|Sheet for writing|Extra
SALT|Seasoning from the sea|Extra
SUGAR|Sweetener|Extra
RIDDLE|Puzzling question|Extra
TOAST|Browned bread, or a raised glass|Extra
NOODLE|Long strand of pasta|Extra
CASTLE|Fortress with towers|Extra
DRAGON|Mythical fire-breather|Extra
KNIGHT|Armored warrior|Extra
WIZARD|Spell-casting sorcerer|Extra
TREASURE|Hidden riches|Extra
PIRATE|Sea robber|Extra
ANCHOR|Heavy weight that holds a ship|Extra
SAILOR|Person who works on a ship|Extra
LANTERN|Portable light|Extra
SHADOW|Dark shape cast by blocking light|Extra
WINTER|Coldest season|Extra
SUMMER|Warmest season|Extra
AUTUMN|Season of falling leaves|Extra
MORNING|Start of the day|Extra
EVENING|End of the day|Extra
"""
