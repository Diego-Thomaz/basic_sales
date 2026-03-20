# BasicSales

Mini-Ruby application to calculate prices with taxes for a collection of inputs with the following format "`<product_quantity> <product_name> at <product_price>`"

## Installation

After checking out the Repo, execute:

`bundle install`

This mini application was written in Ruby 3.4.7

## Usage

To run the mini-app you just need to execute in the terminal, in the same directory as the project:

`ruby bin/run`

To run all tests:

`bundle exec rspec`

## Notes

To keep things simple, all the inputs are static and present in the `run` file.

I tried to keep files organized, following the SOLID principles but I avoided overengineering it. There is room for improvements here
like extract the receipt_formatter into a `formatters` folder and isolate it. I could also have used a DDD approach using domain and value
objects, but I think that would be too much for the sake of this simple task.
