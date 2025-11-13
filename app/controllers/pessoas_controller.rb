class PessoasController < ApplicationController
  before_action :set_pessoa, only: %i[show edit update destroy]

  def index
    @pessoas = Pessoa.all
  end

  def show; end

  def new
    @pessoa = Pessoa.new
  end

  def edit; end

  def create
    @pessoa = Pessoa.new(pessoa_params)

    if @pessoa.save
      redirect_to pessoas_path, notice: "Pessoa criada com sucesso!"
    else
      render :new
    end
  end

  def update
    if @pessoa.update(pessoa_params)
      redirect_to pessoas_path, notice: "Pessoa atualizada com sucesso!"
    else
      render :edit
    end
  end

  def destroy
    @pessoa.destroy
    redirect_to pessoas_path, notice: "Pessoa removida com sucesso!"
  end

  private

  def set_pessoa
    @pessoa = Pessoa.find(params[:id])
  end

  def pessoa_params
    params.require(:pessoa).permit(:nome, :cpf, :rg, :email, :whatsapp)
  end
end

