# How I listen: my Spotify history, 2023 to 2026
**Tools:** Python (pandas), SQL (PostgreSQL), Power BI. 
**Data:** my Spotify Extended streaming history: 47,537 music plays, about 1,921 hours, up to 24 December 2026.

## Findings
1. **2024 was my heaviest year**, with about 704 hours, against 579 in 2025 and 569 in 2026. 2023 has only 70.
2. **My taste has settled.** Artists first heard that year made up 46% of listening in 2024, 10% in 2025 and 5% in 2026. Drake and J. Cole led both 2025 and 2026.
3. **I am a morning listener.** 9 am is my biggest hour, and 4 am my quietest.
4. **My phone dominates.** During the day from 8 am, 92% of listening is with my phone; then in the afternoon while at work, my laptop (Windows) rises to about 40%.
5. **Shuffle goes with skipping more than familiarity does.** I skipped 36% of shuffled plays and 20% of others, while first-time songs (26%) and songs with 20+ earlier plays (23%) were close.

6. **I have intense obsessions.** I played "The Bad Guy" by Rzla 90 times (30 seconds or more each) on 25 February 2026.
7. **I listen in sessions of about 30 to 40 minutes** on average; my longest was 5.5 hours in 2024.
8. **I play albums through.** *2014 Forest Hills Drive (10 Year Anniversary Edition)* had the most unshuffled runs of 3+ songs (53). Releases named after their song fell from 15% of listening time in 2024 to 9% in 2026.

## Dashboard
![Dashboard page 1](spotify-page1.png)
![Dashboard page 2](spotify-page2.png)
![Dashboard page 3](spotify-page3.png)
![Dashboard page 4](spotify-page4.png)

## Method
- A session ends after more than 30 minutes without playback.
- An obsession day is the same song played for 30+ seconds at least 5 times in one day.
- An album run is 3+ different songs in a row from one album with shuffle off. The data has no track numbers, so true album order is not checked.
- A likely single is a release with the same name as the song. This is an estimate and includes some title tracks.
- A skip means I pressed the forward button. Picking another song is not counted.
- Familiarity counts earlier plays of the same artist and title, however short.

## Limitations
- One listener, and the links found are not proof of cause.
- History before 2023 is thin, so "new artist" is overstated in the early years.
- No genre, sound or mood data.


## Author

Ayodele Chimunda ·
[LinkedIn](https://www.linkedin.com/in/ayodele-chimunda/) ·
[Portfolio](https://deleisofficial.github.io)
