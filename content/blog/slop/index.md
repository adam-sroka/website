---
title: "Cut the slop"
url: /slop
date: 2026-12-29
summary: "A wish for an etiquette against mindless AI use."
topics: ["AI", "slop", "writing", "culture"]
cover: "ai_slop_restaurant_banner.jpg"
images: ["ai_slop_restaurant_banner.jpg"]
coverAlt: "Photo of a sloppy AI-generated restaurant banner"
coverCaption: "I'm not really convinced that I want to eat at this place"

---

At the risk of stating the obvious, I'd like to add my little voice to the camp saying that mindless, in-your-face-obvious AI use should be considered a faux pas. I know, _duh!?!_, but it still seems that quite a lot of people don't get this. Let me illustrate.

## The slopocalypse

A few weeks ago, I started looking into [mise](https://mise.jdx.dev/), a program for managing developer tooling, after hearing a lot of praise for it. I open their website, and at the very top, just above the title, there is a ["mise run, the theme song and music video"](https://mise.jdx.dev/mise-en-place.html) button. Of course I click it, and watch in awe what unfolds in front of my eyes... A five-minute-long AI-generated slop song and music video about mise. Yes, a music video about _mise_, a computer program that runs commands and installs packages.

![Screenshot of AI-generated mise music video slop](mise_slop.png "Oh yes, I want some slop at 120 fps")

A few days ago, I found out I'll soon be travelling to [Bratislava, Slovakia](https://en.wikipedia.org/wiki/Bratislava), where they've finally started implementing more Western (read: sane) parking policies, and now have a centralised system of paid parking. The official website didn't answer some of my questions, and I started to look for articles with photos of the actual parking signs and machines, seemingly [hitting the jackpot with some local newspaper](https://www.bratislavskyvecernik.sk/2026/01/15/regulovane-parkovanie-v-lamaci-sa-rozsiri-paas-spusta-lokalitu-la1-od-4-februara-2026/). But wait, the text on the sign seems a little off... Oh crap, it's AI slop – I should've noticed the "photo" was attributed to ChatGPT.

![Screenshot of AI-generated parking sign pretending to be a photo](parking_sign_photo_slop.png "Parking seems to be free during \"other dsys\"?")

Yesterday, I saw a post from [OpenRouter](https://en.wikipedia.org/wiki/OpenRouter) about them starting to [support encrypted LLM inference via trusted execution environments (TEEs)](https://openrouter.ai/blog/announcements/securing-the-inference-supply-chain), a topic I find quite interesting. Apparently written by some "Sasha Blumenfeld", I start reading it, and... Well, it seems like I've read this guy's writing before – it looks eerily familiar... I run it through [Pangram](https://en.wikipedia.org/wiki/Pangram_(AI_detector))[^1], and... Oh well, [hello Claude](https://www.pangram.com/history/6e65e2be-879e-484b-aaec-4986aa100b2d)! At least the first few paragraphs (I stopped reading after that) seem 100% AI-generated! And yeah, the article's [featured image is also AI-generated](https://www.pangram.com/history/images/071c17c7-5b3c-441d-8dc6-57b666450f9a), obviously.

![Screenshot of OpenRouter's AI-written blog post](openrouter_slop_post.png "I'm sorry, but I don't wanna spend another hour reading Claudeslop")

I'm tired, boss, I'm tired of slop. And I don't even spend that much time on social media, where I'm told it's a lot worse. But me being tired isn't the big issue – there are actually deeper problems than that.

## The problems

To be clear, what I'm saying is _not_ that mise is a bad program, that the reporting of that regional newspaper is inaccurate, or that OpenRouter's Sasha Blumenfeld is technically inept. I'm saying that the way these entities use AI in how they present themselves in public doesn't inspire trust in me, a prospective consumer of their work. And it's also making them look silly, as if they can't see how obvious their social blunders are. There are a few reasons why I think this is the case.

### No signal of skill

For starters, one of the big negatives of AI has been the near-complete loss of a signal of skill. Before the AI age, creating a working computer program or writing about a certain topic was a pretty good signal of being at least somewhat skilled at it. Now it means nothing. Anyone with a few dollars of credits can generate large, working programs, or write elaborate and very plausible-sounding documents about any topic. But if you solely use AI for the generation of the final artefact, how are you going to convince your audience or consumers that you should be the relevant voice on that topic that they should listen to and trust?

So, despite it now being cheap to generate AI-written code and text, it might still make sense to do some writing by hand, especially for public-facing works that should inspire trust in the reader. Apart from the fact that the act of writing itself [facilitates thinking](https://fs.blog/writing-to-think) and so hopefully improves results, it's still the case that being able to write about something yourself is a [sign that you understand it](https://bsky.app/profile/sunshowers.io/post/3n4nwtw6sfs2z). And unlike code, which is often easier for LLMs to get technically right because of deterministic checks, natural language is much fuzzier, which often results in writing that looks plausible at first sight, but actually makes [much less sense if you think about it](https://bsky.app/profile/mattkeeter.com/post/3my36cfj35s2d). Lastly, this so-called _llmspeak_/_llmese_ is just [horrible](https://x.com/kuberdenis/status/2094028081639878988) [to](https://bsky.app/profile/gergely.pragmaticengineer.com/post/3n4a33t7wo22m) [read](https://martinfowler.com/bliki/LLM-Voice.html).

[Much](https://bcantrill.dtrace.org/2025/12/05/your-intellectual-fly-is-open) well-founded [critique](https://bcantrill.dtrace.org/2026/09/05/the-revolt-of-the-reader) has been voiced about the negatives of using AI to write, but what about auxiliary uses of AI? Am I right to be upset about that poor little newspaper generating their images with ChatGPT or mise vibeslopping their promo materials, when these use cases are not part of their core work? Unfortunately, I think these scenarios are also often problematic.

### A sign of low effort and quality

Another issue is that, more often than not, excessive AI use is a sign of low effort, and sometimes also a sign of low quality. LLMs, especially when bundled as agents, make it a lot easier to just hand things off completely and not really care, as their verbose and hard-to-comprehend communication makes it comparatively much harder to try to actively stay in the loop and be in the driving seat.

Over the last year, I've experienced this myself when working, as I've found out how easy it is to get sloppy with AI agents. Before LLMs, the process of crafting itself resulted in some checks on quality, but now, it's easiest to completely hand off control, not read the code or prose, and just hope for the best. If you get negative feedback, rather than trying to understand it, it's easier to just blindly pass it to your AI agent ([meat-proxy](https://gruhn.me/blog/2026-08-03/) it), and the loop repeats. It's simply so easy to produce low-effort work that you don't understand and that you can't vouch for.

On the other hand, using AI _can_ result in more rigour, be it in ([software](https://sunshowers.io/posts/nextest-install-scripts/#so-lets-talk-agentic-coding)) [engineering](https://oxide-and-friends.transistor.fm/episodes/engineering-rigor-in-the-llm-age) or [writing](https://sockpuppet.org/blog/2026/09/17/how-to-write-with-an-llm/), but in my experience, this is rarely the case because of what is actually the most convenient and thus most common way of using it. Trying to be rigorous when using AI agents feels like going against the grain of how they want to be used. In other words, agentic LLMs seem like another example of a [technology with good _possible_ outcomes but not-so-good _probable_ outcomes](https://www.ted.com/talks/tristan_harris_why_ai_is_our_ultimate_test_and_greatest_invitation), so it's expected that the majority of users will just let go and vibeslop.

And just as AI has resulted in a loss of the signal of skill, we've also lost a signal of effort. It's very hard to tell from a purely LLM-generated artefact whether the author spent the whole day working on it, pushing back and probing the agent, or just one-shotted it in a single prompt. AI is amazing at generating [plausible-looking artefacts, which then fail in ways a human would've likely caught](https://bsky.app/profile/sunshowers.io/post/3n5gpv3jv5k2t). Yes, this is improving as the trend in AI is towards more deterministic verification, but without accompanying evidence, it's very difficult for the recipients of AI-generated work to be able to judge the levels of effort and quality solely from it[^2].

Of course, you could hit back: "Didn't you write this on a computer? Why didn't you write this on paper? Why didn't you carve this blog post into a rock? Wouldn't that show more effort?" As I said above, it's not just about the reduction in effort. The problem is that people often don't use LLMs as purely effort-reducing _tools_ – they use them to completely offload their highest human cognitive functions: they offload thinking itself, which often results in worse quality.

And even if we soon get to a future where the outputs of purely AI work are better than the outputs of humans using AI tools, that still leaves us with some issues.

### Broken equilibria of time and community

Even as AI improves and produces higher-quality outputs, the lack of human effort might still be an issue. Why? Well, we all have limited time, and spending your time on something used to give your audience a signal that this is something you're sacrificing some of your life for, and hopefully care about. You then relied on taking time from your audience, assuming they also cared enough to spend some of their life on your work. An implicit time equilibrium used to be in place.

A lot of society works because of such equilibria, often developed and implicitly balanced over a long time, but they are currently being disrupted by AI. Many of these equilibria were tied to the inherent cost of producing something. For example, it used to be the case that writing and reading were both relatively expensive, and thus balanced. But this disruption doesn't stop at writing, and can be seen in other realms, where the implicit-effort equilibria are collapsing.

We see the effects on teachers and academics, [who are drowning in slop](https://medium.com/bits-and-behavior/how-to-drown-an-expert-b2a7f35274b8). We see the effects in open-source software communities, [where the discourse and relationships have deteriorated](https://borretti.me/article/no-man-is-an-island/). I see this in my day-to-day work[^3], where the balance between writing and reviewing code has collapsed, and now every new code change that arrives in my "to review" inbox elicits tangible dread within me. Not knowing whether the author spent _any_ time producing it means I've grown incredibly disinclined to spend _any_ time reading it, and so I often give up. ["Reading used to be a joy; now it's work"](https://bsky.app/profile/robpike.io/post/3mzuktbbxpk27) sums it up too well.

But hey, even if AI solves ageing and we all have unlimited time, will it all be sunshine and rainbows? Unfortunately, I'm not so convinced.

### No uniqueness or taste

The last thing I want to touch on is that mindlessly using AI means you're giving up your uniqueness, and it also hints at your lack of taste. Due to the fact that there are only a handful of frontier AI models that are widely deployed, a noticeable effect is that everything is starting to look the same, and it's becoming very boring. If everyone ends up using the same AI to produce work, [where will your competitive advantage come from](https://www.jmduke.com/posts/engineering-produces-wisdom.html)? How will you differentiate yourself from the endless sea of slop that's already out there?

I've already expressed my discontent with being tricked into thinking I'm reading some other human's writing and then realising it's the same crap I have to endure for eight hours a day when working with Claude. Increasingly, this is the experience of reading almost every post on the internet. People just yearn for something different and unique, and again, this doesn't stop at writing. Design is a big one, where everything is slowly starting to look the same. Sure, it could look good in isolation, but in the context of everything around it, [it just looks bad](https://feathers.smol.pub/2026-06-23_your_vibecoded_website_looks_bad), and shows your lack of taste and awareness of the zeitgeist.

## The caveats

I want to briefly mention some caveats, because nowadays, even moderately arguing against X (a variable, not the social network) on the internet and being something of a centrist means you get attacked from both sides – the side arguing for X, and also the side arguing even more strongly against X than you are. Let's get a few points out of the way to avoid that.

AI works incredibly well for many problems and domains, but it really seems to be the case that [using it to solve all of mathematics is easier than using it to create a nice-looking restaurant banner](https://bsky.app/profile/cybrogtribe.bsky.social/post/3n366ucv6f223). This is [Moravec's paradox](https://en.wikipedia.org/wiki/Moravec%27s_paradox) in action, and I hope that we focus on using AI where it shines, like for a lot of pure and deterministic problems, and use it more carefully for many fuzzier problems, like human-centric design or writing. Otherwise, I'll just continue shedding a silent tear every time I walk past a restaurant banner like the one at the beginning of this post.

And yes, it goes without saying that I hope we won't give up on trying to tackle [many](https://www.404media.co/we-tracked-a-shipment-of-rare-books-it-ended-at-an-amazon-ai-training-facility) [of](https://huggingface.co/blog/agent-intrusion-technical-timeline) [the](https://www.anthropic.com/research/agents-judgment-calls) [fundamental](https://mashable.com/article/artists-cate-blanchett-ai-slop-petition) [negative](https://blog.cloudflare.com/content-independence-day-no-ai-crawl-without-compensation/) [externalities](https://www.nytimes.com/2026/11/03/climate/jet-engines-ai-data-center-generators-boneyard.html) linked to the development and use of generative AI. Despite all the limitations of an analogy, I sometimes like to think of the rollout of AI as being similar to the rollout of plastics or combustion engine cars, where we started by thinking these things were amazing and would solve all problems, and only later realised that they solve some problems but create many others, and so we should use and regulate them thoughtfully.

Lastly, I myself have observed that there is an uneven [diffusion](https://dl.acm.org/doi/10.1145/3041215) of [generative AI](https://x.com/karpathy/status/2109361546505966046) across the world and society, which results in widely different perceptions of AI across different groups of people. For example, I work as a software engineer at a VC-funded startup, which means I spend most of my day reading text from Claude, and I can smell it from a mile away. But I tried explaining some of the arguments from this post to some of my family members, and was met with a much less understanding reaction. Maybe my arguments are poor, but I obviously like to think that those family members are just not in the maelstrom yet.

## Conclusion and a wish for an etiquette

Should a [funny cryptography post](https://www.int08h.com/post/p-256-obituary/#fn:1) not exist because it was authored with the help of LLMs? Or should a [fix to a software bug](https://github.com/Homebrew/homebrew-core/pull/333728?overview=false#issue-7138265732) not get merged because it was written by an LLM? In many cases, I don't think so, and I believe that what both of these examples do well is that they disclose their AI usage and clearly detail how they used AI alongside good ol' human thinking. It seems to me that what we're seeing here is the emerging creation of an _AI etiquette_, which is being born out of necessity as our society struggles to adjust to co-existing with AI.

My hope is that society will eventually develop an AI etiquette, and we'll learn how to use AI mindfully. For starters, I think the uncontroversial rule of thumb is to be very transparent and clearly disclose your AI use, as both the examples above show. Not only should we probably sensibly regulate AI like we're starting to regulate car usage in city centres, but maybe we should also develop an intuition that there are realms beyond those that need regulating where using AI will make you look as silly as someone on public transport scrolling their 5-second TikTok videos at full volume.

[^1]: I only found out later that there is now a whole feud going on about Pangram use, and I guess you can tell which side I [am](https://www.seangoedecke.com/who-gets-to-decide-if-something-is-written-by-ai/) [leaning](https://bsky.app/profile/bcantrill.bsky.social/post/3n3phpf46ds23) [towards](https://bsky.app/profile/sunshowers.io/post/3n52em7hmx22m).

[^2]: Which is why it's becoming more common for recipients of AI-aided work to ask the authors to share their LLM session transcripts, which sounds sensible to me.

[^3]: Needless to say, all opinions here are my own, not those of my employer, any similarity between points made here and any real company or their employees is purely coincidental, please don't sue me yada yada yada.
