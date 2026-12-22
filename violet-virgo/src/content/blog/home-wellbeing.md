---
title: "Home Wellbeing - building on the smart home"
pubDate: "2026-12-22"
categories:
  - "it"
tags:
  - "smart home"
  - "Azure"
  - "wellbeing"
heroImage: "/home-wellbeing-hero.svg"
description: "Looking at how existing smart home infrastructure and Azure could help family members see activity at home between their usual check ins."
---

Over the years I have spent a fair amount of time building and tinkering with smart home technology. Much of this has been about making everyday things a little easier or just seeing what I can make the technology do. More recently I have been thinking about whether some of that same infrastructure could help with a rather different problem: keeping in touch with family members who live on their own.

When someone lives independently it is natural for family members to want to know how things are going between the usual phone calls and visits. A conversation or a visit is still the best way to catch up, but it isn't always practical to be there all the time. I started to think about whether a few of the everyday events already available from a smart home could give family members a little more context between those normal check ins.

This is where the idea for Home Wellbeing came from: use selected signals from the home to provide a simple view of activity for family members, and consider how an alert could prompt someone to check in if needed. It is not about watching what someone is doing throughout the day, but about making better use of technology that can work quietly in the background.

# Buy a service or build something?

My partner used to work for a company developing technology in this area, so I was aware that there were already services offering different ways to support people living independently. Looking more widely at what was available, I found that services could involve an initial hardware purchase followed by a subscription to analyse the event data received and provide alerts. Buying a service may be the right choice where someone needs a greater level of monitoring and care or they don't already have investment in smart home technology.

In our family my interest in technology and wider circumstances mean that investing in a commercial service isn't right at this stage. I wanted to explore something that could sit alongside the normal way we keep in touch, rather than introduce another set of devices or require everyone to learn how to use a smart home system. With existing smart home infrastructure already available, I decided to try building on what was there first, using Microsoft Azure to make a simple view available to the family.

Building something brings its own costs and responsibilities: maintaining it, protecting the data and being honest about the limitations of a personal project. I can look at the wider complexity as the project develops and, if our needs change, buying a service remains an option. For now this is a work in progress, so this post is an overview of the direction rather than a description of a finished service.

# Building on the smart home

The starting point is **passive sensing** using signals that the smart home can already detect. I don't want to record what the person at home is doing, what they are saying or who is in the house. Instead, the idea is to use selected signals such as a fridge door opening, a kettle being switched on, a PIR sensor detecting movement, or a front door being opened and then closed again. These signals can still reveal patterns of activity, so they need to be treated as personal information.

The signals that are useful will be different for each individual and need to be agreed with the person living in the home. For example, knowing that a front door has been opened and not subsequently closed might prompt a check that it hasn't been forgotten. A closed-door signal does not tell us whether the door is locked or the home is secure.

The important word here is **selected**. This should not become a way to watch every detail of someone's day. The person living in the home should be involved in deciding what is shared, with whom and for how long. It is also important to recognise that a sensor can miss something, a device can go offline or someone may simply be out for the day.

For the initial release I want to keep the scope focussed on these existing signals and a way to share them with the family. Fall sensors or a button that someone could press when they are in distress sound like useful features to have from day one, but the logistics of handling true and false positives need further testing. They sit outside what I want to focus on right now, and the absence of those features is another reason this project should not be relied on for an emergency response.

# Bringing the events into Azure

I have used [Microsoft Azure](https://azure.microsoft.com) for a number of my personal projects and it is the hosting environment I am most familiar with, so it makes sense to build Home Wellbeing there too. I am building the service around the following components:

- **Azure Static Web Apps** provides the portal for family members.
- **Azure Function Apps** provide an API layer to ingest data from the smart home and store it in **Azure Storage Tables**. A separate function app linked to the Static Web App reads the relevant data for the portal.
- **Microsoft Entra ID** provides authentication so that only authorised family members can access the data.
- An **Exchange Online shared mailbox** provides a route to send email alerts to family members using a **Microsoft Graph API** integration.
- **Azure Front Door** protects the services running in Azure and provides a common vanity domain across the services.

[Home Assistant](https://www.home-assistant.io/) has direct access to the sensor data, so this is where the signals are evaluated and the decision made whether an alert should be raised. It sends changes from the sensors in scope to Azure as well as an alert notification when the configured rules suggest a wider family check in is required. Azure processes and stores the events for the portal and provides the route for the email notification.

![Solution diagram showing Home Assistant, Azure Front Door, separate ingestion and portal function apps, Azure Storage Tables, the Static Web App, Entra ID and alert emails via Microsoft Graph and Exchange Online.](/home-wellbeing-architecture.svg)

# A portal for the family

The portal is intended to give family members a straightforward way to look at events over time without needing access to the smart home itself. Rather than showing a page full of devices and technical states, I want to explore a simple timeline with a clear indication of when the information was last updated.

The mock-up below uses fictional events and times to illustrate the idea. It is not a screenshot of a finished portal, and the events shown should not be read as a measure of a person's health or safety.

![Illustrative family portal mock-up showing fictional events, a last-updated time and a reminder that the service is not medical monitoring.](/home-wellbeing-portal.svg)

Alongside the presentation of the information there are some important things to get right. Access needs to be limited to the people who should see it, the data needs to be protected, and the amount of history retained should be agreed rather than simply keeping everything forever. The portal should also make it clear when information may be out of date instead of presenting an old event as if it were current.

# Thinking about alerts

The portal gives the family a high level view of what has been happening at home, with sensitive data redacted where appropriate. It provides a timeline to look back through, but I also want it to help when something changes from the expected routine.

For example, Home Assistant could look for motion, the fridge being opened or the kettle being switched on by 10:30 in the morning. If none of those signals have been detected by then, it could send an event to Azure indicating a potential change in normal behaviour. The Azure resources would turn that into an email prompting the wider family, including the person living at home, to check in.

The family could then look at the portal for more context. If activity appeared at 10:32, the person at home may simply have overslept. The alert is a prompt to see what is going on rather than waiting until the next planned call or visit.

![Conceptual alert flow showing Home Assistant evaluating sensor signals, Azure delivering a possible notification and a family member deciding whether to check in.](/home-wellbeing-alerts.svg)

**Home Wellbeing is not a medical service, an emergency response system or a replacement for normal check ins or appropriate support.** An event cannot tell you that someone is safe or well, and a lack of events doesn't necessarily mean something is wrong.

There is a balance to find between useful prompts and too many notifications. The signals, thresholds and recipients need to be agreed with the people involved. A device, the home connection or an Azure component could also fail, so an event or alert may be missed.

# Where next?

For now Home Wellbeing is an opportunity to bring together the smart home infrastructure I already use and the Azure services I have been working with on other projects. The goal is a useful, understandable view for family members between normal check ins, with privacy and the limitations of the information considered from the start.

There is plenty still to work through, from the events worth sharing and the shape of the portal to how any alerting would work in practice. I will share more as the project develops, including what works, what doesn't and the decisions made along the way.
