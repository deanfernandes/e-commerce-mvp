# e-commerce-mvp
![backend api service ci](https://github.com/deanfernandes/e-commerce-mvp/actions/workflows/backend-api-service.yml/badge.svg)
![backend mail service ci](https://github.com/deanfernandes/e-commerce-mvp/actions/workflows/backend-mail-service.yml/badge.svg)
![backend chat service ci](https://github.com/deanfernandes/e-commerce-mvp/actions/workflows/backend-chat-service.yml/badge.svg)
![backend ai service ci](https://github.com/deanfernandes/e-commerce-mvp/actions/workflows/backend-ai-service.yml/badge.svg)

![frontend ci](https://github.com/deanfernandes/e-commerce-mvp/actions/workflows/frontend.yml/badge.svg)

Full stack web app, microservices backend
WIP

## Live demo (free tier):
https://dean-ecommerce-mvp.netlify.app/

Frontend on Netlify, API service on Render, Postgres on Neon.

**Why it's cut down:** the full app is a microservices setup (API, chat, AI, mail, plus Kafka, Redis and MongoDB). Hosting all of it for free would need about 6 separate services, and the free plans are too limited (e.g. Render's free tier blocks email ports). So only the frontend and API service are live:
- Chat, AI product descriptions and confirmation emails are turned off. See the demo video for those.
- New accounts are verified automatically, because no confirmation email is sent.
- The first request after ~15 min idle can take up to a minute while the server wakes up.

## Live AWS: 
<s>https://16.171.183.61/</s> (Run out of credits)

## Demo:
https://youtu.be/Y7flkIwgn2c

<s>https://youtu.be/AoeY3K6FTjY</s> (channel deleted)
