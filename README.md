### [stubs.com](http://stubs-dev.brainxdemo.com/)

# Stubs Rails Full Stack Event Organizing Application

Built with the ROR stack (Postgres, Rails).

## Update

There are so many things coming! Stay tuned!!

Panshak
----

* [Introduction](#introduction)
* [Key Features](#key-features)
* [Technologies used](#technologies-used)
    - [Client](#client)
    - [Server](#server)
    - [Database](#database)
    - [Infrastructure_Deployment](#Infrastructure)
    - [Requirements](#Requirements)

## Introduction

Stubs is a full-stack event organizing application built with the Ruby on Rails (RoR) stack (Postgres, Rails). It is
specifically designed for organizations looking to streamline event management and ticket sales.

With Stubs, users can easily purchase tickets online and receive email notifications related to their orders. Event
organizers can manage ticket sales, track orders, issue refunds, and create discount codes to promote their events. The
platform simplifies the entire event management process, making it smooth and efficient.

Ready to get started? Jump right into the [Live App](http://stubs-dev.brainxdemo.com/) to create events, sell tickets,
or purchase tickets for events hosted by different organizations!

## Key Features

- Create and manage events effortlessly.
- Sell tickets online with secure payments.
- Allow users to purchase tickets and receive email confirmations.
- Generate and apply discount codes for event promotions.
- View and manage orders, including refunds.
- Display organization logos on QR codes for branding.
- Multi-organization support for hosting events from different entities.
- User-friendly interface for both organizers and attendees.

## Technologies Used

This project was built using the following technologies:

### Client

- ERB (Embedded Ruby) & StimulusJS – For dynamic front-end interactions.
- SCSS and Bootstrap 5 – For styling and responsive UI design.
- Turbo & Hotwire – For real-time updates without full-page reloads.

### Server

- Ruby on Rails 8 – Full-stack framework for building web applications.
- Rails 8 Authentication Module – Custom authentication system (without Devise or OmniAuth).
- Custom Role-Based Access Control – Managing roles manually without external gems.
- Solid Queue – For background job processing using the database.

### Database

- PostgreSQL – Robust and scalable relational database.

### Infrastructure

- AWS (EC2, S3, RDS) – For hosting, storage, and database management.
- Kamal 2 – For containerized deployment and server management.

### Requirements

1. Ruby 3.3.0
2. Rails 8.0.0.beta1
3. Postgres 16

## Configuration and Setup

In order to run this project locally, simply fork and clone the repository or download as zip and unzip on your machine.

1. Go to project folder. (gemset should be created automatically)
2. Install bundler within `gem install bundler`.
3. Install dependencies by `bundle install` and then `yarn install`
4. Update `database.yml` file with correct credentials
5. Create Database and migrate `rails db:create db:migrate`
6. Create Credentials file alongside master key file EDITOR="nano" rails credentials:edit
7. Start Server `bin/dev` and visit `http://localhost:3000`
8. Create Credentials file alongside master key file `EDITOR="nano" rails credentials:edit`

##### Model annotations

After adding new migration run this command to annotate models

```console
$ annotate --models
```

##### Credentials

We are using Rails way to add critical credentials.