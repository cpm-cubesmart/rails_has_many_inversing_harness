# README

This is a minimal reproduction demonstrating scenarios where when upgrading from Rails 5 to Rails 6 circular references
that once worked will no longer work.

# Install

BUNDLE_GEMFILE=Gemfile.rails5 bundle install
BUNDLE_GEMFILE=Gemfile.rails6 bundle install

# Running the tests

script/run_scenarios.sh

# Scenario Descriptions

Rails6 introduced the new opt-in has_many_inversing option.

Inversing is where Rails will try to be smart and ensure that if you have two records that point to each other through
the same association, it will try to ensure those two objects stay the same object in memory.

For example:

```
class Foo
  belongs_to :bar
end

class Bar
  has_one :foo
end
```

With inversing, ActiveRecord will try to ensure foo.bar.foo.object_id == foo.object_id.

Prior to Rails6, inversing was silently ignored on has_many <=> belongs_to associations.
In Rails6 enabling inversing with has_many <=> belongs_to is opt-in via global configuration.
In current Rails versions, it's opt-in per class.

If two models have belongs_to to each other and has a has_many defined, ie:

```
class Foo
  belongs_to :bar
  has_many :bars
end

class Bar
  belongs_to :foo
  has_many :foos
end
```

if the same two records are related by both foos.bar_id and bar.foos_id, triggering the inverse check on
Foo#bars can wipe out Foo#bar in memory.

The minimal replication for this bug requires:
1. global has_many_inversing enabled
2. Foo needs has_many :bars with inverse_of set
3. Foo needs validates_presence_of :foo

If all of these are true, when you do the following:
```
foo = Foo.new
bar = Bar.new(foo: foo)
foo.bar = bar
bar.save!

foo.bar.foo == nil
```

If any of those conditions are not met `foo.bar.foo == foo`.

The example application have environment variables that will configure the application and models differently.
The script/scenario/*.sh files each contain a single scenario which will execute the same rspec.
