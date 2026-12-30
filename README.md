<p align="center"><img src="assets/banner-beta.svg" alt="zahru chat: a quiet room under the stars" width="100%"></p>

<p align="center">
<img src="https://img.shields.io/badge/branch-beta-orange" alt="beta">
<img src="https://img.shields.io/badge/realtime-chat-ffca28?logo=firebase&logoColor=black" alt="firebase">
</p>

zahru chat is a place to hang out and talk with friends in real time, wrapped in smooth animations and a black starry sky.

# 🧪 zahru chat beta

> [!CAUTION]
> **you are on the beta branch.** features here are still being tested and may break or change. for the regular version, switch to the [main branch](https://github.com/yungglu/zahru-chat/tree/main). found a bug? [report it in issues](https://github.com/yungglu/zahru-chat/issues).

## ✨ features

| 💬 chat | 🤝 social | 🎨 style and fun |
|---|---|---|
| text channels, replies, polls | direct messages and calls | avatars, banners, decorations |
| compressed image sharing | friends and group chats | coins, daily quests, shop |
| typing indicators | voice channels (up to 8) | zahru plus |
| auto-cleanup after 7 days (not dms) | nameplates and badges | listenbrainz now playing |

**staying safe:** moderators can mute or ban troublemakers.

## 🧪 in testing (beta)

these are still being worked on, so expect bugs or changes.

- 📱 **dedicated apps** for desktop and mobile
- 🛡️ **forcefield** to quickly add people who are nearby

## 🗺️ coming soon

- [ ] ai moderation and a word blacklist to fight spam
- [ ] more badges
- [ ] mzk integration
- [ ] zc link bay
- [ ] crates to open
- [ ] multi-server support
- [ ] rich presence (vus, music and more)

got an idea? [request it in issues](https://github.com/yungglu/zahru-chat/issues).

## 🛰️ how it works

```mermaid
flowchart LR
    A[✍️ make an account] --> B[🌌 join the chat]
    B --> C[💬 talk in channels]
    B --> D[📩 message or call friends]
    B --> E[🎙️ hop into voice]
    C --> F[🪙 earn coins and finish quests]
    F --> G[🎨 decorate your profile]
```

1. **sign up** with a username and password.
2. **start chatting** in text channels, or jump into a voice channel.
3. **add friends** to message, call or group up with them.
4. **earn coins** by chatting and doing daily quests, then spend them in the shop.

### behind the scenes

```mermaid
flowchart LR
    U[💻 your browser] -->|sign in| A[🔐 accounts]
    U <-->|messages, profiles, who's online| F[(☁️ firebase)]
    U <-->|voice audio, direct| P[🎧 other people]
    F <-.helps connect calls.-> P
    U <-->|now playing| L[🎵 listenbrainz]
```
