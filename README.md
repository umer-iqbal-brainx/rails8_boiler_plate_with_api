# Stubs

### Requirements
1. Ruby 3.3.0
2. Rails 8.0.0.beta1
3. Postgres 16

### Getting started
1. Clone this repo.
2. Go to project folder. (gemset should be created automatically)
3. Install bundler within `gem install bundler`.
4. Install dependencies by `bundle install` and then `yarn install`
5. Update `database.yml` file with correct credentials
6. Create Database and migrate `rails db:create db:migrate`
7. Create Credentials file alongside master key file EDITOR="nano" rails credentials:edit
8. Start Server `bin/dev` and visit `http://localhost:3000`
9. Create Credentials file alongside master key file `EDITOR="nano" rails credentials:edit`


##### Model annotations
After adding new migration run this command to annotate models
```console
$ annotate --models
```

##### Credentials
We are using Rails way to add critical credentials.