#define COMPONENT phone
#define COMPONENT_BEAUTIFIED Phone
#include "\z\ace\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_PHONE
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_PHONE
    #define DEBUG_SETTINGS DEBUG_SETTINGS_PHONE
#endif

#include "\z\ace\addons\main\script_macros.hpp"

#define PHONE_CLASS "ACE_Phone"
#define PHONE_MAX_DEVICES 999
// Only for phones the player carries
#define IS_ON(DEVICE) ((GVAR(carried) getOrDefault [DEVICE, []]) param [5, true])

#define RECEPTION(DEVICE) ((GVAR(carried) getOrDefault [DEVICE, []]) param [6, RECEPTION_MAX])

#define IS_PHONE(ITEM) (((ITEM) select [0, 9]) == PHONE_CLASS)

// Phones with a blocked SIM card have no number
#define PHONE_TITLE(NUMBER) ([(NUMBER) call FUNC(formatNumber), LLSTRING(SimBlocked)] select ((NUMBER) == ""))

// Seconds the server has to answer before the client asks again
#define REQUEST_TIMEOUT 5

// Phones are not swapped while an arsenal is open
#define ARSENAL_OPEN (GVAR(arsenalOpen) || {EGVAR(common,blockItemReplacement)})

#define NUMBER_MODE_PERSONAL 0
#define NUMBER_MODE_RANDOM 1
#define NUMBER_MAX_LENGTH 12

#define NUMPAD_DIGITS 0
#define NUMPAD_POSITION 1

#define CALL_LOG_MAX 20
#define CALL_DELAY 3
#define RING_DURATION 6 // Every ringtone can be heard completely at least once
#define MISSED_CALL_DELAY 1
#define DIAL_TONE_INTERVAL 3.5 // The tone takes a second and must not start right before the result of a call, which can be late

#define MESSAGES_MAX 20
#define MESSAGE_DELAY 1
// Entries of the call list
#define CALL_FAILED 0
#define CALL_CONNECTED 1
#define CALL_MISSED 2
#define CALL_UNAVAILABLE 3
#define CALL_ANSWERED 4 // Call of the mission or of another player
#define PLAYER_CALL_DURATION 24 // Seconds until a call that can be answered counts as missed
#define MISSION_CALL_DURATION 24 // Seconds until a call of the mission counts as missed
#define VOICE_ROOM_INTERVAL 2 // Between two checks which voice systems can be used
#define CONVERSATION_INTERVAL 1 // Between two checks if the sound is over

// Types of messages
#define MESSAGE_SENT 0
#define MESSAGE_READ 1
#define MESSAGE_UNREAD 2
#define MESSAGE_DELIVERED 3 // Sent and arrived on the other phone
#define PENDING_NUMBERS_MAX 500 // Only for numbers nobody has
#define PENDING_INTERVAL 0.5 // Between two messages for the same phone
#define PENDING_RETRY 2 // Until an unreachable phone is checked again

// Seconds a phone transmits for a message or to stay connected to the network
#define TRANSMISSION_SHORT 3
#define TRANSMISSION_INTERVAL 0.2 // Between two checks

#define CONTACTS_MAX 100
#define CONTACT_NAME_MAX 14

// Results of a call
#define RESULT_CONNECTED "connected"
#define RESULT_BUSY "busy"
#define RESULT_UNAVAILABLE "unavailable" // Nobody has this number
#define RESULT_UNREACHABLE "unreachable" // Switched off or not carried by anybody
#define RESULT_EXPLOSIVE "explosive"
#define RESULT_NO_NETWORK "no_network" // The caller has no reception
#define RESULT_NO_ANSWER "no_answer" // Could have been answered

// Registered numbers, the first three are part of the API
#define TRIGGER_CALL 0
#define TRIGGER_MESSAGE 1
#define TRIGGER_BOTH 2
#define USES_UNLIMITED -1

// Recipients of modules, saved in missions
#define RECIPIENTS_NOBODY 0
#define RECIPIENTS_ALL 1
#define RECIPIENTS_WEST 2
#define RECIPIENTS_EAST 3
#define RECIPIENTS_INDEPENDENT 4
#define RECIPIENTS_CIVILIAN 5
#define RECIPIENTS_SYNCED 6
#define RECIPIENTS_NUMBERS 7

// States of the UI
#define STATE_OFF "off"
#define STATE_IDLE "idle"
#define STATE_LIST "list"
#define STATE_MENU "menu"
#define STATE_CALLING "calling"
#define STATE_EXPLOSIVE "explosive"
#define STATE_TALKING "talking"
#define STATE_RESULT "result"
#define STATE_OPTIONS "options"
#define STATE_READ "read"
#define STATE_TEXT "text"
#define STATE_NUMBER "number"
#define STATE_SENDING "sending"
#define STATE_APP "app"
#define SCREEN_NOTICE "notice" // Shown instead of the start screen or an application
#define STATES_SCROLL [STATE_LIST, STATE_MENU, STATE_OPTIONS, STATE_READ, STATE_TALKING]

// Lists
#define LIST_QUICK "quick"
#define LIST_CALLS "calls"
#define LIST_MESSAGES "messages"
#define LIST_CONTACTS "contacts"
#define LIST_RECIPIENTS "recipients"
#define LIST_RINGTONES "ringtones"
#define LIST_VOLUMES "volumes"
#define LIST_EXPLOSIVES "explosives"
#define LIST_APPS "apps"

// Field for games. Cells are numbered from the top left, row by row
#define FIELD_COLUMNS 20
#define FIELD_ROWS 9

// Alarm and timer
#define CLOCK_ALARM 0
#define CLOCK_TIMER 1
#define CLOCK_REAL 2 // Alarm with the time of the computer
#define REAL_ALARM_KEY "" // Belongs to the player instead of a phone
#define REAL_ALARM_MAX_DELAY 60 // Minutes, e.g. if the game wasn't running
#define ALARM_INTERVAL 0.5 // Between two checks
#define ALARM_RINGS 3 // Each one takes RING_DURATION

// Snake
#define SNAKE_LENGTH 4 // At the start
#define SNAKE_SCORE (count GVAR(snake) - SNAKE_LENGTH)
#define SNAKE_INTERVAL ((0.3 - 0.005 * SNAKE_SCORE) max 0.12) // Seconds between two steps
#define SNAKE_TURNS_MAX 2 // Turns that can be entered ahead of time
#define SAVED_SNAKE_BEST (([profileNamespace getVariable [QGVAR(snakeBest), 0]] param [0, 0, [0]]) max 0)
#define SNAKE_OVER 0
#define SNAKE_PAUSED 1
#define SNAKE_RUNNING 2

// Entering text
#define LIST_ROWS 3
#define TEXT_COLUMNS 18
#define TEXT_ROWS 4
#define LINE_WIDTH 200
#define SOFTKEY_WIDTH 112
#define FONT_ASPECT 0.55 // Width of a character compared to the font size
#define TAP_TIMEOUT 1
#define HOLD_TIME 0.6
#define POWER_HOLD_TIME 1.2
#define INPUT_MOUSE -1 // Instead of a DIK code

// Anything above is an actual volume
#define VOLUME_SILENT -1
#define VOLUME_VIBRATE 0
#define VOLUME_MAX 5
#define KEY_VOLUME 0.17 // For each step
#define RECEPTION_MAX 5
#define RECEPTION_INTERVAL 2 // Between two checks if phones are in areas without reception
#define VIBRATE_RANGE 1.5 // Fades out, so that others hear it up to about a meter

#define IDD_PHONE 88560
#define PHONE_DISPLAY (uiNamespace getVariable [QGVAR(display), displayNull])
#define IDC_HEADER 10
#define IDC_LINE 12
#define IDC_SOFTKEY_LEFT 13
#define IDC_SOFTKEY_RIGHT 14
#define IDC_DETAIL 15
#define IDC_STATUS 16
#define IDC_TEXT 20 // First of TEXT_ROWS lines
#define IDC_ROWS 30 // First of LIST_ROWS lines
#define IDC_ROW_ICONS 35 // First of LIST_ROWS symbols
#define IDC_LINE_ICON 38
#define IDC_DIVIDERS 17 // Two
#define IDC_RECEPTION 50 // Followed by RECEPTION_MAX bars
#define IDC_VOLUME 40 // Followed by one bar for each volume
#define IDC_FIELD 60
#define IDC_KEYS 100
#define IDC_KEYS_GLOW 200
