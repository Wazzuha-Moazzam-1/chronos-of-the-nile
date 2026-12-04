# Requirements Document

## Introduction

Chronos of the Nile is a Flutter fitness-exploration role-playing game for Android and iOS. Players explore a Nile and desert journey through consented GPS distance and player-recorded step counts, receive Egyptian weather modifiers, complete structured story quests, earn Scarabs, and face Anubis after insufficient daily movement. The game keeps precise personal data on the Player device, continues core tracking and exploration without a network connection, and synchronizes cached weather and quest work when connectivity returns.

## Glossary

- **Chronos_of_the_Nile**: The mobile game described by this document.
- **Player**: A person using Chronos_of_the_Nile.
- **Supported_Platform**: An Android or iOS operating-system version included in the Chronos_of_the_Nile support policy.
- **Exploration_Session**: A Player-started and Player-ended period in which Chronos_of_the_Nile records permitted GPS readings and accepts player-recorded step counts.
- **Consent_Screen**: The pre-permission screen that identifies the Sensitive_Data categories, collection period, local retention, sharing choice, and purpose of collection.
- **Sharing_Decision**: The Player's persisted decision to allow or decline external sharing or backup of Sensitive_Data.
- **Foreground_Tracking_Service**: The Android system-visible service that records permitted GPS readings while an active Exploration_Session is outside the foreground.
- **Background_Tracking_Available**: The state in which the applicable Supported_Platform grants the permissions and operating-system capability needed to record a permitted GPS reading while an Exploration_Session is outside the foreground.
- **Background_Tracking_Opt_In**: The optional Player-initiated Android permission flow for Background_Tracking_Available. It is separate from Consent_Screen and foreground location permission, defaults to off, and enables no tracking outside a Player-started Exploration_Session.
- **Tracking_State**: The persisted active Exploration_Session state comprising session status, Territory_Cell discoveries, Territory_Progress, Journey_Progress, Distance_Anchor, Daily_Step_Total, and recorded activity identities.
- **Territory_Cell**: A defined map area that a Player can discover.
- **Territory_Progress**: The Player's saved current position within the Nile and desert territory progression.
- **Nile_Desert_Journey**: The ordered journey stages displayed to a Player.
- **Nile_Desert_Journey_Stage**: One configured ordered portion of Nile_Desert_Journey with a configured Journey_Progress amount required for completion.
- **Journey_Progress**: The Player progress amount toward the current Nile_Desert_Journey_Stage.
- **Remaining_Journey_Progress**: The configured Journey_Progress amount required for the current Nile_Desert_Journey_Stage minus the current Journey_Progress, with a minimum value of zero.
- **Nile_Outpost**: A configured territory recovery point with a unique identifier and fixed coordinates.
- **Nearest_Nile_Outpost**: The Nile_Outpost with the smallest geographic distance from the latest Valid_Location_Sample; a distance tie selects the Nile_Outpost with the lexicographically lowest identifier.
- **Valid_Location_Sample**: A location reading with a timestamp, latitude, longitude, reported horizontal accuracy from 0 through 50 meters, and reported speed from 0 through 20 kilometers per hour.
- **Duplicate_Location_Sample**: A Valid_Location_Sample whose timestamp, latitude, and longitude exactly equal a Valid_Location_Sample already processed in the same Exploration_Session.
- **Distance_Anchor**: The first Valid_Location_Sample in an Exploration_Session, or the most recent later Valid_Location_Sample used to award Journey_Progress from GPS distance.
- **Eligible_Distance_Increment**: The geographic distance of at least 50 meters between a Distance_Anchor and a later non-duplicate Valid_Location_Sample in the same active Exploration_Session.
- **Step_Activity**: One persisted positive whole-number step count entered by a Player.
- **Daily_Step_Total**: The sum of positive Step_Activity amounts assigned to one device-local calendar day.
- **Exercise_Activity**: A Player-recorded completed exercise event with a local calendar date and positive duration.
- **Physical_Activity**: A Step_Activity or Exercise_Activity.
- **Local_Midnight_Worker**: The local scheduled worker that evaluates the immediately preceding device-local calendar day once when the device-local clock reaches midnight.
- **Heart_Weight**: One recorded inactivity weight for a completed device-local calendar day with a Daily_Step_Total below 500.
- **Heart_Weight_Count**: The number of Heart_Weights recorded since the latest Anubis_Judgment.
- **Anubis_Judgment**: The cinematic verdict issued when Heart_Weight_Count reaches three.
- **Judgment_Heart_Weight_Dates**: The three device-local calendar dates of the Heart_Weights that trigger one Anubis_Judgment.
- **Weather_Request_Location**: The current permitted location or the most recently stored permitted location used only to request weather.
- **Weather_Request_Time**: The device time at which Chronos_of_the_Nile sends a weather request.
- **Weather_Condition**: An Open-Meteo response normalized to observation time, temperature in degrees Celsius, precipitation rate in millimeters per hour, and response coordinates.
- **Fresh_Weather_Condition**: A Weather_Condition with an observation time no earlier than 30 minutes before Weather_Request_Time and no later than Weather_Request_Time.
- **Weather_Cache_Entry**: The locally stored latest valid Weather_Condition, Weather_Modifier, and successful fetch time.
- **Weather_Refresh_Worker**: The local worker that requests weather at application launch and whenever 21,600 seconds have elapsed since the preceding successful weather fetch.
- **Weather_Modifier**: Exactly one gameplay adjustment mapped from temperature and precipitation as specified in Requirement 4.
- **Seth_Storm**: The Weather_Modifier for precipitation rates of 2.0 millimeters per hour or greater.
- **Ra_Heat**: The Weather_Modifier for temperatures of 32 degrees Celsius or greater with precipitation below 2.0 millimeters per hour.
- **Hapi_Flood**: The Weather_Modifier for temperatures below 32 degrees Celsius with precipitation greater than zero and below 2.0 millimeters per hour.
- **Ma_at_Balance**: The Weather_Modifier for temperatures below 32 degrees Celsius with zero precipitation, and the safe weather fallback.
- **Weather_Unavailable**: The gameplay state in which no Fresh_Weather_Condition or valid Weather_Cache_Entry is available.
- **Quest_Generation_Gateway**: The Firebase Cloud Functions endpoint that validates quest requests and receives a candidate quest from Vertex AI.
- **Generalized_Location_Context**: A non-identifying 1-kilometer by 1-kilometer map-cell identifier derived on the Player device from current coordinates; the identifier contains no latitude or longitude.
- **Quest_Context**: The Generalized_Location_Context, current Weather_Modifier, and gameplay state needed to generate a quest.
- **Generated_Quest_Payload**: A JSON object containing a title of 1 through 120 characters, narrative prose of 1 through 2,000 characters, 2 through 4 player choices, one nonempty objective for each player choice, a rewards object containing a whole-number Scarab reward from 1 through 1,000 for each player choice, a Reward_Multiplier from 0.1 through 5.0, a nonempty content version, and one Weather_Modifier identifier.
- **Reward_Multiplier**: A numeric multiplier from 0.1 through 5.0 applied to the base Scarab reward for a quest.
- **Selected_Choice_State**: The persisted identifier of the Player choice selected for an accepted Generated_Quest_Payload and the identifier of the associated reward application.
- **Quest_Fallback**: A locally stored quest that Chronos_of_the_Nile can present when a Generated_Quest_Payload is unavailable or invalid.
- **Quest_Cache_Entry**: A locally stored accepted Generated_Quest_Payload or Quest_Fallback, its Selected_Choice_State, and its synchronization state.
- **Content_Safety_Rules**: The documented game rules that classify generated content as permitted or disallowed.
- **Scarab**: One whole in-game currency unit.
- **Valid_Scarab_Amount**: A positive whole-number quantity of Scarabs.
- **Scarab_Transaction**: A dated record of a Scarab credit or debit containing a nonzero whole-number amount, reason, and completion time.
- **Scarab_Tithe**: An atomic Scarab_Transaction with a negative amount that records a Player-confirmed offering to Anubis.
- **Reward_Catalog_Item**: A purchasable in-game reward with a fixed Valid_Scarab_Amount price.
- **Sensitive_Data**: Precise location samples, activity readings, and data that directly identifies a Player.
- **Selected_Sensitive_Data**: The explicitly identified local Sensitive_Data records that a Player selects for deletion.
- **Connectivity_Offline**: A state in which the device cannot complete a request to a required remote service.
- **Pending_Sync**: One persisted, uniquely identified weather or quest request that has not completed with its remote service.
- **Accessibility_Mode**: A device configuration that enables assistive technology, increased text size, or reduced motion.
- **Mid_Range_Test_Device**: An Android device and an iOS device designated as mid-range in the versioned Chronos_of_the_Nile performance-test device list.
- **Performance_Test_Run**: A five-minute scripted release-build exploration session that includes map movement, a weather modifier display, and a quest display on a Mid_Range_Test_Device.

- **Mystery_Case**: A single-session Egyptian mythology investigation that a Player receives from the current managed Quest_Generation_Gateway provider boundary.
- **Active_Case**: The one Mystery_Case that a Player has started and has neither resolved nor abandoned.
- **Case_Source**: Exactly one divine investigation source: Anubis_Lost_Soul_Investigation, Thoth_Knowledge_Mystery, Ra_Order_Exploration_Game, or Set_Chaos_Misdirection_Case.
- **Anubis_Lost_Soul_Investigation**: A Mystery_Case concerning a lost soul and a murder investigation in Anubis's service.
- **Thoth_Knowledge_Mystery**: A Mystery_Case concerning Egyptian records, knowledge, decoding, or a puzzle in Thoth's domain.
- **Ra_Order_Exploration_Game**: A Mystery_Case concerning daylight, order, or exploration in Ra's domain.
- **Set_Chaos_Misdirection_Case**: A Mystery_Case concerning chaos, false evidence, or misdirection in Set's domain.
- **Egyptian_Mythology_Content**: Case content drawn only from Egyptian mythology and the defined Case_Source domains.
- **Case_Category**: A configured, non-identifying classification of a Mystery_Case used for Personalization_Profile aggregation.
- **Case_Difficulty**: One configured Mystery_Case challenge level from 1 through 3.
- **Discovery_Step**: One ordered case progress step that a Player completes to obtain evidence.
- **Outdoor_Discovery_Step**: A Discovery_Step that becomes available after the Player has traveled its generated Tracked_Distance_Threshold during an active Exploration_Session and has selected Investigate.
- **Tracked_Distance_Threshold**: A whole-meter distance from 100 through 1,000 meters, derived locally from permitted GPS distance during an active Exploration_Session; values from 200 through 500 meters are preferred.
- **Investigate_Action**: The Player-selected action that completes an available Discovery_Step and records its Evidence_Item.
- **Evidence_Item**: One case fact recorded after a completed Discovery_Step.
- **Theory_Choice**: One Player-selected explanation from the theory choices of an Active_Case.
- **Final_Resolution**: The recorded outcome produced when a Player selects the correct Theory_Choice after collecting every required Evidence_Item.
- **Case_Progress_XP**: The XP amount earned and displayed for the current or archived Mystery_Case without displaying an account-wide XP total.
- **Case_XP_Award**: An idempotently identified Case_Progress_XP award for a completed clue, discovery, or Final_Resolution.
- **Small_Clue**: A Discovery_Step classified to award 50 Case_Progress_XP.
- **Medium_Clue**: A Discovery_Step classified to award 100 Case_Progress_XP.
- **Major_Discovery**: A Discovery_Step classified to award 250 Case_Progress_XP.
- **Case_Completion**: The successful Final_Resolution of a Mystery_Case, which awards 500 Case_Progress_XP.
- **Case_File_Archive**: The encrypted device-local collection of resolved Mystery_Cases containing each Final_Resolution and recorded Case_XP_Awards and Scarab rewards.
- **Case_Abandonment**: The Player-confirmed closure of an Active_Case without a Final_Resolution.
- **Personalization_Profile**: A request-safe aggregation containing Case_Source counts from the latest 10 closed Mystery_Cases, Case_Category counts from the latest 10 closed Mystery_Cases, one Case_Difficulty value from 1 through 3, and resolved and abandoned case counts from the latest 20 closed Mystery_Cases; every count is a whole number from 0 through its stated history limit.
- **Case_Generation_Context**: The Quest_Context, Personalization_Profile, and current Weather_Modifier used to request a Mystery_Case.
- **Case_Generation_Instruction**: The gateway-only provider instruction that requests a Case_Candidate conforming to the Case_Candidate schema and Case_Safety_Rules without including provider credentials.
- **Case_Candidate**: An untrusted provider response proposed as a Mystery_Case and containing a Case_Source, Case_Category, Case_Difficulty, a 5 through 30 minute duration, 2 through 4 ordered Discovery_Steps, theory choices, one correct Theory_Choice identifier, a Final_Resolution, associated Scarab rewards, and a Weather_Modifier identifier.
- **Case_Safety_Rules**: The documented rules that permit Egyptian_Mythology_Content, safe generic public-location language, permissible duration and distance values, and the required Case_Source domain while disallowing unsafe or disallowed case content.
- **Safe_Generic_Public_Location_Language**: Discovery-Step language that refers only to a generic publicly accessible area and does not name a destination, contain raw coordinates, direct a Player onto a highway, rail track, private property, or another unsafe location.
- **Case_Fallback**: A locally stored player-safe case outcome that Chronos_of_the_Nile presents when a Case_Candidate is unavailable or rejected.

## Requirements

### Requirement 1: Consent and Tracking Permissions

**User Story:** As a Player, I want to control location access, so that I can decide whether GPS data affects gameplay.

#### Acceptance Criteria

1. WHEN a Player opens Chronos_of_the_Nile for the first time, THE Chronos_of_the_Nile SHALL present a Consent_Screen before requesting Android or iOS permissions.
2. WHEN Chronos_of_the_Nile presents a Consent_Screen, THE Chronos_of_the_Nile SHALL identify the Sensitive_Data categories, collection period, local retention, sharing choice, and collection purpose.
3. WHEN a Player records a Sharing_Decision on a Consent_Screen, THE Chronos_of_the_Nile SHALL persist the Sharing_Decision on the Player device.
4. WHEN a Player grants the location permission required for an Exploration_Session, THE Chronos_of_the_Nile SHALL enable the Player to start an Exploration_Session.
5. IF a Player attempts to start an Exploration_Session without a required location permission, THEN THE Chronos_of_the_Nile SHALL prevent the Exploration_Session from starting.
6. IF a Player revokes a required location permission during an active Exploration_Session, THEN THE Chronos_of_the_Nile SHALL end the Exploration_Session and report that the session ended because the required permission was revoked.
7. IF a Player revokes a required location permission during an active Exploration_Session, THEN THE Chronos_of_the_Nile SHALL retain all permitted GPS readings and player-recorded step activities saved before the revocation and preserve every Territory_Cell discovery, Journey_Progress award, and Daily_Step_Total increment produced from those readings.
8. WHEN a Player ends an Exploration_Session, THE Chronos_of_the_Nile SHALL stop recording new GPS readings for that Exploration_Session.

### Requirement 2: GPS Distance and Territory Progression

**User Story:** As a Player, I want real-world movement to advance my Nile and desert journey, so that travel has visible game progress.

#### Acceptance Criteria

1. WHEN an active Exploration_Session receives a Valid_Location_Sample in a previously undiscovered Territory_Cell, THE Chronos_of_the_Nile SHALL mark the Territory_Cell as discovered.
2. WHEN an active Exploration_Session receives its first Valid_Location_Sample, THE Chronos_of_the_Nile SHALL set the Valid_Location_Sample as the Distance_Anchor without changing Journey_Progress.
3. WHEN an active Exploration_Session receives an Eligible_Distance_Increment, THE Chronos_of_the_Nile SHALL add the configured distance-to-Journey_Progress conversion amount exactly once for that Eligible_Distance_Increment.
4. WHEN Chronos_of_the_Nile awards Journey_Progress for an Eligible_Distance_Increment, THE Chronos_of_the_Nile SHALL set the later Valid_Location_Sample as the Distance_Anchor.
5. WHEN an active Exploration_Session receives a non-duplicate Valid_Location_Sample less than 50 meters from the Distance_Anchor, THE Chronos_of_the_Nile SHALL leave Journey_Progress and Distance_Anchor unchanged for that sample.
6. WHEN Journey_Progress reaches the configured amount for the current Nile_Desert_Journey_Stage, THE Chronos_of_the_Nile SHALL mark the current Nile_Desert_Journey_Stage complete and advance the Player to the next uncompleted Nile_Desert_Journey_Stage.
7. WHEN Chronos_of_the_Nile advances a Player to the next Nile_Desert_Journey_Stage, THE Chronos_of_the_Nile SHALL set Journey_Progress to zero and calculate Remaining_Journey_Progress from the configured amount for the new current Nile_Desert_Journey_Stage.
8. WHEN an active Exploration_Session receives a Duplicate_Location_Sample, THE Chronos_of_the_Nile SHALL leave Territory_Cell discovery, Journey_Progress, and Distance_Anchor unchanged for that sample.
9. IF an active Exploration_Session receives a location reading that is not a Valid_Location_Sample, THEN THE Chronos_of_the_Nile SHALL leave Territory_Cell discovery, Journey_Progress, and Distance_Anchor unchanged for that reading.
10. WHEN Chronos_of_the_Nile displays Nile_Desert_Journey progress, THE Chronos_of_the_Nile SHALL display the current Nile_Desert_Journey_Stage, completed Journey_Progress, and Remaining_Journey_Progress.

### Requirement 3: Step and Exercise Progression

**User Story:** As a Player, I want recorded walking and exercise to advance my journey, so that fitness effort contributes to the game.

#### Acceptance Criteria

1. WHEN a Player enters a positive whole-number step count through Record steps during an active Exploration_Session, THE Chronos_of_the_Nile SHALL create exactly one Step_Activity with that amount.
2. WHEN Chronos_of_the_Nile creates a Step_Activity, THE Chronos_of_the_Nile SHALL add the Step_Activity amount exactly once to the Daily_Step_Total for the device-local calendar day.
3. WHEN Chronos_of_the_Nile creates a Step_Activity during an active Exploration_Session, THE Chronos_of_the_Nile SHALL add the configured step-to-Journey_Progress conversion amount exactly once for the Step_Activity amount.
4. IF a Player enters zero, a negative number, or a non-whole-number step count, THEN THE Chronos_of_the_Nile SHALL create no Step_Activity and leave Daily_Step_Total and Journey_Progress unchanged.
5. WHEN a Player records an Exercise_Activity, THE Chronos_of_the_Nile SHALL add the configured exercise-to-Journey_Progress conversion amount for that Exercise_Activity.

### Requirement 4: Weather Refresh and Egyptian Modifiers

**User Story:** As a Player, I want game conditions to reflect current weather, so that exploration feels connected to the environment.

#### Acceptance Criteria

1. WHEN Chronos_of_the_Nile launches with network connectivity and a Weather_Request_Location, THE Weather_Refresh_Worker SHALL request current weather from Open-Meteo.
2. WHEN 21,600 seconds have elapsed since the latest successful weather fetch and network connectivity is available, THE Weather_Refresh_Worker SHALL request current weather from Open-Meteo.
3. WHEN Chronos_of_the_Nile receives a Fresh_Weather_Condition, THE Chronos_of_the_Nile SHALL store a Weather_Cache_Entry containing the Weather_Condition temperature and precipitation rate, the derived Weather_Modifier, and the successful fetch time and clear Weather_Unavailable.
4. WHEN Chronos_of_the_Nile retrieves a valid Weather_Cache_Entry, THE Chronos_of_the_Nile SHALL clear Weather_Unavailable.
5. WHEN Chronos_of_the_Nile derives a Weather_Modifier from a Fresh_Weather_Condition or valid Weather_Cache_Entry, THE Chronos_of_the_Nile SHALL select exactly one Weather_Modifier by applying the precipitation and temperature thresholds in acceptance criteria 6 through 9 to the Fresh_Weather_Condition or Weather_Cache_Entry temperature and precipitation rate.
6. WHEN a Fresh_Weather_Condition has a precipitation rate of 2.0 millimeters per hour or greater, THE Chronos_of_the_Nile SHALL apply Seth_Storm.
7. WHEN a Fresh_Weather_Condition has a precipitation rate below 2.0 millimeters per hour and a temperature of 32 degrees Celsius or greater, THE Chronos_of_the_Nile SHALL apply Ra_Heat.
8. WHEN a Fresh_Weather_Condition has a precipitation rate greater than zero and below 2.0 millimeters per hour and a temperature below 32 degrees Celsius, THE Chronos_of_the_Nile SHALL apply Hapi_Flood.
9. WHEN a Fresh_Weather_Condition has zero precipitation and a temperature below 32 degrees Celsius, THE Chronos_of_the_Nile SHALL apply Ma_at_Balance.
10. WHEN Chronos_of_the_Nile applies Seth_Storm or Ra_Heat, THE Chronos_of_the_Nile SHALL offer only quests with no required outdoor Physical_Activity objective.
11. WHEN Chronos_of_the_Nile applies Hapi_Flood, THE Chronos_of_the_Nile SHALL include the configured Hapi_Flood Scarab bonus in the next quest reward.
12. IF Chronos_of_the_Nile has no Fresh_Weather_Condition or valid Weather_Cache_Entry, THEN THE Chronos_of_the_Nile SHALL apply Ma_at_Balance and set Weather_Unavailable.
13. WHEN Chronos_of_the_Nile displays a Weather_Modifier derived from a Weather_Condition, THE Chronos_of_the_Nile SHALL display the Weather_Condition observation time.

### Requirement 5: Structured, Context-Aware Quest Generation

**User Story:** As a Player, I want varied story encounters informed by place and weather, so that exploration remains engaging over repeated sessions.

#### Acceptance Criteria

1. WHEN a Player requests a new story encounter with network connectivity, THE Chronos_of_the_Nile SHALL create a Quest_Context from the current Generalized_Location_Context, current Weather_Modifier, and required gameplay state.
2. WHEN Chronos_of_the_Nile sends a quest-generation request, THE Chronos_of_the_Nile SHALL send the Quest_Context to Quest_Generation_Gateway.
3. WHEN Quest_Generation_Gateway receives a Quest_Context, THE Quest_Generation_Gateway SHALL obtain a candidate quest from Vertex AI.
4. WHEN Quest_Generation_Gateway returns a candidate quest, THE Quest_Generation_Gateway SHALL return a Generated_Quest_Payload only when the candidate is a JSON object that contains every Generated_Quest_Payload field.
5. WHEN Quest_Generation_Gateway returns a candidate quest, THE Quest_Generation_Gateway SHALL return a Generated_Quest_Payload only when every candidate field has the type and bounds defined for Generated_Quest_Payload.
6. WHEN Chronos_of_the_Nile accepts a Generated_Quest_Payload, THE Chronos_of_the_Nile SHALL present the title, narrative prose, player choice set, objective, rewards, Reward_Multiplier, content version, and Weather_Modifier identifier from that Generated_Quest_Payload.
7. WHEN a Player selects a choice contained in an accepted Generated_Quest_Payload, THE Chronos_of_the_Nile SHALL persist Selected_Choice_State before applying the objective and rewards defined for that choice.
8. WHEN Chronos_of_the_Nile restores a Quest_Cache_Entry with Selected_Choice_State, THE Chronos_of_the_Nile SHALL present the persisted selected choice without applying the associated rewards again.
9. IF a candidate quest is missing, malformed, lacks a Generated_Quest_Payload field, violates a Generated_Quest_Payload type or bound, or is disallowed by Content_Safety_Rules, THEN THE Chronos_of_the_Nile SHALL present a Quest_Fallback.
10. IF Chronos_of_the_Nile rejects a candidate quest, THEN THE Chronos_of_the_Nile SHALL record the rejection reason without retaining the rejected narrative prose.
11. IF a Player selects a choice absent from the accepted Generated_Quest_Payload player choice set, THEN THE Chronos_of_the_Nile SHALL leave the quest objective, rewards, and Selected_Choice_State unchanged.

### Requirement 6: Scarab Earning, Spending, and Tithes

**User Story:** As a Player, I want clear Scarab earnings, purchases, and offerings, so that I can make informed in-game choices.

#### Acceptance Criteria

1. THE Chronos_of_the_Nile SHALL maintain each Player Scarab balance as the sum of the Player Scarab_Transactions.
2. WHEN Chronos_of_the_Nile grants a Scarab reward, THE Chronos_of_the_Nile SHALL create a Scarab_Transaction with a positive Valid_Scarab_Amount, reason, and completion time.
3. WHEN a Player confirms a Reward_Catalog_Item purchase with sufficient Scarabs, THE Chronos_of_the_Nile SHALL atomically create the negative Scarab_Transaction equal to the Reward_Catalog_Item price and grant the Reward_Catalog_Item.
4. WHEN Chronos_of_the_Nile completes a Reward_Catalog_Item purchase, THE Chronos_of_the_Nile SHALL report the purchased Reward_Catalog_Item and the resulting Scarab balance to the Player.
5. WHEN a Player confirms a Scarab_Tithe with a Valid_Scarab_Amount no greater than the Player Scarab balance, THE Chronos_of_the_Nile SHALL atomically create a Scarab_Tithe equal to the offered amount.
6. IF a Player confirms a Reward_Catalog_Item purchase without sufficient Scarabs, THEN THE Chronos_of_the_Nile SHALL leave the Scarab balance and Reward_Catalog_Item ownership unchanged and report that the purchase was not completed.
7. IF a Player confirms a Scarab_Tithe without sufficient Scarabs, THEN THE Chronos_of_the_Nile SHALL leave the Scarab balance unchanged and report that the Scarab_Tithe was not completed.
8. IF a Player confirms a Scarab_Tithe with an amount that is not a Valid_Scarab_Amount, THEN THE Chronos_of_the_Nile SHALL create no Scarab_Tithe and report that the Scarab_Tithe was not completed.
9. WHEN a Player views the Scarab balance, THE Chronos_of_the_Nile SHALL display the current balance and every associated Scarab_Transaction.

### Requirement 7: Daily Heart Weight and Anubis Judgment

**User Story:** As a Player, I want a clear inactivity consequence, so that I understand how daily movement affects the journey.

#### Acceptance Criteria

1. WHEN the device-local clock reaches midnight, THE Local_Midnight_Worker SHALL evaluate the immediately preceding device-local calendar day once.
2. WHEN Local_Midnight_Worker evaluates a completed device-local calendar day with a Daily_Step_Total below 500 and no Heart_Weight recorded for that day, THE Chronos_of_the_Nile SHALL create exactly one Heart_Weight for that day.
3. WHEN Local_Midnight_Worker evaluates a completed device-local calendar day with a Heart_Weight already recorded for that day, THE Chronos_of_the_Nile SHALL leave Heart_Weight_Count and Judgment_Heart_Weight_Dates unchanged for that evaluation.
4. WHEN Chronos_of_the_Nile creates a Heart_Weight, THE Chronos_of_the_Nile SHALL increase Heart_Weight_Count by one.
5. WHEN Local_Midnight_Worker evaluates a completed device-local calendar day with a Daily_Step_Total of 500 or more, THE Chronos_of_the_Nile SHALL create no Heart_Weight for that day.
6. WHEN Heart_Weight_Count reaches exactly three and no Anubis_Judgment exists for the triggering Judgment_Heart_Weight_Dates, THE Chronos_of_the_Nile SHALL record the three triggering device-local calendar dates and display exactly one cinematic Anubis_Judgment.
7. WHEN Chronos_of_the_Nile issues an Anubis_Judgment, THE Chronos_of_the_Nile SHALL set Territory_Progress to Nearest_Nile_Outpost.
8. WHEN Chronos_of_the_Nile issues an Anubis_Judgment, THE Chronos_of_the_Nile SHALL set Journey_Progress to zero.
9. WHEN Chronos_of_the_Nile issues an Anubis_Judgment, THE Chronos_of_the_Nile SHALL preserve discovered Territory_Cells and the Player Scarab balance.
10. WHEN Chronos_of_the_Nile issues an Anubis_Judgment, THE Chronos_of_the_Nile SHALL set Heart_Weight_Count to zero.
11. WHEN a Player views an Anubis_Judgment, THE Chronos_of_the_Nile SHALL display the recorded Judgment_Heart_Weight_Dates.

### Requirement 8: Privacy and Player Data Control

**User Story:** As a Player, I want control over sensitive fitness and location data, so that I can play without unwanted disclosure.

#### Acceptance Criteria

1. THE Chronos_of_the_Nile SHALL store Sensitive_Data on the Player device by default.
2. WHEN a Player selects external sharing or backup of Sensitive_Data, THE Chronos_of_the_Nile SHALL request confirmation identifying the Sensitive_Data categories, recipient, and transmission purpose before the transmission.
3. WHEN a Player confirms external sharing or backup of Sensitive_Data, THE Chronos_of_the_Nile SHALL transmit only the confirmed Sensitive_Data categories and persist an allowed Sharing_Decision.
4. WHEN a Player declines external sharing or backup of Sensitive_Data, THE Chronos_of_the_Nile SHALL retain the Sensitive_Data on the Player device, transmit no Sensitive_Data, and persist a declined Sharing_Decision.
5. WHEN a Player confirms deletion of Selected_Sensitive_Data, THE Chronos_of_the_Nile SHALL delete only the selected locally stored records, preserve unselected locally stored records, and report the completed deletion.
6. WHEN Chronos_of_the_Nile sends a current-weather request, THE Chronos_of_the_Nile SHALL transmit only the Weather_Request_Location coordinates needed for that request.
7. WHEN Chronos_of_the_Nile sends a current-weather request, THE Chronos_of_the_Nile SHALL omit activity readings and data that directly identifies the Player.
8. WHEN Chronos_of_the_Nile creates Generalized_Location_Context, THE Chronos_of_the_Nile SHALL derive the identifier on the Player device.
9. WHEN Chronos_of_the_Nile sends a quest-generation request, THE Chronos_of_the_Nile SHALL omit precise location samples, activity readings, and data that directly identifies the Player.
10. WHEN Chronos_of_the_Nile sends a quest-generation request, THE Chronos_of_the_Nile SHALL transmit Generalized_Location_Context instead of latitude or longitude.

### Requirement 9: Offline Exploration and Cache Synchronization

**User Story:** As a Player, I want local exploration to work without a connection and cached remote content to synchronize later, so that intermittent connectivity does not discard progress.

#### Acceptance Criteria

1. WHILE Connectivity_Offline, THE Chronos_of_the_Nile SHALL record permitted GPS readings and player-recorded step activities for an active Exploration_Session on the Player device.
2. WHILE Connectivity_Offline, THE Chronos_of_the_Nile SHALL apply local Territory_Cell discovery from permitted GPS readings and Journey_Progress updates from permitted GPS readings and player-recorded activities.
3. WHILE Connectivity_Offline and locally stored Nile_Desert_Journey progress, Territory_Cells, quests, Scarab balance, Heart_Weights, or Anubis_Judgments are available, THE Chronos_of_the_Nile SHALL allow a Player to view the available locally stored data.
4. WHILE Connectivity_Offline, THE Chronos_of_the_Nile SHALL present a locally stored Quest_Cache_Entry or Quest_Fallback for a requested story encounter.
5. WHEN a weather refresh cannot complete because Connectivity_Offline, THE Chronos_of_the_Nile SHALL persist exactly one Pending_Sync for the weather refresh request.
6. WHEN a quest-generation request cannot complete because Connectivity_Offline, THE Chronos_of_the_Nile SHALL persist exactly one Pending_Sync for the quest-generation request.
7. WHEN network connectivity is restored, THE Chronos_of_the_Nile SHALL retry each persisted Pending_Sync exactly once.
8. WHEN a Pending_Sync completes successfully, THE Chronos_of_the_Nile SHALL update the associated Weather_Cache_Entry or Quest_Cache_Entry and remove the completed Pending_Sync.
9. IF a retry of a Pending_Sync fails, THEN THE Chronos_of_the_Nile SHALL preserve the same Pending_Sync without creating another Pending_Sync for the request.
10. WHEN Chronos_of_the_Nile closes and reopens before a Pending_Sync completes, THE Chronos_of_the_Nile SHALL retain the Pending_Sync and completed local Exploration_Session progress and Scarab_Transactions on the Player device.

### Requirement 10: External-Service Failure Behavior

**User Story:** As a Player, I want clear recovery from service problems, so that I know which gameplay result was used.

#### Acceptance Criteria

1. IF an Open-Meteo or Quest_Generation_Gateway request does not complete within 15 seconds, THEN THE Chronos_of_the_Nile SHALL end the request and preserve completed local progress.
2. IF an Open-Meteo request does not complete within 15 seconds, cannot complete, or returns an error response, THEN THE Chronos_of_the_Nile SHALL present Ma_at_Balance, set Weather_Unavailable, and persist exactly one Pending_Sync for the request.
3. IF a Quest_Generation_Gateway request does not complete within 15 seconds, cannot complete, or returns an error response, THEN THE Chronos_of_the_Nile SHALL present a Quest_Fallback and persist exactly one Pending_Sync for the request.
4. IF an Open-Meteo or Quest_Generation_Gateway request does not complete within 15 seconds, cannot complete, or returns an error response, THEN THE Chronos_of_the_Nile SHALL identify the affected feature without exposing provider credentials or internal error details.

### Requirement 11: Background Tracking and Performance

**User Story:** As a Player, I want tracking to continue according to device capabilities and exploration to remain smooth, so that progress remains accurate and usable on Android and iOS.

#### Acceptance Criteria

1. WHEN a Player starts an Exploration_Session on Android, THE Chronos_of_the_Nile SHALL start Foreground_Tracking_Service.
2. WHILE an Android Exploration_Session is active and Background_Tracking_Available, THE Foreground_Tracking_Service SHALL record permitted GPS readings when Chronos_of_the_Nile is outside the foreground.
3. WHILE an iOS Exploration_Session is active and Background_Tracking_Available, THE Chronos_of_the_Nile SHALL record permitted GPS readings when Chronos_of_the_Nile is outside the foreground.
4. IF Background_Tracking_Available becomes false during an active Exploration_Session, THEN THE Chronos_of_the_Nile SHALL preserve Tracking_State recorded before the interruption.
5. IF Background_Tracking_Available becomes false during an active Exploration_Session, THEN THE Chronos_of_the_Nile SHALL identify the interrupted tracking capability to the Player.
6. WHEN a Player ends an Android Exploration_Session, THE Chronos_of_the_Nile SHALL stop Foreground_Tracking_Service.
7. WHEN a Performance_Test_Run executes on a Mid_Range_Test_Device, THE Chronos_of_the_Nile SHALL render at least 95 percent of frames in 16.67 milliseconds or less.
8. WHEN a Performance_Test_Run executes on a Mid_Range_Test_Device, THE Chronos_of_the_Nile SHALL reduce the device-reported battery charge by no more than 2 percentage points during the five-minute run.
9. THE Chronos_of_the_Nile SHALL present Background_Tracking_Opt_In as optional, separate from Consent_Screen and foreground location permission, disabled by default, and active only during a Player-started Exploration_Session.
10. WHEN a Player chooses Background_Tracking_Opt_In without foreground location permission, THE Chronos_of_the_Nile SHALL report foreground location as required and SHALL NOT request background location.
11. WHEN a Player chooses Background_Tracking_Opt_In after foreground location permission on Android 11 or later, THE Chronos_of_the_Nile SHALL hand the Player off to Android application-details permission settings and SHALL NOT request foreground and background location together.
12. WHEN Chronos_of_the_Nile resumes after Background_Tracking_Opt_In or Android permission settings, THE Chronos_of_the_Nile SHALL re-evaluate Background_Tracking_Available and display an available or unavailable player-safe state.
13. IF a Player denies or revokes Background_Tracking_Opt_In, THEN THE Chronos_of_the_Nile SHALL preserve all Tracking_State, permitted GPS readings, player-recorded activities, Territory_Cell discoveries, Journey_Progress awards, and Daily_Step_Total increments already saved.

### Requirement 12: Safe and Accessible Gameplay

**User Story:** As a Player, I want safe and accessible exploration interactions, so that I can understand and control the game in a way that fits my needs.

#### Acceptance Criteria

1. WHEN a Player starts an Exploration_Session, THE Chronos_of_the_Nile SHALL display a safety reminder that instructs the Player to prioritize surroundings and comply with local laws before recording the first GPS reading for the Exploration_Session.
2. WHERE Accessibility_Mode is active, THE Chronos_of_the_Nile SHALL provide text alternatives and programmatic state descriptions for map state, Exploration_Session status, Nile_Desert_Journey progress, Weather_Modifiers, quest-choice outcomes, and Anubis_Judgments.
3. THE Chronos_of_the_Nile SHALL expose an accessible name and current state for every interactive control.
4. THE Chronos_of_the_Nile SHALL provide every interactive control with a touch target of at least 44 logical pixels in each dimension.
5. WHERE reduced motion is active, THE Chronos_of_the_Nile SHALL replace nonessential animated transitions with non-animated state changes.
6. WHERE reduced motion is active and Chronos_of_the_Nile issues an Anubis_Judgment, THE Chronos_of_the_Nile SHALL present the Anubis_Judgment transition as a non-animated state change.


### Requirement 13: Single-Session Egyptian Mystery Cases

**User Story:** As a Player, I want to investigate a concise Egyptian mythology murder mystery, so that exploration follows the case-file loop of discovery, investigation, theory building, and resolution.

#### Acceptance Criteria

1. WHEN Chronos_of_the_Nile accepts a Mystery_Case, THE Chronos_of_the_Nile SHALL assign exactly one Case_Source from the defined Case_Source set.
2. WHEN Chronos_of_the_Nile accepts a Mystery_Case, THE Chronos_of_the_Nile SHALL present Egyptian_Mythology_Content consistent with the assigned Case_Source domain.
3. WHEN Chronos_of_the_Nile accepts a Mystery_Case, THE Chronos_of_the_Nile SHALL present a duration from 5 through 30 minutes and from 2 through 4 ordered Discovery_Steps.
4. WHEN a Player starts a Mystery_Case without an Active_Case, THE Chronos_of_the_Nile SHALL persist the Mystery_Case as the Active_Case.
5. IF a Player attempts to start a Mystery_Case while an Active_Case exists, THEN THE Chronos_of_the_Nile SHALL retain the existing Active_Case and prevent a second Active_Case from starting.
6. WHEN a Player completes a Discovery_Step, THE Chronos_of_the_Nile SHALL record the associated Evidence_Item in the Active_Case.
7. WHEN a Player has recorded every required Evidence_Item, THE Chronos_of_the_Nile SHALL present the Theory_Choice set.
8. IF a Player selects a Theory_Choice before recording every required Evidence_Item, THEN THE Chronos_of_the_Nile SHALL retain the Active_Case without recording a Final_Resolution.
9. WHEN a Player selects the correct Theory_Choice after recording every required Evidence_Item, THE Chronos_of_the_Nile SHALL record the Final_Resolution and close the Active_Case.

### Requirement 14: Safe Outdoor Case Discovery

**User Story:** As a Player, I want outdoor case evidence to unlock through safe movement and active investigation, so that a case supports exploration without directing me to unsafe or identifying locations.

#### Acceptance Criteria

1. WHEN Chronos_of_the_Nile accepts an Outdoor_Discovery_Step, THE Chronos_of_the_Nile SHALL assign a Tracked_Distance_Threshold from 100 through 1,000 whole meters.
2. WHEN Chronos_of_the_Nile generates a Tracked_Distance_Threshold, THE Chronos_of_the_Nile SHALL select a value from 200 through 500 whole meters when a value in that range satisfies the Case_Candidate schema.
3. WHILE an active Exploration_Session has not accumulated an Outdoor_Discovery_Step Tracked_Distance_Threshold, THE Chronos_of_the_Nile SHALL retain the Outdoor_Discovery_Step as unavailable.
4. WHEN an active Exploration_Session accumulates an Outdoor_Discovery_Step Tracked_Distance_Threshold, THE Chronos_of_the_Nile SHALL make the Outdoor_Discovery_Step available for Investigate_Action.
5. WHEN a Player selects Investigate_Action for an available Outdoor_Discovery_Step, THE Chronos_of_the_Nile SHALL complete the Outdoor_Discovery_Step and record its Evidence_Item.
6. WHEN Chronos_of_the_Nile presents an Outdoor_Discovery_Step, THE Chronos_of_the_Nile SHALL use Safe_Generic_Public_Location_Language without presenting a named destination or raw coordinates.
7. WHEN Chronos_of_the_Nile applies Seth_Storm or Ra_Heat, THE Chronos_of_the_Nile SHALL accept and present only Mystery_Cases with no required Outdoor_Discovery_Step.

### Requirement 15: Case Rewards and Case-File Archive

**User Story:** As a Player, I want case-specific rewards and a private archive of resolved cases, so that I can review investigation outcomes without losing control of my progress.

#### Acceptance Criteria

1. WHEN a Player completes a Small_Clue, THE Chronos_of_the_Nile SHALL award 50 Case_Progress_XP exactly once.
2. WHEN a Player completes a Medium_Clue, THE Chronos_of_the_Nile SHALL award 100 Case_Progress_XP exactly once.
3. WHEN a Player completes a Major_Discovery, THE Chronos_of_the_Nile SHALL award 250 Case_Progress_XP exactly once.
4. WHEN a Player completes Case_Completion, THE Chronos_of_the_Nile SHALL award 500 Case_Progress_XP exactly once.
5. WHEN Chronos_of_the_Nile records a Case_XP_Award or a case Scarab reward, THE Chronos_of_the_Nile SHALL atomically persist the reward and its idempotency identity.
6. WHEN Chronos_of_the_Nile receives a repeated request for a recorded Case_XP_Award or case Scarab reward, THE Chronos_of_the_Nile SHALL preserve the existing reward amount without creating another reward.
7. WHEN Chronos_of_the_Nile displays Mystery_Case rewards, THE Chronos_of_the_Nile SHALL display Case_Progress_XP for the displayed Mystery_Case and omit an account-wide XP total.
8. WHEN Chronos_of_the_Nile records a Final_Resolution, THE Chronos_of_the_Nile SHALL add the resolved Mystery_Case to the encrypted device-local Case_File_Archive with its Final_Resolution, Case_XP_Awards, and case Scarab rewards.
9. WHEN a Player confirms Case_Abandonment, THE Chronos_of_the_Nile SHALL close the Active_Case without recording a Final_Resolution or a Case_Completion reward.
10. WHEN a Player views Case_File_Archive, THE Chronos_of_the_Nile SHALL present resolved Mystery_Cases with their Final_Resolution and recorded rewards.

### Requirement 16: Gateway-Safe Case Generation and Offline Recovery

**User Story:** As a Player, I want new cases to adapt to completed investigations while keeping personal information private and preserving play during connectivity loss.

#### Acceptance Criteria

1. WHEN a Player requests a Mystery_Case with network connectivity, THE Chronos_of_the_Nile SHALL create a Case_Generation_Context from Quest_Context, current Weather_Modifier, and Personalization_Profile.
2. WHEN Chronos_of_the_Nile sends a Mystery_Case request, THE Chronos_of_the_Nile SHALL send only Case_Generation_Context to Quest_Generation_Gateway.
3. WHEN Chronos_of_the_Nile creates Personalization_Profile, THE Chronos_of_the_Nile SHALL limit the profile to the bounded aggregate values defined for Personalization_Profile.
4. WHEN Chronos_of_the_Nile sends a Mystery_Case request, THE Chronos_of_the_Nile SHALL omit case prose, timestamps, precise location samples, activity readings, data that directly identifies the Player, and provider credentials.
5. WHEN Quest_Generation_Gateway receives a Case_Generation_Context, THE Quest_Generation_Gateway SHALL use a Case_Generation_Instruction that requires the Case_Candidate schema and Case_Safety_Rules.
6. WHEN Quest_Generation_Gateway receives a Case_Candidate, THE Quest_Generation_Gateway SHALL return the Case_Candidate only when the Case_Candidate has the required structure, Case_Source domain, Egyptian_Mythology_Content, Case_Safety_Rules, Weather_Modifier match, duration, and Discovery_Step count.
7. WHEN Chronos_of_the_Nile receives a Case_Candidate, THE Chronos_of_the_Nile SHALL independently validate the Case_Candidate structure, Case_Safety_Rules, Weather_Modifier match, duration, Tracked_Distance_Threshold values, and Case_Source domain before accepting the Mystery_Case.
8. IF Quest_Generation_Gateway rejects a Case_Candidate, THEN THE Quest_Generation_Gateway SHALL retain no rejected case prose and return a rejection result without the rejected case prose.
9. IF Chronos_of_the_Nile rejects a Case_Candidate, THEN THE Chronos_of_the_Nile SHALL retain no rejected case prose and present a Case_Fallback.
10. WHILE Connectivity_Offline and an Active_Case exists, THE Chronos_of_the_Nile SHALL allow the Player to view and complete locally available Discovery_Steps, Evidence_Items, and Theory_Choices.
11. WHEN a Mystery_Case generation request cannot complete because Connectivity_Offline or an external-service failure, THE Chronos_of_the_Nile SHALL present Case_Fallback and persist exactly one Pending_Sync for the request.
12. WHEN network connectivity is restored after a pending Mystery_Case generation request, THE Chronos_of_the_Nile SHALL retry the Pending_Sync according to Requirement 9.

## Correctness Properties

- **Single active case invariant:** After every case start, case resolution, case abandonment, or restoration operation, the persisted state contains zero or one Active_Case.
- **Distance-gate monotonicity:** For an Outdoor_Discovery_Step, increasing locally tracked distance cannot make an available Discovery_Step unavailable; the step becomes available only at or above its Tracked_Distance_Threshold.
- **Reward idempotence:** Reapplying any Case_XP_Award or case Scarab reward with the same idempotency identity leaves Case_Progress_XP and the Scarab balance unchanged after the first successful application.
- **Resolution archive round trip:** Persisting and restoring a resolved Mystery_Case preserves its Final_Resolution, Case_XP_Awards, and case Scarab rewards.
- **Profile boundary property:** Every Case_Generation_Context contains only values permitted by Personalization_Profile and contains none of the excluded sensitive or identifying data categories.
- **Candidate rejection safety:** Any Case_Candidate that violates the specified schema, safety rules, weather match, duration, distance range, or Case_Source domain produces Case_Fallback without retaining candidate prose.
