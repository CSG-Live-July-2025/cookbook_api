class RecipesController < ApplicationController
  def index
    recipes = Recipe.all

    render json: recipes
  end

  def show
    recipe = Recipe.find(params[:id])

    render json: recipe
  end

  def create
    recipe = Recipe.create(
      chef: params[:chef],
      instruction: params[:instruction],
      ingredients: params[:ingredients],
      cook_time: params[:cook_time]
    )

    render json: recipe
  end

  def update
    recipe = Recipe.find(params[:id])

    recipe.update(
      chef: params[:chef] || recipe.chef,
      instruction: params[:instruction] || recipe.instruction,
      ingredients: params[:ingredients] || recipe.ingredients,
      cook_time: params[:cook_time] || recipe.cook_time
    )

    render json: recipe
  end

  def destroy
    recipe = Recipe.find(params[:id])

    recipe.destroy

    render json: { message: "Recipe deleted..." }
  end
end
