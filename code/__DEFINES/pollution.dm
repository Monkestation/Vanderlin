#define SET_ACTIVE_POLLUTION(cell) cell.group.active[cell.my_turf] = TRUE
#define POLLUTION_MIX_TOLERANCE 2

#define POLLUTION_HEIGHT_DIVISOR 25

#define POLLUTION_DISSIPATION_INTERVAL (12 SECONDS)

#define SCENT_DESC_ODOR        "odour"
#define SCENT_DESC_SMELL       "smell"
#define SCENT_DESC_FRAGRANCE   "fragrance"

#define POLLUTION_DISSIPATION_PLANETARY_MULTIPLIER 4

///Minimum amount of smell power to be able to sniff a pollutant
#define POLLUTANT_SMELL_THRESHOLD 3.5

#define POLLUTANT_SMELL_NORMAL 20
#define POLLUTANT_SMELL_STRONG 40

#define SMELL_COOLDOWN 2 MINUTES

//Bitflags for pollutants
#define POLLUTANT_APPEARANCE (1<<0) //Pollutant has an appearance
#define POLLUTANT_SMELL (1<<1) //Pollutant has a smell and calls smell_act() on people smelling it
#define POLLUTANT_TOUCH_ACT (1<<2) //Pollutant calls touch_act() on unprotected people touched by it
#define POLLUTANT_BREATHE_ACT (1<<3) //Pollutant calls breathe_act() on people breathing it in
#define POLLUTION_DO_NOT_SPREAD (1<<4) //Pollution will not spread to nearby turfs

#define POLLUTANT_APPEARANCE_THICKNESS_THRESHOLD 5
#define THICKNESS_ALPHA_COEFFICIENT 0.0025

//Cap for active emitters that can be running for a very long time
#define POLLUTION_ACTIVE_EMITTER_CAP 200
//For things that you dont want to cause too much pollution
#define POLLUTION_PASSIVE_EMITTER_CAP 70
