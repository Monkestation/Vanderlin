///Called when the ticker enters the pre-game phase
#define COMSIG_TICKER_ENTER_PREGAME "comsig_ticker_enter_pregame"

///Called when the ticker sets up the game for start
#define COMSIG_TICKER_ENTER_SETTING_UP "comsig_ticker_enter_setting_up"

///Called when the ticker fails to set up the game for start
#define COMSIG_TICKER_ERROR_SETTING_UP "comsig_ticker_error_setting_up"

/// Called when the round has started, but before GAME_STATE_PLAYING.
#define COMSIG_TICKER_ROUND_STARTING "comsig_ticker_round_starting"

/// Called when the round has started, but before GAME_STATE_PLAYING.
#define COMSIG_SUBSYSTEM_POST_INITIALIZE "comsig_subsystem_post_initialize"

/// Sent by SSParticleWeather when fog starts, fades or ends.
#define COMSIG_FOG_CHANGED "weather_fog_changed"
